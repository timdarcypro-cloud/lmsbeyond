# Configuration ElevenLabs pour le LMS

## 🎯 **Configuration immédiate**

Créez un fichier `.env.local` à la racine du projet avec :

```bash
# Google AI Studio (obligatoire pour l'IA)
GOOGLE_AI_API_KEY=your_google_ai_api_key_here

# ElevenLabs (pour la synthèse vocale de haute qualité)
ELEVENLABS_API_KEY=sk_016d1b6843f0880ecc34e15ccb1665f65889ca8f43b615e2
NEXT_PUBLIC_ELEVENLABS_API_KEY=sk_016d1b6843f0880ecc34e15ccb1665f65889ca8f43b615e2

# Configuration de l'application
NEXT_PUBLIC_APP_URL=http://localhost:3000
NEXT_PUBLIC_APP_NAME=LMS Admin
```

## 🚀 **Fonctionnalités activées**

### ✅ **Audio haute qualité**
- **Voix** : 1000+ voix disponibles
- **Qualité** : Audio professionnel
- **Langues** : Support multilingue
- **Contrôles** : Volume, pause, téléchargement

### ✅ **Fallback automatique**
- Si ElevenLabs échoue → API Web Speech du navigateur
- Si aucune clé API → Mode démo

## 🎵 **Voix disponibles**

### Voix françaises recommandées :
- **Rachel** (Femme, professionnelle)
- **Domi** (Femme, chaleureuse)
- **Bella** (Femme, claire)
- **Antoni** (Homme, professionnel)
- **Elli** (Femme, jeune)

### Voix multilingues :
- **English** : Sarah, Michael, Emily
- **Spanish** : Sofia, Diego
- **German** : Anna, Klaus
- **Italian** : Giulia, Marco

## 🔧 **Test de la configuration**

1. **Redémarrez le serveur** :
   ```bash
   npm run dev
   ```

2. **Testez l'audio** :
   - Allez sur `http://localhost:3000/student/courses/1/learn`
   - Cliquez sur le bouton play du lecteur audio
   - L'audio devrait être de haute qualité

3. **Vérifiez les logs** :
   - Ouvrez la console du navigateur
   - Vous devriez voir "ElevenLabs audio generated"

## 💰 **Coûts ElevenLabs**

- **Gratuit** : 10,000 caractères/mois
- **Starter** : $5/mois pour 30,000 caractères
- **Creator** : $22/mois pour 100,000 caractères

## 🛠️ **Dépannage**

### Problème : "ElevenLabs failed"
- Vérifiez que la clé API est correcte
- Vérifiez votre quota ElevenLabs
- Consultez les logs de la console

### Problème : Audio ne se lance pas
- Vérifiez que le navigateur supporte l'audio
- Testez avec un autre navigateur
- Vérifiez la connexion internet

### Problème : Qualité audio faible
- ElevenLabs est configuré correctement
- Vérifiez la connexion internet
- Testez avec un texte plus court

## 📊 **Monitoring**

### Logs utiles :
```javascript
// Dans la console du navigateur
console.log('ElevenLabs audio generated:', audioUrl)
console.log('Audio duration:', duration)
console.log('Audio quality: High (ElevenLabs)')
```

### Métriques :
- Temps de génération audio
- Taux de succès ElevenLabs vs fallback
- Qualité perçue par les utilisateurs

## 🎯 **Prochaines étapes**

1. **Testez** l'audio sur différentes pages
2. **Configurez** d'autres voix si nécessaire
3. **Monitorer** l'utilisation des quotas
4. **Optimisez** la longueur des textes si besoin

L'audio de haute qualité est maintenant actif ! 🎉
