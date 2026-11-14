export const money = (n) => `${Number(n).toLocaleString('fr-FR', { minimumFractionDigits: 2, maximumFractionDigits: 2 })} DH`;

/** original_price est le prix barré, price le prix payé */
export const hasPromo = (p) => p.promo > 0 && p.original_price > p.price;

export const img = (name) => `/images/${name}`;
