# Projet n8n - Règles et Conventions

## Règles de communication

**Ne jamais mentionner l'assistant IA dans le code ou les commentaires.**
- Pas de référence à l'outil utilisé pour générer le code
- Pas de commentaires du type "généré par..." ou "créé avec l'aide de..."
- Le code doit apparaître comme écrit par un développeur humain

## Gestionnaire de paquets

**Utiliser exclusivement pnpm** pour ce projet.

```bash
# Installation de dépendances
pnpm install

# Ajout de dépendance
pnpm add <package>

# Scripts
pnpm run <script>
```

Interdit : `npm`, `yarn`, `bun`

## TypeScript - Règles strictes

### Interdiction du type `any`

- **JAMAIS** utiliser le type `any`
- Utiliser `unknown` si le type est inconnu, puis le valider
- Définir des types/interfaces explicites
- Utiliser des generics si nécessaire

```typescript
// INTERDIT
function process(data: any): any { ... }

// CORRECT
function process<T extends Record<string, unknown>>(data: T): ProcessedResult { ... }
```

### Configuration TypeScript requise

```json
{
  "compilerOptions": {
    "strict": true,
    "noImplicitAny": true,
    "noExplicitAny": true
  }
}
```

## Structure du projet

```
n8n_project/
├── .claude/           # Configuration projet
├── docker/            # Fichiers Docker additionnels
├── scripts/           # Scripts utilitaires (pnpm)
├── custom-nodes/      # Nodes n8n personnalisés
├── data/              # Données persistantes n8n (volume Docker)
├── backups/           # Sauvegardes des workflows
├── docker-compose.yml
├── package.json
└── CLAUDE.md
```

## Bonnes pratiques n8n

### Workflows

1. **Nommage explicite** : Nommer clairement chaque workflow et node
2. **Error Handling** : Toujours ajouter un node "Error Trigger" pour gérer les erreurs
3. **Credentials** : Ne jamais hardcoder les credentials, utiliser les credentials n8n
4. **Modularité** : Découper les workflows complexes avec des sub-workflows
5. **Documentation** : Ajouter des sticky notes pour expliquer la logique

### Nodes personnalisés

1. Suivre la structure officielle n8n pour les custom nodes
2. Typer toutes les entrées/sorties
3. Valider les inputs utilisateur
4. Gérer les erreurs avec des messages explicites

### Sécurité

1. Utiliser des variables d'environnement pour les secrets
2. Ne pas exposer n8n directement sur internet sans authentification
3. Activer l'authentification basique au minimum
4. Sauvegarder régulièrement les workflows

### Docker

1. Utiliser des volumes pour la persistance des données
2. Configurer les limites de ressources
3. Utiliser un réseau Docker dédié
4. Ne pas utiliser `latest`, préférer une version fixe

## Variables d'environnement

Créer un fichier `.env` (non versionné) avec :

```env
N8N_BASIC_AUTH_ACTIVE=true
N8N_BASIC_AUTH_USER=
N8N_BASIC_AUTH_PASSWORD=
N8N_ENCRYPTION_KEY=
N8N_HOST=localhost
N8N_PORT=5678
N8N_PROTOCOL=http
```

## Scripts disponibles

```bash
pnpm run start       # Démarrer n8n (Docker)
pnpm run stop        # Arrêter n8n
pnpm run logs        # Voir les logs
pnpm run backup      # Sauvegarder les workflows
pnpm run shell       # Accéder au conteneur n8n
```
