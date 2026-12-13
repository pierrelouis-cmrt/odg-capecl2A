# odg-capecl2A

Projet d'ordre de grandeur / problème ouvert de 2e année.

## Structure

Le site est un site statique avec une page d'entrée à la racine :

- `index.html` : page d'accueil / liste des articles
- `pages/` : pages secondaires du site (`article.html`, `article-2.html`, `diagram.html`, `visualisation.html`)
- `styles/` : feuilles de style globales et spécifiques
- `scripts/` : scripts front
- `assets/` : images et illustrations

## Lancer localement

```bash
python3 -m http.server 8123
```

Puis ouvrir [http://127.0.0.1:8123](http://127.0.0.1:8123).

## Build et déploiement

Exécuter `bash build-worker.sh` avec Python 3 dans une copie propre du dépôt.
Le script `scripts/hash_static_assets.py` crée les versions des CSS et JavaScript
avec les dix premiers caractères de leur SHA-256 et met à jour les références
HTML dans les sources. Le build copie les pages et ressources dans `_site/`
et génère la page 404.

À chaque push sur `main`, [GitHub Actions](.github/workflows/deploy.yml)
exécute le build, vérifie les pages et les scripts, puis publie un instantané
de `_site/` et `wrangler.jsonc` sur la branche générée `dist`.
Cloudflare Workers Builds surveille cette branche et lance `npx wrangler deploy`.
Workers Static Assets sert le site.
