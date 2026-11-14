export default function Stars({ value = 0 }) {
  const full = Math.round(value);
  return (
    <span className="stars" role="img" aria-label={`${full} sur 5`}>
      {[1, 2, 3, 4, 5].map((i) => <i key={i} className={i <= full ? 'on' : ''}>★</i>)}
    </span>
  );
}
