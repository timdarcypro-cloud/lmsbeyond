# 🎓 LMS Admin - Système de Gestion d'Apprentissage

Un système de gestion d'apprentissage moderne et complet développé avec Next.js, Supabase et l'intelligence artificielle.

## ✨ Fonctionnalités

### 🎯 **Frontend Apprenant**
- **Dashboard personnalisé** avec suivi des cours
- **Chronomètre et barre de progression** pour chaque cours
- **Actions IA intégrées** : reformulation, schémas, cartes mentales, audio
- **Système de certification** avec partage LinkedIn
- **Interface responsive** et moderne

### 👨‍🏫 **Frontend Admin/Formateur**
- **Gestion des cours** et du contenu
- **Suivi des apprenants** avec métriques détaillées
- **Création de programmes** de formation
- **Gestion des ressources** et documents
- **Tableau de bord** avec statistiques

### 🤖 **Intelligence Artificielle**
- **Reformulation** de contenu (3 niveaux : débutant, intermédiaire, expert)
- **Génération de schémas** et diagrammes
- **Création de cartes mentales**
- **Synthèse vocale** avec ElevenLabs
- **Cache intelligent** pour optimiser les performances

### 🔐 **Authentification et Sécurité**
- **Système de rôles** : Admin, Formateur, Apprenant
- **Authentification hybride** (Supabase + localStorage)
- **Protection des routes** selon les permissions
- **Gestion des sessions** sécurisée

## 🚀 **Technologies Utilisées**

- **Frontend** : Next.js 15, React 18, TypeScript
- **Styling** : Tailwind CSS, Heroicons
- **Backend** : Supabase (PostgreSQL, Auth, Storage)
- **IA** : Google AI Studio (Gemini), OpenAI, ElevenLabs
- **Déploiement** : Vercel, Netlify
- **Cache** : Supabase Database

## 📦 **Installation**

### Prérequis
- Node.js 18+ 
- npm ou yarn
- Compte Supabase

### 1. Cloner le repository
```bash
git clone https://github.com/votre-username/LMS-Admin.git
cd LMS-Admin
```

### 2. Installer les dépendances
```bash
npm install
```

### 3. Configuration Supabase
1. Créer un projet sur [supabase.com](https://supabase.com)
2. Exécuter le script SQL dans `supabase-schema.sql`
3. Copier les clés API dans `.env.local`

### 4. Variables d'environnement
Créer un fichier `.env.local` :
```env
# Supabase
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key

# IA Services
GOOGLE_AI_API_KEY=your_google_ai_key
OPENAI_API_KEY=your_openai_key
NEXT_PUBLIC_ELEVENLABS_API_KEY=your_elevenlabs_key
```

### 5. Lancer l'application
```bash
npm run dev
```

## 🎮 **Comptes de Démo**

### Admin
- **Email** : admin@lms.com
- **Mot de passe** : demo123

### Formateur
- **Email** : formateur@lms.com
- **Mot de passe** : demo123

### Apprenant
- **Email** : apprenant@lms.com
- **Mot de passe** : demo123

## 📱 **Utilisation**

### Pour les Apprenants
1. Se connecter avec un compte apprenant
2. Parcourir les cours disponibles
3. Utiliser les actions IA pour améliorer l'apprentissage
4. Suivre sa progression avec le chronomètre

### Pour les Formateurs/Admins
1. Se connecter avec un compte formateur ou admin
2. Créer et gérer les cours
3. Suivre les performances des apprenants
4. Configurer les programmes de formation

## 🔧 **Développement**

### Structure du projet
```
src/
├── app/                    # Pages Next.js
│   ├── admin/             # Interface admin
│   ├── student/           # Interface apprenant
│   ├── auth/              # Authentification
│   └── api/               # API Routes
├── components/            # Composants React
├── lib/                   # Services et utilitaires
└── styles/               # Styles CSS
```

### Scripts disponibles
```bash
npm run dev          # Développement
npm run build        # Build de production
npm run start        # Serveur de production
npm run lint         # Linter
```

## 🚀 **Déploiement**

### Vercel (Recommandé)
1. Connecter le repository GitHub à Vercel
2. Configurer les variables d'environnement
3. Déployer automatiquement

### Netlify
1. Connecter le repository GitHub à Netlify
2. Configurer les variables d'environnement
3. Déployer

## 📊 **Fonctionnalités IA**

### Reformulation
- **3 niveaux** : Débutant, Intermédiaire, Expert
- **Cache intelligent** pour optimiser les performances
- **Interface modale** avec police SF Pro

### Audio
- **Synthèse vocale** avec ElevenLabs
- **Fallback** sur l'API Web Speech du navigateur
- **Nettoyage automatique** du texte

### Schémas et Cartes
- **Génération automatique** de diagrammes
- **Intégration Napkin AI** pour les schémas
- **Export** et partage

## 🤝 **Contribution**

1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 **Licence**

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 📞 **Support**

Pour toute question ou problème :
- Ouvrir une issue sur GitHub
- Contacter l'équipe de développement

## 🎯 **Roadmap**

- [ ] Intégration de nouvelles APIs IA
- [ ] Système de notifications push
- [ ] Mode hors-ligne
- [ ] Application mobile
- [ ] Analytics avancées
- [ ] Intégration LMS externes

---

**Développé avec ❤️ pour l'éducation moderne**