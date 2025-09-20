# 🎯 Système de Tracking des Cours

## 📋 Vue d'ensemble

Le système de tracking des cours permet de suivre la progression des étudiants et de mesurer le temps passé sur chaque formation. Il inclut une barre de progression visuelle, un chronomètre intelligent et des métriques détaillées pour les administrateurs.

## ✨ Fonctionnalités

### 🎓 Interface Étudiant

#### **Barre de Progression**
- **Position** : Sous le fil d'Ariane
- **Fonctionnalité** : Affiche la progression basée sur les chapitres terminés
- **Interactivité** : Clic sur les numéros de chapitres pour naviguer
- **Indicateurs visuels** :
  - 🟢 Vert : Chapitre terminé
  - 🔵 Bleu : Chapitre actuel
  - ⚪ Gris : Chapitre à venir

#### **Chronomètre Intelligent**
- **Position** : Coin supérieur droit
- **Mode compact** : Icône de chronomètre avec statut
- **Mode étendu** : Affichage complet du temps avec contrôles
- **Fonctionnalités** :
  - ⏯️ Pause/Reprise automatique
  - ⏹️ Reset du temps
  - 📊 Affichage du temps formaté (HH:MM:SS)
  - 🔄 Synchronisation en temps réel

### 🔧 Interface Admin

#### **Métriques Détaillées**
- **Étudiants actifs** : Nombre d'étudiants en cours de formation
- **Cours en cours** : Nombre de formations actives
- **Temps moyen** : Durée moyenne de formation
- **Progression moyenne** : Pourcentage moyen de completion

#### **Tableau de Suivi**
- **Informations par étudiant** :
  - ID étudiant
  - Cours suivi
  - Heure de début
  - Dernière activité
  - Temps total passé
  - Progression en pourcentage
  - Statut (Actif/Inactif)

#### **Fonctionnalités d'Export**
- **Export CSV** : Téléchargement des métriques
- **Filtres** : Par cours et par étudiant
- **Actualisation** : Mise à jour en temps réel

## 🏗️ Architecture Technique

### **Composants**

#### **`CourseTrackingService`**
```typescript
// Service principal de tracking
class CourseTrackingService {
  initializeCourse(courseId: string, studentId: string)
  startTracking()
  pauseTracking()
  resumeTracking()
  completeChapter(chapterId: string)
  changeChapter(chapterIndex: number)
  getFormattedTime(): string
  getProgressPercentage(totalChapters: number): number
  getStats()
}
```

#### **`useCourseTracking` Hook**
```typescript
// Hook React pour l'intégration
const {
  isActive,
  formattedTime,
  progressPercentage,
  completedChapters,
  currentChapter,
  startTracking,
  pauseTracking,
  completeChapter,
  changeChapter
} = useCourseTracking({ courseId, studentId })
```

#### **`ProgressBar` Component**
```typescript
// Barre de progression visuelle
<ProgressBar
  currentChapter={currentChapter}
  totalChapters={totalChapters}
  completedChapters={completedChapters}
  onChapterClick={handleChapterChange}
/>
```

#### **`TimerWidget` Component**
```typescript
// Chronomètre discret
<TimerWidget
  formattedTime={formattedTime}
  isActive={isActive}
  onPlay={startTracking}
  onPause={pauseTracking}
  onReset={handleReset}
/>
```

### **Stockage des Données**

#### **localStorage Structure**
```typescript
interface CourseProgress {
  courseId: string
  studentId: string
  startTime: number
  lastActivity: number
  totalTime: number
  chaptersCompleted: string[]
  isActive: boolean
  currentChapter: number
}
```

#### **Clé de Stockage**
```typescript
const storageKey = `course_tracking`
const dataKey = `${courseId}_${studentId}`
```

## 🚀 Utilisation

### **Intégration dans une Page de Cours**

```typescript
import { useCourseTracking } from '@/hooks/useCourseTracking'
import ProgressBar from '@/components/ProgressBar'
import TimerWidget from '@/components/TimerWidget'

export default function CoursePage() {
  const {
    isActive,
    formattedTime,
    progressPercentage,
    completedChapters,
    startTracking,
    pauseTracking,
    completeChapter,
    changeChapter
  } = useCourseTracking({ 
    courseId: 'course-1', 
    studentId: 'student-1' 
  })

  return (
    <div>
      {/* Barre de progression */}
      <ProgressBar
        currentChapter={currentChapter}
        totalChapters={totalChapters}
        completedChapters={completedChapters}
        onChapterClick={changeChapter}
      />
      
      {/* Contenu du cours */}
      <div>...</div>
      
      {/* Chronomètre */}
      <TimerWidget
        formattedTime={formattedTime}
        isActive={isActive}
        onPlay={startTracking}
        onPause={pauseTracking}
      />
    </div>
  )
}
```

### **Affichage des Métriques Admin**

```typescript
import StudentMetrics from '@/components/StudentMetrics'

export default function AdminPage() {
  return (
    <div>
      <StudentMetrics />
    </div>
  )
}
```

## 🧪 Test du Système

### **Page de Test**
Accédez à `/test-tracking` pour tester toutes les fonctionnalités :

- ✅ Navigation entre chapitres
- ✅ Marquage des chapitres comme terminés
- ✅ Contrôle du chronomètre
- ✅ Visualisation des statistiques
- ✅ Persistance des données

### **Fonctionnalités de Test**
- **Chronomètre** : Pause/Reprise/Reset
- **Progression** : Navigation et completion
- **Statistiques** : Affichage en temps réel
- **Persistance** : Sauvegarde automatique

## 📊 Métriques Disponibles

### **Pour l'Étudiant**
- Temps total passé sur le cours
- Progression en pourcentage
- Chapitres terminés
- Statut actuel (Actif/En pause)

### **Pour l'Admin**
- Nombre d'étudiants actifs
- Temps moyen de formation
- Progression moyenne
- Détails par étudiant et par cours
- Export des données

## 🔄 Gestion des États

### **États du Chronomètre**
- **Actif** : Le temps s'incrémente
- **En pause** : Le temps est figé
- **Inactif** : L'étudiant a quitté la page

### **États de Progression**
- **Chapitre actuel** : En cours de lecture
- **Chapitre terminé** : Marqué comme complété
- **Chapitre à venir** : Pas encore atteint

## 🎨 Personnalisation

### **Couleurs et Styles**
- **Progression** : Bleu par défaut
- **Terminé** : Vert
- **Actuel** : Bleu avec bordure
- **À venir** : Gris

### **Responsive Design**
- **Mobile** : Interface adaptée
- **Desktop** : Affichage complet
- **Tablet** : Mise en page optimisée

## 🔧 Maintenance

### **Nettoyage des Données**
```typescript
// Nettoyer le tracking d'un cours
courseTrackingService.cleanup()

// Nettoyer toutes les données
localStorage.removeItem('course_tracking')
```

### **Migration vers Base de Données**
Le système est conçu pour être facilement migré vers une vraie base de données en remplaçant les appels localStorage par des appels API.

## 🚀 Prochaines Étapes

1. **Base de données** : Migration vers PostgreSQL/MySQL
2. **Analytics** : Graphiques de progression
3. **Notifications** : Alertes de progression
4. **Gamification** : Badges et récompenses
5. **Rapports** : Génération de rapports PDF

---

## 📝 Notes

- Le système utilise localStorage pour la persistance
- Compatible avec tous les navigateurs modernes
- Responsive et accessible
- Facilement extensible pour de nouvelles fonctionnalités
