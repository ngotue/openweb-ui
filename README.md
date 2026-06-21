# Open WebUI avec Docling et Jira MCP

Ce projet déploie une instance d'[Open WebUI](https://github.com/open-webui/open-webui) avec des intégrations pour le traitement de documents (Docling) et l'interaction avec Jira via MCP (Model Context Protocol).

## Architecture

Le système comprend trois services principaux :

| Service | Port | Description |
|---------|------|-------------|
| **open-webui** | 3000 | Interface utilisateur web pour interagir avec les modèles d'IA |
| **docling-serve** | 5001 | Service de traitement et d'analyse de documents |
| **jira-mcp** | 8000 | Serveur MCP pour l'intégration avec Jira/Atlassian |

## Prérequis

- Docker et Docker Compose installés
- Un compte Atlassian/Jira avec les identifiants appropriés

### Installation de Docker

#### macOS

**Méthode 1 : Installation graphique**

1. **Télécharger Docker Desktop** :
   - Rendez-vous sur [docker.com/products/docker-desktop](https://www.docker.com/products/docker-desktop/)
   - Cliquez sur **Download for Mac**
   - Choisissez la version adaptée à votre processeur :
     - **Apple Silicon** (M1, M2, M3, etc.)
     - **Intel** (Mac plus anciens)

2. **Installer Docker Desktop** :
   - Ouvrez le fichier `.dmg` téléchargé
   - Glissez-déposez **Docker** dans le dossier **Applications**
   - Ouvrez **Docker** depuis le dossier Applications
   - Suivez les instructions d'installation (accès administrateur requis)

**Méthode 2 : Installation en ligne de commande (avec Homebrew)**

```bash
# Installer Docker Desktop via Homebrew
brew install --cask docker

# Démarrer Docker Desktop
open -a Docker

# Vérifier l'installation
docker --version
docker compose version
```

> **Note :** Homebrew doit être installé au préalable. Voir [brew.sh](https://brew.sh)

**Vérifier l'installation** :
```bash
docker --version
docker compose version
```

#### Windows

**Méthode 1 : Installation graphique**

1. **Télécharger Docker Desktop** :
   - Rendez-vous sur [docker.com/products/docker-desktop](https://www.docker.com/products/docker-desktop/)
   - Cliquez sur **Download for Windows**

2. **Installer Docker Desktop** :
   - Exécutez le fichier `.exe` téléchargé
   - Suivez l'assistant d'installation
   - Redémarrez votre ordinateur si demandé

**Méthode 2 : Installation en ligne de commande (avec Winget)**

```powershell
# Installer Docker Desktop via Winget (inclus avec Windows 10/11)
winget install Docker.DockerDesktop

# Attendre la fin de l'installation puis redémarrer si nécessaire

# Vérifier l'installation (dans un nouveau terminal)
docker --version
docker compose version
```

> **Note :** Winget est inclus par défaut sur Windows 10/11. Si non disponible, installez-le depuis le [Microsoft Store](https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NNS1)

**Vérifier l'installation** :
```powershell
docker --version
docker compose version
```

#### Linux (Ubuntu/Debian)

**Méthode 1 : Installation en ligne de commande (dépôts officiels)**

1. **Désinstaller les anciennes versions** (si présentes) :
   ```bash
   sudo apt-get remove docker docker-engine docker.io containerd runc
   ```

2. **Installer Docker** :
   ```bash
   # Mettre à jour les paquets
   sudo apt-get update

   # Installer les dépendances
   sudo apt-get install -y ca-certificates curl gnupg lsb-release

   # Ajouter la clé GPG officielle de Docker
   curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg

   # Ajouter le dépôt Docker
   echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

   # Installer Docker Engine et Docker Compose
   sudo apt-get update
   sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin
   ```

**Méthode 2 : Installation rapide avec le script officiel**

```bash
# Script d'installation automatique
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# Nettoyer
rm get-docker.sh
```

**Vérifier l'installation** :
```bash
docker --version
docker compose version
```

**(Optionnel) Ajouter votre utilisateur au groupe docker** (pour éviter d'utiliser `sudo`) :
```bash
sudo usermod -aG docker $USER
newgrp docker
```

> **Note :** Docker Desktop est également disponible pour Linux. Consultez la [documentation officielle](https://docs.docker.com/desktop/install/linux-install/) pour une installation graphique.


## Installation

### 1. Cloner le projet

```bash
cd open-webui
```

### 2. Configurer les variables d'environnement

Copiez le fichier d'exemple et remplissez les valeurs :

```bash
cp .env.example .env
```

Éditez le fichier `.env` avec vos identifiants :

```bash
# Jira Configuration
JIRA_URL=https://your-domain.atlassian.net
JIRA_USERNAME=your-email@example.com
JIRA_PERSONAL_TOKEN=your_jira_api_token_here

# Open WebUI Security
WEBUI_SECRET_KEY=super_secret_random_string_change_me
```

> **Note :** Pour générer une clé secrète aléatoire **(optionnel)**, vous pouvez utiliser :
> ```bash
> openssl rand -hex 32
> ```

### 3. Démarrer les services

```bash
docker compose up -d
```

### 4. Accéder à l'interface

Ouvrez votre navigateur et accédez à :

- **Open WebUI** : http://localhost:3000

## Configuration des modèles (Scaleway)

Pour ajouter des modèles d'IA hébergés sur Scaleway :

1. **Accéder aux paramètres d'administration**
   - Cliquez sur votre **profil** (en haut à droite)
   - Sélectionnez **Panneau d'administration**
   - Allez dans **Réglages** puis **Connexions**

2. **Activer les connexions OpenAI**
   - Activez l'option **API compatibles OpenAI**

3. **Ajouter une connexion Scaleway**
   - Cliquez sur **+ (Ajouter une connexion)**
   - Remplissez les champs suivants :
     - **Nom** : Donnez un nom descriptif (ex: Tableau 2D)
     - **API Base URL** : `https://api.scaleway.ai/v1`
     - **API Key** : Votre clé secrète Scaleway
   - Cliquez sur **Enregistrer**

4. **Sélectionner un modèle**
   - Une fois la connexion ajoutée, les modèles Scaleway (Qwen, etc.) seront disponibles
   - Sélectionnez le modèle souhaité dans la liste déroulante

## Connexion au serveur MCP Jira

Pour connecter Open WebUI au serveur MCP Jira :

1. **Accéder aux paramètres d'intégration**
   - Cliquez sur votre **profil** (en haut à droite)
   - Sélectionnez **Panneau d'administration**
   - Allez dans **Réglages** puis **Intégrations**

2. **Ajouter un serveur d'outils**
   - Cliquez sur **+ (Ajouter une connexion)**

3. **Configurer la connexion**
   - **Nom** : Donnez un nom descriptif (ex: `Jira MCP`)
   - **URL** : `http://jira-mcp:8000`
     > **Important :** Utilisez l'URL interne du conteneur (`jira-mcp`), pas `localhost`

4. **Vérifier la connexion**
   - Cliquez sur le bouton **Vérifier la connexion**
   - Assurez-vous que la connexion est établie avec succès

5. **Enregistrer**
   - Cliquez sur **Enregistrer** pour finaliser la configuration

## Configuration d'un espace RAG

Pour créer un espace de travail RAG (Retrieval-Augmented Generation) :

1. **Accéder à la gestion des espaces**
   - Cliquez sur **Espace de travail** dans la barre latérale

2. **Créer un nouvel espace**
   - Cliquez sur **Nouveau modèle**

3. **Configurer l'espace**
   - **Nom** : Donnez un nom descriptif à votre espace
   - **Description** (optionnel) : Ajoutez une description pour identifier l'usage de cet espace

4. **Sélectionner le modèle**
   - Choisissez un **modèle de base** dans la liste des modèles configurés

5. **Téléverser les documents**
   - Cliquez sur **Téléverser des fichiers**
   - Sélectionnez les documents (PDF, TXT, MD, etc.) à utiliser comme base de connaissances

6. **Configurer les outils et skills** (optionnel)
   - **Outils** : Activez les outils nécessaires (ex: votre MCP configuré)
   - **Skills** : Sélectionnez les compétences pertinentes pour votre cas d'usage

7. **Enregistrer**
   - Cliquez sur **Enregistrer** ou **Créer** pour finaliser la configuration

Votre espace RAG est maintenant prêt à être utilisé. Les documents téléversés seront automatiquement indexés et utilisés pour enrichir les réponses du modèle.

## Configuration

### Open WebUI

- **Port externe** : 3000 (modifiable dans `docker-compose.yaml`)
- **Volume persistant** : `open-webui` (stocke les données utilisateur)
- **Réseau** : `open-webui-net` (réseau bridge isolé)

### Docling-serve

- **Port** : 5001

### Jira MCP

Le serveur MCP permet à Open WebUI d'interagir avec Jira pour :
- Créer et mettre à jour des tickets
- Rechercher des issues
- Gérer les projets Atlassian

#### Obtenir un token Jira

1. Connectez-vous à [Jira](https://gestproj.numerique-interieur.com/secure/ViewProfile.jspa?selectedTab=com.atlassian.pats.pats-plugin:jira-user-personal-access-tokens)
2. Créez un nouveau token API
3. Copiez-le dans votre fichier `.env`

## Commandes utiles

```bash
# Démarrer les services
docker compose up -d

# Arrêter les services
docker compose down

# Voir les logs
docker compose logs -f

# Redémarrer un service spécifique
docker compose restart jira-mcp

# Reconstruire les conteneurs
docker compose up -d --build
```

## Structure des fichiers

```
open-webui/
├── docker-compose.yaml    # Configuration des services Docker
├── Dockerfile             # Dockerfile personnalisé pour le serveur Jira MCP
├── .env.example           # Exemple de configuration
├── .env                   # Configuration locale (non versionnée)
├── .gitignore             # Fichiers à ignorer par Git
└── README.md              # Ce fichier
```

## Dépannage

### Le serveur Jira MCP ne démarre pas

Vérifiez que vos identifiants Jira sont corrects :

```bash
docker compose logs jira-mcp
```

### Les sessions Open WebUI sont réinitialisées

Assurez-vous que `WEBUI_SECRET_KEY` est définie dans votre `.env`.

### Problèmes de réseau

Les services communiquent via le réseau `open-webui-net`. Pour déboguer :

```bash
docker network inspect open-webui_open-webui-net
```

## Sécurité

- ⚠️ **Ne commitez jamais** votre fichier `.env`
- Changez la `WEBUI_SECRET_KEY` par défaut avant tout déploiement
- Utilisez des tokens Jira avec des permissions minimales nécessaires

## Ressources

- [Documentation Open WebUI](https://docs.openwebui.com/)
- [Docling GitHub](https://github.com/DS4SD/docling)
- [MCP Specification](https://modelcontextprotocol.io/)

## Licence

Ce projet utilise des composants sous différentes licences :
- Open WebUI : MIT
- Docling : Apache 2.0
- MCP Atlassian : MIT
