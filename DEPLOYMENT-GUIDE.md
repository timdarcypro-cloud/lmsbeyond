# 🚀 Guide de Déploiement LMS

## 📋 **Prérequis**

- Compte GitHub
- Compte Vercel (recommandé) ou Netlify
- Compte Supabase
- Variables d'environnement configurées

## 🎯 **Déploiement Vercel (Recommandé)**

### 1. **Préparer le repository GitHub**
- Créer un repository sur GitHub
- Uploader tous les fichiers du projet
- Exclure : `.next/`, `node_modules/`, `.env.local`

### 2. **Connecter à Vercel**
1. Aller sur [vercel.com](https://vercel.com)
2. Se connecter avec GitHub
3. Cliquer "New Project"
4. Sélectionner le repository LMS
5. Cliquer "Import"

### 3. **Configuration Vercel**
- **Framework Preset** : Next.js
- **Root Directory** : `./`
- **Build Command** : `npm run build`
- **Output Directory** : `.next`

### 4. **Variables d'environnement**
Ajouter dans Vercel :
```
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
GOOGLE_AI_API_KEY=your_google_ai_key
OPENAI_API_KEY=your_openai_key
NEXT_PUBLIC_ELEVENLABS_API_KEY=your_elevenlabs_key
```

### 5. **Déployer**
- Cliquer "Deploy"
- Attendre 2-3 minutes
- Votre LMS sera en ligne !

## 🌐 **Déploiement Netlify**

### 1. **Connecter à Netlify**
1. Aller sur [netlify.com](https://netlify.com)
2. Se connecter avec GitHub
3. Cliquer "New site from Git"
4. Sélectionner le repository LMS

### 2. **Configuration Netlify**
- **Build command** : `npm run build`
- **Publish directory** : `.next`
- **Node version** : 18

### 3. **Variables d'environnement**
Ajouter dans Netlify :
```
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
GOOGLE_AI_API_KEY=your_google_ai_key
OPENAI_API_KEY=your_openai_key
NEXT_PUBLIC_ELEVENLABS_API_KEY=your_elevenlabs_key
```

## 🔧 **Configuration Supabase**

### 1. **Créer le projet**
1. Aller sur [supabase.com](https://supabase.com)
2. Créer un nouveau projet
3. Noter l'URL et la clé anon

### 2. **Exécuter le script SQL**
1. Aller dans l'onglet "SQL Editor"
2. Copier-coller le contenu de `supabase-schema.sql`
3. Exécuter le script

### 3. **Configurer l'authentification**
1. Aller dans "Authentication" > "Settings"
2. Configurer les providers si nécessaire
3. Activer l'authentification par email

## 📱 **Test du déploiement**

### 1. **Vérifier l'accès**
- Tester la page de connexion
- Vérifier les redirections selon les rôles
- Tester les comptes de démo

### 2. **Tester les fonctionnalités**
- Actions IA (reformulation, audio, schémas)
- Chronomètre et progression
- Interface admin et apprenant

### 3. **Vérifier les performances**
- Temps de chargement
- Fonctionnement du cache
- Responsive design

## 🚨 **Dépannage**

### Erreur de build
- Vérifier les variables d'environnement
- Vérifier la configuration TypeScript
- Vérifier les dépendances

### Erreur 404
- Vérifier la configuration des routes
- Vérifier le fichier `next.config.js`

### Erreur Supabase
- Vérifier les clés API
- Vérifier la configuration de la base de données
- Vérifier les permissions

## 📊 **Monitoring**

### Vercel
- Dashboard Vercel pour les métriques
- Logs en temps réel
- Analytics intégrées

### Netlify
- Dashboard Netlify pour les métriques
- Logs de déploiement
- Analytics intégrées

## 🔄 **Mises à jour**

### Déploiement automatique
- Push sur la branche `main` = déploiement automatique
- Pull requests = preview deployments

### Déploiement manuel
- Aller dans le dashboard de la plateforme
- Cliquer "Redeploy" ou "Deploy"

## 📞 **Support**

En cas de problème :
1. Vérifier les logs de déploiement
2. Vérifier la configuration
3. Ouvrir une issue sur GitHub
4. Contacter l'équipe de développement

---

**Votre LMS est maintenant en ligne ! 🎉**
