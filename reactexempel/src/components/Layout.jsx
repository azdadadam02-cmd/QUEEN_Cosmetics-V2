import { useEffect } from 'react';
import { Link, NavLink, Outlet, useLocation } from 'react-router-dom';
import { useCart } from '../cart.jsx';
import { img } from '../format.js';

const LINKS = [
  ['/', 'Accueil', true],
  ['/produits', 'Produits'],
  ['/packs', 'Les Packs'],
  ['/panier', 'Panier'],
];

export default function Layout() {
  const { pathname } = useLocation();
  const { count } = useCart();
  useEffect(() => {
    window.scrollTo(0, 0);
  }, [pathname]);

  return (
    <>
      <div className="brand-bar">QUEEN-Cosmetics</div>
      <header className="nav-wrap">
        <nav className="nav" aria-label="Navigation principale">
          <Link to="/" className="nav-logo" aria-label="Accueil"><img src={img('logo.webp')} alt="QUEEN Cosmetics" /></Link>
          <div className="nav-links">
            {LINKS.map(([to, label, end]) => (
              <NavLink key={to} to={to} end={end}>
                {label}{to === '/panier' && count > 0 && <b className="badge">{count}</b>}
              </NavLink>
            ))}
          </div>
        </nav>
      </header>
      <main className="container"><Outlet /></main>
      <footer className="footer">
        <div className="footer-in">
          <strong>QUEEN <span>Cosmetics</span></strong>
          <span>Paiement à la livraison · Livraison partout au Maroc · Produits authentiques</span>
          <span>© QUEEN Cosmetics</span>
        </div>
      </footer>
    </>
  );
}
