# QUEEN Cosmetics — exemple React (sans Laravel, sans base de données)

Mini-site 100 % React (Vite) avec le même design que le site complet.
Les produits, packs et bannières viennent de fichiers dans `src/data/` ; le panier est gardé dans le navigateur (localStorage).

```bash
npm install
npm run dev      # http://localhost:5173
npm run build    # dossier dist/
```

| Page | Chemin |
|------|--------|
| Accueil (bannière + catégories) | `/` |
| Produits (recherche, catégorie, tri) | `/produits` |
| Fiche produit (quantité, panier, favoris) | `/produits/:id` |
| Packs | `/packs` |
| Panier + formulaire de commande (simulé) | `/panier` |

Pour changer un produit, modifiez `src/data/products.js` et mettez l'image dans `public/images/`.
