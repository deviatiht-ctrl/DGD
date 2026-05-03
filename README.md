# DGD Group Platform

Plateforme multi-services pour DGD Group - Complexe d'affaires haïtien.

## Structure du Projet

```
dgd-group/
├── index.html                    # Hub landing page
├── sql/                          # Schémas Supabase
├── assets/
│   ├── css/                      # Stylesheets
│   ├── js/                       # Scripts
│   └── img/                      # Images
└── pages/                        # Pages de service
```

## Services

1. **Boutique** - Mode & Accessoires
2. **SPA & Beauté** - Soins et bien-être
3. **Restaurant** - Fine dining
4. **Studio d'Enregistrement** - Production musicale
5. **Cosmétiques** - Produits de beauté
6. **Événementiel** - Planification d'événements
7. **Studio Photo/Video** - Production visuelle

## Navigation

### Navbar Loader

Toutes les pages utilisent le système `navbar-loader.js` pour injecter automatiquement la barre de navigation:

```html
<!-- Ajouter dans le head -->
<link rel="stylesheet" href="../../assets/css/navbar-loader.css">

<!-- Ajouter juste après <body> -->
<script src="../../assets/js/navbar-loader.js"></script>
```

La navbar s'injecte automatiquement avec:
- Logo DGD Group
- Liens vers tous les services
- Icône Panier avec compteur
- Icône Compte (connexion/profil)
- Menu mobile responsive

### Navigation Mobile

Chaque service a sa propre barre de navigation mobile en bas d'écran avec ses sections principales.

## Setup Supabase

1. Créer un projet Supabase
2. Exécuter les fichiers SQL dans l'ordre (01-10)
3. Configurer Storage buckets
4. Ajouter l'URL et la clé anonyme dans `assets/js/supabase-client.js`

## Développement

### CSS Variables

Les variables globales sont dans `assets/css/variables.css`:
- `--clr-black`: #0A0A0A
- `--clr-white`: #FFFFFF
- `--clr-gold`: #C9A000 (accent)
- `--font-display`: 'Cormorant Garamond'
- `--font-body`: 'Jost'

### Couleurs par Service

- Boutique: Or/Gold #C9A000
- SPA: Thé vert/Vert #2D5A27
- Restaurant: Corail/Coral #D35400
- Studio Enr: Indigo foncé #1A1A2E
- Cosmétiques: Rose poudré #E8D5D5
- Événementiel: Marine/Or #1A1A2E #C9A000
- Studio Photo: Gris anthracite #2C2C2C

## Authentification

Le système d'auth utilise Supabase Auth avec:
- Connexion email/mot de passe
- Création de compte
- Vérification admin (table dgd_admins)
- Redirection après connexion

## Pages Disponibles

### Hub
- `/index.html` - Landing page avec grille des services

### Boutique
- `/pages/boutique/index.html` - Boutique
- `/pages/boutique/product.html` - Détail produit
- `/pages/boutique/cart.html` - Panier
- `/pages/boutique/checkout.html` - Commande

### SPA
- `/pages/spa/index.html` - Accueil SPA
- `/pages/spa/services.html` - Liste des soins
- `/pages/spa/reservation.html` - Réservation

### Restaurant
- `/pages/restaurant/index.html` - Accueil
- `/pages/restaurant/menu.html` - Menu
- `/pages/restaurant/reservation.html` - Réservation table

### Studio Enregistrement
- `/pages/studio-enregistrement/index.html` - Accueil
- `/pages/studio-enregistrement/reservation.html` - Réserver session

### Cosmétiques
- `/pages/cosmetiques/index.html` - Boutique cosmétiques

### Événementiel
- `/pages/evenementiel/index.html` - Services
- `/pages/evenementiel/devis.html` - Demande de devis

### Studio Photo
- `/pages/studio-photo/index.html` - Accueil
- `/pages/studio-photo/reservation.html` - Réserver

### Auth
- `/pages/login.html` - Connexion/Inscription
- `/pages/compte.html` - Mon compte

### Admin
- `/pages/admin/dashboard.html` - Tableau de bord
