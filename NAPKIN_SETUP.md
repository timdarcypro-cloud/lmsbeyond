# Configuration de l'API Napkin pour les Schémas

## 🎨 **Intégration Napkin AI pour les Schémas Visuels**

L'API Napkin AI permet de générer des schémas et diagrammes visuels de haute qualité à partir de descriptions textuelles.

## 📋 **Étapes de Configuration**

### 1. **Obtenir une Clé API Napkin**

1. **Contactez Napkin AI** : Envoyez une demande à `api@napkin.ai`
2. **Demandez l'accès** : Mentionnez que vous développez un LMS éducatif
3. **Recevez votre clé** : Vous obtiendrez un token d'accès

### 2. **Configuration de la Clé API**

Ajoutez votre clé API dans le fichier `.env.local` :

```bash
# API Napkin pour les schémas visuels
NAPKIN_API_KEY=votre_cle_api_napkin_ici
```

### 3. **Redémarrage du Serveur**

```bash
npm run dev
```

## 🚀 **Fonctionnalités Disponibles**

### **Schémas Professionnels**
- **Styles variés** : 15 styles professionnels intégrés
- **Formats** : SVG, PNG, PPT
- **Qualité** : Haute résolution et professionnelle
- **Multilingue** : Support du français

### **Types de Schémas**
- **Diagrammes** : Schémas techniques et organisationnels
- **Cartes mentales** : Organisation visuelle des concepts
- **Flux de processus** : Workflows et procédures
- **Architectures** : Structures et relations

## 🎯 **Utilisation dans le LMS**

### **Boutons Flottants**
- **Schéma** : Génère un diagramme visuel professionnel
- **Carte mentale** : Crée une carte conceptuelle

### **Processus de Génération**
1. **Sélection** : L'apprenant sélectionne du contenu
2. **Clic** : Clique sur "Schéma" ou "Carte mentale"
3. **Génération** : Napkin AI crée le visuel (30 secondes max)
4. **Affichage** : Le schéma s'affiche dans la modal

## 🔧 **Configuration Avancée**

### **Styles Disponibles**
- `professional` : Style professionnel (défaut)
- `mindmap` : Style carte mentale
- `flowchart` : Style organigramme
- `technical` : Style technique
- `creative` : Style créatif

### **Formats de Sortie**
- `svg` : Vectoriel, scalable (défaut)
- `png` : Image bitmap haute résolution
- `ppt` : PowerPoint pour présentations

### **Personnalisation**
- **Dimensions** : 800x600 par défaut
- **Couleurs** : Automatiques selon le style
- **Langue** : Français par défaut

## 📊 **Exemples d'Utilisation**

### **Contenu Éducatif**
```
"Les 4 piliers de la négociation commerciale : Préparation, Écoute active, Communication, Créativité"
```

### **Résultat Napkin**
- Schéma visuel avec 4 branches principales
- Icônes et couleurs professionnelles
- Labels en français
- Structure hiérarchique claire

## ⚠️ **Limitations et Considérations**

### **Limites de l'API**
- **Temps de génération** : 10-30 secondes par schéma
- **Taille du prompt** : Maximum 2000 caractères
- **Variations** : 1-4 variations par requête
- **Rate limiting** : Respecter les limites de l'API

### **Gestion d'Erreurs**
- **Clé API manquante** : Message d'erreur explicite
- **Timeout** : Fallback après 30 secondes
- **Erreur de génération** : Affichage du message d'erreur
- **Image non chargée** : Message de fallback

## 🎨 **Avantages de Napkin AI**

### **Qualité Professionnelle**
- **Design moderne** : Schémas esthétiques et clairs
- **Cohérence** : Style uniforme dans toute l'application
- **Scalabilité** : Vectoriel pour toutes les tailles

### **Facilité d'Intégration**
- **API simple** : Intégration en quelques lignes
- **Gestion asynchrone** : Polling automatique du statut
- **Fallback robuste** : Gestion d'erreurs complète

## 🔄 **Workflow de Génération**

```mermaid
graph TD
    A[Apprenant sélectionne contenu] --> B[Clic sur Schéma]
    B --> C[Envoi à l'API Napkin]
    C --> D[Création du visual]
    D --> E[Polling du statut]
    E --> F{Statut?}
    F -->|En cours| E
    F -->|Terminé| G[Affichage du schéma]
    F -->|Erreur| H[Message d'erreur]
    G --> I[Apprenant peut utiliser le schéma]
```

## 📞 **Support**

- **Documentation** : [api.napkin.ai](https://api.napkin.ai)
- **Support** : api@napkin.ai
- **GitHub** : [Napkin-AI-API](https://github.com/moshehbenavraham/Napkin-AI-API)

---

**Note** : L'API Napkin AI est en préversion et l'accès est sur invitation. Contactez-les pour obtenir votre clé API.
