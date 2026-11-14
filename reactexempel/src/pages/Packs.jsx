import { packs } from '../data/packs.js';
import { img, money } from '../format.js';

export default function Packs() {
  return (
    <>
      <h1 className="page-title">Les Packs</h1>
      <div className="packs">
        {packs.map((k) => (
          <article key={k.id} className="pack" style={{ background: k.background, color: k.color }}>
            <img src={img(k.image)} alt="" loading="lazy" />
            <div>
              <h2>{k.name}</h2>
              <p className="pack-price">{money(k.price)} <del>{money(k.value)}</del></p>
              <p>Vous économisez {money(k.value - k.price)}</p>
            </div>
          </article>
        ))}
      </div>
    </>
  );
}
