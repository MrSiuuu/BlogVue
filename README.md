## Blog Nuxt 3 + Supabase — Issa Kouyate

Site personnel (blog + portfolio) autour de l’automatisation (n8n) et de l’IA appliquée, construit avec **Nuxt 3**, **Tailwind CSS** (dark-only) et **Supabase** (Postgres + Auth + Storage).

Tout le contenu public est en français, le code et les commentaires peuvent être en anglais.

---

## Stack technique

- **Framework** : Nuxt 3 (Vue 3, file-based routing, Nitro)
- **Style** : Tailwind CSS (thème sombre uniquement)
- **Base de données / Auth / Storage** : Supabase
- **Langue UI** : FR
- **Objectif** : blog + pages publiques + mini espace admin pour gérer le contenu (articles, glossaire, outils, partenaires).

Le schéma de la base Supabase est dans `supabase-schema.sql`.

---

## Prérequis

- Node.js (version récente LTS recommandée, 20+)
- npm (ou pnpm / yarn / bun)
- Un projet Supabase déjà créé (`https://app.supabase.com`)

---

## 1. Installation du projet (première fois)

Cloner le repo puis installer les dépendances :

```bash
git clone <URL_DU_REPO> blogVuejs
cd blogVuejs

# avec npm
npm install
```

Tu peux aussi utiliser `pnpm`, `yarn` ou `bun` si tu préfères.

---

## 2. Configuration des variables d’environnement

Le projet utilise plusieurs fichiers d’environnement :

- `.env.development` pour le développement
- `.env.production` pour la prod
- `.env.example` comme modèle **sans secrets**

### Étapes

1. Copier le modèle :

```bash
cp .env.example .env.development
```

2. Remplir les valeurs dans `.env.development` :

- `SUPABASE_URL` : URL du projet Supabase (Settings → API → Project URL)
- `SUPABASE_ANON_KEY` : clé anonyme publique
- `SUPABASE_SERVICE_ROLE_KEY` : clé service_role (**uniquement utilisée côté serveur, ne pas exposer**)
- `NUXT_PUBLIC_SITE_URL` : généralement `http://localhost:3000` en dev
- `REVALIDATE_SECRET` : une chaîne random, utilisée pour regénérer le contenu statique
- SMTP / Analytics : optionnel

En prod, tu feras la même chose avec `.env.production` (sans commit les valeurs réelles).

⚠️ Les fichiers `.env` sont **ignorés par Git** (voir `.gitignore`). Seul `.env.example` est versionné.

---

## 3. Appliquer le schéma Supabase

Le fichier `supabase-schema.sql` contient :

- les tables `articles`, `categories`, `tags`, `glossary_terms`, `tools`, `partners`, etc.
- les policies RLS de base (public vs admin/editor)

### Import rapide via Supabase

1. Aller dans ton projet Supabase → onglet **SQL Editor**
2. Créer une nouvelle requête
3. Coller le contenu de `supabase-schema.sql`
4. Exécuter le script

Tu peux aussi utiliser la CLI Supabase si tu préfères, mais l’éditeur web suffit pour démarrer.

---

## 4. Lancer le serveur de développement

Une fois les dépendances installées et `.env.development` configuré :

```bash
npm run dev
```

Par défaut, Nuxt démarre sur `http://localhost:3000`.

Les routes cibles à terme :

- `/` : page d’accueil (hero, catégories, teaser “À propos”)
- `/blog` : liste des articles
- `/blog/[slug]` : page article
- `/about`, `/contact`, `/outils`, `/glossaire`, `/partenaires`
- `/admin/*` : espace de gestion (protégé par Supabase Auth)

(Certaines routes peuvent encore être en cours d’implémentation selon l’avancement du projet.)

---

## 5. Build de production

Pour construire l’app en mode production :

```bash
npm run build
```

Pour prévisualiser localement le build :

```bash
npm run preview
```

En production, tu utiliseras les variables de `.env.production` ou l’équivalent dans la plateforme de déploiement (Vercel, Netlify, etc.).

---

## 6. Checklist “Je reviens sur le projet après une pause”

Quand tu reviens dans quelques jours / semaines, suis juste cette liste :

1. **Cloner ou pull le repo**
   - `git pull` (si le repo est déjà sur ta machine)
2. **Installer les dépendances** (si tu as changé de machine / Node / supprimé `node_modules`) :
   - `npm install`
3. **Vérifier ton `.env.development`** :
   - S’il n’existe pas, copier `.env.example` puis remplir les valeurs Supabase + SMTP.
4. **Vérifier Supabase** :
   - Confirmer que le projet et les clés n’ont pas changé.
5. **Lancer le dev server** :
   - `npm run dev` puis ouvrir `http://localhost:3000`

Si ça plante, les premiers fichiers à regarder :

- `nuxt.config.ts` → runtimeConfig Supabase
- `.env.development` → clés manquantes ou incorrectes
- `supabase-schema.sql` → vérifier que les tables existent bien dans Supabase

---

## 7. Notes de dev / journal

Si tu veux garder un journal de dev personnel, tu peux utiliser un autre fichier que `README.md` (par exemple `DEVELOPMENT_LOG.md`), mais **attention** :

- Le `.gitignore` actuel est configuré pour **ignorer tous les `.md` sauf `README.md`**.
- Donc `DEVELOPMENT_LOG.md` ne sera pas poussé sur Git (c’est volontaire pour garder le dépôt propre).

Si tu veux versionner ce journal plus tard, il suffira d’ajuster `.gitignore`.

