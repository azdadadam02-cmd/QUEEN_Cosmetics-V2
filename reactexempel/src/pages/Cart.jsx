import { useState } from 'react';
import { Link } from 'react-router-dom';
import { useCart } from '../cart.jsx';
import { img, money } from '../format.js';

export default function Cart() {
  const { items, total, setQty, remove, clear } = useCart();
  const [done, setDone] = useState(false);

  if (done) return <p className="empty">Merci ! Commande simulée : aucun serveur n’est utilisé. <Link to="/produits">Continuer mes achats</Link></p>;
  if (!items.length) return <p className="empty">Votre panier est vide. <Link to="/produits">Voir les produits</Link></p>;

  const onSubmit = (e) => {
    e.preventDefault();
    clear();
    setDone(true);
  };

  return (
    <>
      <h1 className="page-title">Mon panier</h1>
      <div className="cart">
        <ul className="cart-lines">
          {items.map(({ product: p, qty }) => (
            <li key={p.id}>
              <img src={img(p.image)} alt="" />
              <div><Link to={`/produits/${p.id}`}>{p.name}</Link><small>{money(p.price)}</small></div>
              <input type="number" min="1" max="20" value={qty} onChange={(e) => setQty(p.id, Number(e.target.value))} aria-label={`Quantité ${p.name}`} />
              <strong>{money(p.price * qty)}</strong>
              <button type="button" onClick={() => remove(p.id)} aria-label={`Retirer ${p.name}`}>×</button>
            </li>
          ))}
        </ul>
        <form className="cart-side" onSubmit={onSubmit}>
          <h2>Livraison</h2>
          <input required placeholder="Nom complet" aria-label="Nom complet" />
          <input required type="tel" placeholder="Téléphone" aria-label="Téléphone" />
          <input required placeholder="Adresse et ville" aria-label="Adresse" />
          <p className="cart-total"><span>Total</span><strong>{money(total)}</strong></p>
          <button type="submit" className="btn btn-gold">Commander (paiement à la livraison)</button>
        </form>
      </div>
    </>
  );
}
