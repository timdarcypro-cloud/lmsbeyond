# 🌐 Guide de Déploiement Netlify - LMS

## ✅ **Alternative à Vercel**

### **Étapes pour déployer sur Netlify :**

#### **1. Aller sur Netlify**
- Ouvrez [netlify.com](https://netlify.com)
- Connectez-vous ou créez un compte gratuit

#### **2. Déployer depuis un dossier**
- Glissez-déposez votre dossier `Nouveau-Projet` sur la page d'accueil
- Ou cliquez "Add new site" → "Deploy manually"

#### **3. Configuration**
- **Build command** : `npm run build`
- **Publish directory** : `.next`

#### **4. Variables d'environnement**
Dans "Site settings" → "Environment variables" :

```
NEXT_PUBLIC_SUPABASE_URL = https://atoajzwcvrtldkpfbluk.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY = eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImF0b2FqendjdnJ0bGRrcGZibHVrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTgzNjg3ODIsImV4cCI6MjA3Mzk0NDc4Mn0.rE9YL20-7-vidBcdmO9pXdy_t5WWqOwa5Ht_gtrye2U
GOOGLE_AI_API_KEY = demo-key
OPENAI_API_KEY = demo-key
NAPKIN_API_KEY = demo-key
NEXT_PUBLIC_ELEVENLABS_API_KEY = demo-key
```

#### **5. Déployer**
- Cliquez "Deploy site"
- Votre LMS sera accessible via l'URL Netlify !

## 🎯 **Avantages Netlify :**
- ✅ Déploiement en glisser-déposer
- ✅ Configuration automatique
- ✅ HTTPS automatique
- ✅ CDN global
- ✅ Gratuit jusqu'à 100GB/mois
