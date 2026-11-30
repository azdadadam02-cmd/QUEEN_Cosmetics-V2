/**
 * Lecture de l'API Laravel depuis les Server Components (accueil, catalogue, fiche produit).
 * Pas de cache : prix, promos et stock doivent toujours être à jour.
 */
export const API_URL = (process.env.NEXT_PUBLIC_API_URL || 'http://localhost:8000').replace(/\/$/, '');
// Côté serveur seulement : sous Docker, « localhost » désigne le conteneur Next lui-même, Laravel est joint par le réseau interne
export const SERVER_API_URL = (process.env.API_INTERNAL_URL || API_URL).replace(/\/$/, '');

export async function apiGet(path) {
  const res = await fetch(`${SERVER_API_URL}/api${path}`, {
    headers: { Accept: 'application/json' },
    cache: 'no-store',
  });
  if (res.status === 404) return null;
  if (!res.ok) throw new Error(`API ${res.status} sur ${path}`);
  return res.json();
}
