import { useMemo, useState } from 'react';
import ProductCard from '../components/ProductCard.jsx';
import { products } from '../data/products.js';

const CATEGORIES = [...new Set(products.map((p) => p.category))];

export default function Products() {
  const [q, setQ] = useState('');
  const [cat, setCat] = useState('');
  const [sort, setSort] = useState('');

  const list = useMemo(() => {
    const needle = q.trim().toLowerCase();
    const out = products.filter((p) => (!cat || p.category === cat) && (!needle || `${p.name} ${p.brand || ''}`.toLowerCase().includes(needle)));
    if (sort === 'asc') out.sort((a, b) => a.price - b.price);
    if (sort === 'desc') out.sort((a, b) => b.price - a.price);
    return out;
  }, [q, cat, sort]);

  return (
    <>
      <h1 className="page-title">Nos produits</h1>
      <div className="filters">
        <input type="search" value={q} onChange={(e) => setQ(e.target.value)} placeholder="Rechercher…" aria-label="Rechercher" />
        <select value={cat} onChange={(e) => setCat(e.target.value)} aria-label="Catégorie">
          <option value="">Catégorie : toutes</option>
          {CATEGORIES.map((c) => <option key={c}>{c}</option>)}
        </select>
        <select value={sort} onChange={(e) => setSort(e.target.value)} aria-label="Tri">
          <option value="">Tri : par défaut</option>
          <option value="asc">Prix croissant</option>
          <option value="desc">Prix décroissant</option>
        </select>
        <span className="count">{list.length} produit(s)</span>
      </div>
      {list.length ? <div className="grid">{list.map((p) => <ProductCard key={p.id} product={p} />)}</div> : <p className="empty">Aucun produit ne correspond.</p>}
    </>
  );
}
