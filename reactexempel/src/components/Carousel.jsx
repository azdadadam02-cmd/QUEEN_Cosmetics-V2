import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import { ads } from '../data/ads.js';
import { img } from '../format.js';

/** Bannière d'accueil : défilement automatique toutes les 5 s, flèches et pastilles */
export default function Carousel() {
  const [i, setI] = useState(0);
  const go = (n) => setI((n + ads.length) % ads.length);

  useEffect(() => {
    const t = setTimeout(() => setI((n) => (n + 1) % ads.length), 5000);
    return () => clearTimeout(t);
  }, [i]);

  return (
    <section className="ads" aria-roledescription="carrousel">
      <div className="ads-track" style={{ transform: `translateX(-${i * 100}%)` }}>
        {ads.map((a) => (
          <div key={a.id} className="ad" style={{ backgroundImage: `url(${img(a.image)})` }}>
            <div className="ad-text">
              <span className="ad-badge">Offre exclusive</span>
              <h2>{a.title}</h2>
              <Link to="/produits" className="btn btn-light">Découvrir la collection</Link>
            </div>
          </div>
        ))}
      </div>
      <button type="button" className="ads-arrow prev" onClick={() => go(i - 1)} aria-label="Précédent">‹</button>
      <button type="button" className="ads-arrow next" onClick={() => go(i + 1)} aria-label="Suivant">›</button>
      <div className="ads-dots">
        {ads.map((a, n) => <button key={a.id} type="button" className={n === i ? 'on' : ''} onClick={() => setI(n)} aria-label={`Bannière ${n + 1}`} />)}
      </div>
    </section>
  );
}
