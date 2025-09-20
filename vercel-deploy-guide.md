# 🚀 Guide de Déploiement Vercel - LMS

## ✅ **Votre application est prête !**

### **Étapes pour déployer :**

#### **1. Aller sur Vercel**
- Ouvrez [vercel.com](https://vercel.com) dans votre navigateur
- Connectez-vous avec votre compte (ou créez-en un gratuitement)

#### **2. Importer le projet**
- Cliquez sur "Add New..." → "Project"
- Cliquez sur "Import Git Repository" OU "Browse All Templates"
- Sélectionnez "Upload" ou "Import from GitHub"

#### **3. Uploader votre projet**
- Glissez-déposez votre dossier `Nouveau-Projet` entier
- Ou sélectionnez le dossier via "Choose Folder"

#### **4. Configuration du projet**
- **Framework Preset** : Next.js (détecté automatiquement)
- **Root Directory** : `./` (par défaut)
- **Build Command** : `npm run build` (par défaut)
- **Output Directory** : `.next` (par défaut)

#### **5. Variables d'environnement**
Ajoutez ces variables dans la section "Environment Variables" :

```
NEXT_PUBLIC_SUPABASE_URL = https://atoajzwcvrtldkpfbluk.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY = eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImF0b2FqendjdnJ0bGRrcGZibHVrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTgzNjg3ODIsImV4cCI6MjA3Mzk0NDc4Mn0.rE9YL20-7-vidBcdmO9pXdy_t5WWqOwa5Ht_gtrye2U
GOOGLE_AI_API_KEY = demo-key
OPENAI_API_KEY = demo-key
NAPKIN_API_KEY = demo-key
NEXT_PUBLIC_ELEVENLABS_API_KEY = demo-key
```

#### **6. Déployer**
- Cliquez sur "Deploy"
- Attendez 2-3 minutes
- Votre LMS sera accessible via l'URL fournie !

## 🎯 **Comptes de démo à partager :**
- **Admin** : `admin@lms.com` / `demo123`
- **Formateur** : `formateur@lms.com` / `demo123`
- **Apprenant** : `apprenant@lms.com` / `demo123`

## ✨ **Fonctionnalités disponibles :**
- ✅ Dashboard admin complet
- ✅ Interface apprenant avec cours
- ✅ Authentification Supabase
- ✅ Fonctionnalités IA (reformulation, audio, schémas)
- ✅ Cache intelligent
- ✅ Suivi de progression
- ✅ Messagerie
- ✅ Certifications

**Votre LMS sera accessible 24/7 via l'URL Vercel !** 🚀
