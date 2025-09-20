# Configuration du LMS - Services IA

## Variables d'environnement requises

Créez un fichier `.env.local` à la racine du projet avec les variables suivantes :

```bash
# OpenAI API (pour la reformulation et génération de contenu)
OPENAI_API_KEY=your_openai_api_key_here

# Google AI Studio (pour toutes les transformations IA)
GOOGLE_AI_API_KEY=your_google_ai_api_key_here

# Napkin AI (pour la génération de diagrammes avancés)
NAPKIN_API_KEY=your_napkin_api_key_here

# ElevenLabs (pour la synthèse vocale de qualité)
ELEVENLABS_API_KEY=your_elevenlabs_api_key_here

# Azure Cognitive Services (pour la synthèse vocale)
AZURE_SPEECH_KEY=your_azure_speech_key_here
AZURE_SPEECH_REGION=your_azure_region_here

# Configuration de l'application
NEXT_PUBLIC_APP_URL=http://localhost:3000
NEXT_PUBLIC_APP_NAME=LMS Admin
```

## Services IA intégrés

### 1. Google AI Studio (Gemini)
- **Utilisation** : Reformulation, diagrammes, cartes mentales, scripts audio
- **Configuration** : `GOOGLE_AI_API_KEY`
- **Avantages** : Gratuit, performant, fiable

### 2. OpenAI
- **Utilisation** : Reformulation de contenu (fallback)
- **Configuration** : `OPENAI_API_KEY`
- **Avantages** : Qualité élevée, mais payant

### 3. Napkin AI
- **Utilisation** : Génération de diagrammes avancés
- **Configuration** : `NAPKIN_API_KEY`
- **Avantages** : Diagrammes professionnels

### 4. Services TTS (Text-to-Speech)

#### API Web Speech (navigateur)
- **Utilisation** : Lecteur audio intégré
- **Configuration** : Aucune
- **Avantages** : Gratuit, intégré au navigateur

#### ElevenLabs
- **Utilisation** : Synthèse vocale de qualité
- **Configuration** : `ELEVENLABS_API_KEY`
- **Avantages** : Voix naturelles, multilingue

#### Azure Cognitive Services
- **Utilisation** : Synthèse vocale professionnelle
- **Configuration** : `AZURE_SPEECH_KEY` et `AZURE_SPEECH_REGION`
- **Avantages** : Qualité professionnelle, nombreuses voix

## Fonctionnalités améliorées

### 1. Génération de diagrammes
- **Amélioration** : Règles strictes pour éviter les diagrammes trop simples
- **Minimum** : 5-8 nœuds avec labels descriptifs
- **Styles** : Couleurs et connexions logiques
- **Types** : Flowcharts, cartes mentales, diagrammes de séquence

### 2. Lecteur audio intégré
- **Fonctionnalités** :
  - Lecture directe dans le LMS
  - Contrôles de lecture (play, pause, stop)
  - Sélection de voix
  - Contrôle du volume
  - Téléchargement du script
- **Support** : API Web Speech du navigateur
- **Intégration** : Pages d'apprentissage, modales IA

### 3. Scripts audio optimisés
- **Format** : Scripts adaptés à la synthèse vocale
- **Structure** : Pauses naturelles, transitions fluides
- **Langage** : Clair et accessible aux apprenants
- **Conseils** : Instructions techniques et d'écoute

## Utilisation

### 1. Dans l'éditeur de contenu
- Utilisez les boutons d'actions IA pour transformer le contenu
- Le lecteur audio s'affiche automatiquement pour les scripts

### 2. Dans les pages d'apprentissage
- Le lecteur audio est intégré en haut de chaque chapitre
- Les apprenants peuvent écouter le contenu directement

### 3. Génération de diagrammes
- Les diagrammes sont plus détaillés et informatifs
- Styles de couleurs pour différencier les éléments
- Connexions logiques entre tous les nœuds

## Dépannage

### Problèmes courants

1. **API non configurée**
   - Vérifiez que les clés API sont correctement définies
   - Redémarrez le serveur après modification du .env.local

2. **Diagrammes trop simples**
   - Les nouvelles règles garantissent des diagrammes détaillés
   - Minimum 5 nœuds avec labels descriptifs

3. **Audio ne fonctionne pas**
   - Vérifiez que le navigateur supporte l'API Web Speech
   - Testez avec différents navigateurs

4. **Erreurs de génération**
   - Consultez les logs de la console
   - Vérifiez les quotas des services IA

## Support

Pour toute question ou problème :
1. Consultez les logs de la console
2. Vérifiez la configuration des variables d'environnement
3. Testez avec des clés API valides
