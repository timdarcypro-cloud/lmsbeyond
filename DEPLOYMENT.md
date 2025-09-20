# 🚀 Guide de déploiement du LMS

## 📋 Prérequis

- Compte Vercel (gratuit)
- Compte Supabase (gratuit)
- Variables d'environnement configurées

## 🌐 Déploiement sur Vercel

### 1. **Préparer le projet**
```bash
# Installer Vercel CLI
npm install -g vercel

# Se connecter à Vercel
vercel login
```

### 2. **Déployer**
```bash
# Déployer le projet
vercel

# Suivre les instructions
# - Lier à un projet existant ou créer un nouveau
# - Configurer les variables d'environnement
```

### 3. **Configurer les variables d'environnement**

Dans le dashboard Vercel, ajouter :

| Variable | Valeur |
|----------|--------|
| `NEXT_PUBLIC_SUPABASE_URL` | `https://atoajzwcvrtldkpfbluk.supabase.co` |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...` |
| `GOOGLE_AI_API_KEY` | `demo-key` (ou votre vraie clé) |
| `OPENAI_API_KEY` | `demo-key` (ou votre vraie clé) |
| `NAPKIN_API_KEY` | `demo-key` (ou votre vraie clé) |
| `NEXT_PUBLIC_ELEVENLABS_API_KEY` | `demo-key` (ou votre vraie clé) |

## 🔗 URLs de déploiement

- **Production** : `https://votre-projet.vercel.app`
- **Preview** : `https://votre-projet-git-branch.vercel.app`

## 👥 Comptes de démo

| Rôle | Email | Mot de passe |
|------|-------|--------------|
| 👑 **Admin** | `admin@lms.com` | `demo123` |
| 👨‍🏫 **Formateur** | `formateur@lms.com` | `demo123` |
| 🎓 **Apprenant** | `apprenant@lms.com` | `demo123` |

## 🛠️ Commandes utiles

```bash
# Déployer en production
vercel --prod

# Voir les logs
vercel logs

# Redéployer
vercel --prod --force
```

## 📱 Pages disponibles

- **Connexion** : `/auth/login`
- **Interface Apprenant** : `/student`
- **Interface Admin** : `/admin`
- **Test Migration** : `/test-migration`

## 🔧 Maintenance

- **Logs** : Dashboard Vercel → Functions → Logs
- **Analytics** : Dashboard Vercel → Analytics
- **Base de données** : Dashboard Supabase → Table Editor
