import { useState } from 'react';
import { Link } from 'react-router-dom';
import Carousel from '../components/Carousel.jsx';
import ProductCard from '../components/ProductCard.jsx';
import { products } from '../data/products.js';

const CATEGORIES = [...new Set(products.map((p) => p.category))];

export default function Home() {
  const [active, setActive] = useState('Tous');
  const shown = active === 'Tous' ? CATEGORIES : [active];

  return (
    <>
      <Carousel />
      <div className="catbar-wrap">
        <div className="catbar">
          {['Tous', ...CATEGORIES].map((c) => <button key={c} type="button" className={c === active ? 'active' : ''} onClick={() => setActive(c)}>{c}</button>)}
        </div>
      </div>
      <div className="shelf">
        {shown.map((c) => (
          <section key={c} className="row">
            <h2>{c}</h2>
            <div className="grid">
              {products.filter((p) => p.category === c).map((p) => <ProductCard key={p.id} product={p} />)}
            </div>
          </section>
        ))}
        <p className="more"><Link to="/produits">Voir tous les produits ›</Link></p>
      </div>
    </>
  );
}
