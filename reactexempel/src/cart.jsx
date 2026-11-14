import { createContext, useContext, useEffect, useMemo, useState } from 'react';
import { products } from './data/products.js';

const CartContext = createContext(null);
const KEY = 'queen-cart';

/** Panier gardé dans le navigateur (localStorage) : pas de serveur, pas de base de données */
export function CartProvider({ children }) {
  const [lines, setLines] = useState(() => {
    try {
      return JSON.parse(localStorage.getItem(KEY)) || [];
    } catch {
      return [];
    }
  });

  useEffect(() => {
    try {
      localStorage.setItem(KEY, JSON.stringify(lines));
    } catch {
      /* stockage bloqué : le panier reste en mémoire */
    }
  }, [lines]);

  const value = useMemo(() => {
    const items = lines.map((l) => ({ ...l, product: products.find((p) => p.id === l.id) })).filter((l) => l.product);
    return {
      items,
      count: items.reduce((n, l) => n + l.qty, 0),
      total: items.reduce((s, l) => s + l.qty * l.product.price, 0),
      add: (id, qty = 1) => setLines((ls) => (ls.some((l) => l.id === id) ? ls.map((l) => (l.id === id ? { ...l, qty: Math.min(20, l.qty + qty) } : l)) : [...ls, { id, qty }])),
      setQty: (id, qty) => setLines((ls) => ls.map((l) => (l.id === id ? { ...l, qty: Math.max(1, Math.min(20, qty || 1)) } : l))),
      remove: (id) => setLines((ls) => ls.filter((l) => l.id !== id)),
      clear: () => setLines([]),
    };
  }, [lines]);

  return <CartContext.Provider value={value}>{children}</CartContext.Provider>;
}

export const useCart = () => useContext(CartContext);
