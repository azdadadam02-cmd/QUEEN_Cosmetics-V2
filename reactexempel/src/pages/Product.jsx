import { useState } from 'react';
import { Link, useParams } from 'react-router-dom';
import Stars from '../components/Stars.jsx';
import { useCart } from '../cart.jsx';
import { products } from '../data/products.js';
import { hasPromo, img, money } from '../format.js';

const clamp = (n) => Math.max(1, Math.min(20, Number(n) || 1));

export default function Product() {
  const { id } = useParams();
  const p = products.find((x) => x.id === Number(id));
  const { add } = useCart();
  const [qty, setQty] = useState(1);
  const [fav, setFav] = useState(false);
  const [added, setAdded] = useState(false);

  if (!p) return <p className="empty">Produit introuvable. <Link to="/produits">Retour aux produits</Link></p>;

  const onAdd = () => {
    add(p.id, qty);
    setAdded(true);
    setTimeout(() => setAdded(false), 1500);
  };

  return (
    <article className="pd">
      <div className="pd-top">
        <div className="pd-photo"><img src={img(p.image)} alt={p.name} /></div>
        <div className="pd-info">
          {p.brand && <span className="pd-brand">{p.brand}</span>}
          <h1>{p.name}</h1>
          <div className="pd-rate"><Stars value={p.rating} /><span>{p.rating_count ? `${p.rating_count} avis` : 'Pas encore d’avis'}</span></div>
          <div className="pd-price">{hasPromo(p) && <del>{money(p.original_price)}</del>}{money(p.price)}{hasPromo(p) && <b>-{p.promo}%</b>}</div>
          <div className="pd-add">
            <div className="qty">
              <button type="button" onClick={() => setQty((n) => clamp(n - 1))} aria-label="Moins">−</button>
              <input type="number" min="1" max="20" value={qty} onChange={(e) => setQty(clamp(e.target.value))} aria-label="Quantité" />
              <button type="button" onClick={() => setQty((n) => clamp(n + 1))} aria-label="Plus">+</button>
            </div>
            <button type="button" className="btn btn-gold" onClick={onAdd}>{added ? 'Ajouté ✓' : 'Ajouter au panier'}</button>
            <button type="button" className={`pd-fav${fav ? ' on' : ''}`} onClick={() => setFav((f) => !f)} aria-pressed={fav}>{fav ? '♥' : '♡'} Favoris</button>
          </div>
          <ul className="pd-trust">
            <li>Paiement à la livraison</li>
            <li>Livraison partout au Maroc</li>
            <li>Produit authentique</li>
          </ul>
        </div>
      </div>
      <section className="pd-section">
        <h2>Description</h2>
        <p>{p.details}</p>
      </section>
      <section className="pd-section">
        <h2>À propos</h2>
        <dl>
          <dt>Catégorie</dt><dd>{p.category}</dd>
          {p.brand && <><dt>Marque</dt><dd>{p.brand}</dd></>}
        </dl>
      </section>
    </article>
  );
}
