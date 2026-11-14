import { Link } from 'react-router-dom';
import { hasPromo, img, money } from '../format.js';
import Stars from './Stars.jsx';

export default function ProductCard({ product: p }) {
  return (
    <Link to={`/produits/${p.id}`} className="pc">
      {hasPromo(p) && <span className="pc-promo">promo</span>}
      <span className="pc-img"><img src={img(p.image)} alt="" loading="lazy" /></span>
      <span className="pc-name">{p.brand && <small>{p.brand}</small>}{p.name}</span>
      <Stars value={p.rating} />
      <span className="pc-price">{hasPromo(p) && <del>{money(p.original_price)}</del>}{money(p.price)}</span>
    </Link>
  );
}
