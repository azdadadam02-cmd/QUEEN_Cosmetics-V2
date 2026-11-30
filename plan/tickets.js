// Tableau Jira de QUEEN Cosmetics : une ligne par ticket.
// statut : todo | doing | review | done   —   priorite : haute | moyenne | basse
window.EQUIPE = {
  YA: { nom: 'Yassine Azdad', role: 'Backend Laravel & base de données', couleur: '#735a65' },
  MA: { nom: 'Mohamed Adda', role: 'Frontend espace client (Next.js)', couleur: '#2f6f8f' },
  AO: { nom: 'Adam Oualdali', role: 'Espaces gestion & DevOps', couleur: '#b5651d' },
};

window.EPICS = {
  CAT: 'Catalogue & produit',
  CMD: 'Panier & commandes',
  PRF: 'Profil client',
  PCK: 'Packs',
  ADM: 'Administration',
  SEC: 'Sécurité & données',
  OPS: 'DevOps & supervision',
};

window.TICKETS = [
  // ── Yassine Azdad : backend & base ──
  { id: 1, titre: 'Variantes produits (couleurs, tailles) avec stock par variante', epic: 'CAT', qui: 'YA', statut: 'done', priorite: 'haute', type: 'story' },
  { id: 2, titre: 'Galerie d’images produit (images_produits)', epic: 'CAT', qui: 'YA', statut: 'done', priorite: 'moyenne', type: 'story' },
  { id: 3, titre: 'Avis produits : modération par l’admin avant publication', epic: 'CAT', qui: 'YA', statut: 'done', priorite: 'haute', type: 'story' },
  { id: 4, titre: 'API packs : prix réparti sur les produits à la commande', epic: 'PCK', qui: 'YA', statut: 'done', priorite: 'haute', type: 'story' },
  { id: 5, titre: 'Table reclamations + API reports (client écrit, admin lit)', epic: 'PRF', qui: 'YA', statut: 'done', priorite: 'moyenne', type: 'story' },
  { id: 6, titre: 'Favoris : API ajouter / retirer / lister', epic: 'PRF', qui: 'YA', statut: 'done', priorite: 'moyenne', type: 'story' },
  { id: 7, titre: 'Liens de service (WhatsApp, Instagram…) saisis par l’admin', epic: 'ADM', qui: 'YA', statut: 'done', priorite: 'basse', type: 'story' },
  { id: 8, titre: 'Bug : quantité enregistrée à 0 après ajout de variantes', epic: 'CAT', qui: 'YA', statut: 'done', priorite: 'haute', type: 'bug' },
  { id: 9, titre: 'Retirer queen_db.sql du dépôt GitHub et passer le dépôt en privé', epic: 'SEC', qui: 'YA', statut: 'done', priorite: 'haute', type: 'bug' },
  { id: 10, titre: 'Réécrire l’historique Git pour effacer l’ancien dump SQL', epic: 'SEC', qui: 'YA', statut: 'todo', priorite: 'moyenne', type: 'tâche' },
  { id: 11, titre: 'Calculer la répartition des notes côté serveur (au-delà de 50 avis)', epic: 'CAT', qui: 'YA', statut: 'todo', priorite: 'basse', type: 'tâche' },
  { id: 12, titre: 'Limite d’API : distinguer les appels du serveur Next de ceux des clients', epic: 'SEC', qui: 'YA', statut: 'todo', priorite: 'moyenne', type: 'tâche' },
  { id: 13, titre: 'Tests backend : 85 tests verts (PHPUnit)', epic: 'SEC', qui: 'YA', statut: 'done', priorite: 'moyenne', type: 'tâche' },

  // ── Mohamed Adda : frontend client ──
  { id: 14, titre: 'Catalogue : barre catégories sticky, 6 produits par ligne, VOIR PLUS', epic: 'CAT', qui: 'MA', statut: 'done', priorite: 'haute', type: 'story' },
  { id: 15, titre: 'Pagination 12 produits par page + sous-catégories', epic: 'CAT', qui: 'MA', statut: 'done', priorite: 'moyenne', type: 'story' },
  { id: 16, titre: 'Fiche produit : galerie, variantes, achats, favoris, description', epic: 'CAT', qui: 'MA', statut: 'done', priorite: 'haute', type: 'story' },
  { id: 17, titre: 'Bloc des notes (moyenne /5 + barres par étoile)', epic: 'CAT', qui: 'MA', statut: 'done', priorite: 'moyenne', type: 'story' },
  { id: 18, titre: 'Aligner le bas de la galerie avec la zone d’achat', epic: 'CAT', qui: 'MA', statut: 'review', priorite: 'basse', type: 'bug' },
  { id: 19, titre: 'Profil : design 60-30-10, cartes infos + bouton Modifier', epic: 'PRF', qui: 'MA', statut: 'done', priorite: 'haute', type: 'story' },
  { id: 20, titre: 'Profil : page Report avec confirmation Envoyer / Annuler', epic: 'PRF', qui: 'MA', statut: 'done', priorite: 'moyenne', type: 'story' },
  { id: 21, titre: 'Mon favoris : cartes alignées', epic: 'PRF', qui: 'MA', statut: 'done', priorite: 'basse', type: 'bug' },
  { id: 22, titre: 'Panier : suggestions de la même sous-catégorie', epic: 'CMD', qui: 'MA', statut: 'done', priorite: 'moyenne', type: 'story' },
  { id: 23, titre: 'Page Les Packs (6 par page) + fiche pack avec achat', epic: 'PCK', qui: 'MA', statut: 'done', priorite: 'haute', type: 'story' },
  { id: 24, titre: 'Animations GSAP + défilement Lenis', epic: 'CAT', qui: 'MA', statut: 'done', priorite: 'basse', type: 'tâche' },
  { id: 25, titre: 'Vérifier tout le site en version mobile', epic: 'CAT', qui: 'MA', statut: 'todo', priorite: 'haute', type: 'tâche' },
  { id: 26, titre: 'Lancer npm run build et corriger les erreurs', epic: 'CAT', qui: 'MA', statut: 'doing', priorite: 'haute', type: 'tâche' },

  // ── Adam Oualdali : gestion & DevOps ──
  { id: 27, titre: 'Onglet Packs pour responsable produits et admin', epic: 'PCK', qui: 'AO', statut: 'done', priorite: 'haute', type: 'story' },
  { id: 28, titre: 'Champ quantité toujours visible dans la modification produit', epic: 'ADM', qui: 'AO', statut: 'done', priorite: 'moyenne', type: 'bug' },
  { id: 29, titre: 'Page admin Reports (lecture des réclamations)', epic: 'ADM', qui: 'AO', statut: 'done', priorite: 'moyenne', type: 'story' },
  { id: 30, titre: 'Docker : MariaDB + Laravel + Next.js (docker-compose)', epic: 'OPS', qui: 'AO', statut: 'done', priorite: 'haute', type: 'story' },
  { id: 31, titre: 'Images publiées sur Docker Hub (adeex777/queen-*)', epic: 'OPS', qui: 'AO', statut: 'done', priorite: 'moyenne', type: 'story' },
  { id: 32, titre: 'Grafana : tableau de bord ventes (QUEEN DB)', epic: 'OPS', qui: 'AO', statut: 'done', priorite: 'moyenne', type: 'story' },
  { id: 33, titre: 'Grafana : performance serveur (Prometheus + cAdvisor)', epic: 'OPS', qui: 'AO', statut: 'done', priorite: 'moyenne', type: 'story' },
  { id: 34, titre: 'Jenkins : pipeline relié au dépôt, tests backend + frontend', epic: 'OPS', qui: 'AO', statut: 'done', priorite: 'haute', type: 'story' },
  { id: 35, titre: 'Jenkins : étape de déploiement après les tests', epic: 'OPS', qui: 'AO', statut: 'todo', priorite: 'moyenne', type: 'story' },
  { id: 36, titre: 'Régénérer le token GitHub exposé et mettre à jour github-queen', epic: 'SEC', qui: 'AO', statut: 'doing', priorite: 'haute', type: 'bug' },
  { id: 37, titre: 'Alertes Grafana : CPU / RAM trop hauts, rupture de stock', epic: 'OPS', qui: 'AO', statut: 'todo', priorite: 'basse', type: 'story' },
  { id: 38, titre: 'Production : remplacer artisan serve par php-fpm + nginx', epic: 'OPS', qui: 'AO', statut: 'todo', priorite: 'moyenne', type: 'tâche' },
  { id: 39, titre: 'Committer les fichiers Docker Hub (compose, image db, entrypoint)', epic: 'OPS', qui: 'AO', statut: 'review', priorite: 'moyenne', type: 'tâche' },
];
