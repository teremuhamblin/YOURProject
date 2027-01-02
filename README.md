<div align="center">

# YOURProject ⚡

**Template GitHub minimaliste, universel et compatible avec tous les langages.**

**Version stable : `v2.1.0` — Quantum-Era Edition**

---

[![Universal Pipeline](https://github.com/teremuhamblin/YOURProject/actions/workflows/pipeline.yml/badge.svg)](https://github.com/teremuhamblin/YOURProject/actions/workflows/pipeline.yml)
[![Universal CI](https://github.com/teremuhamblin/YOURProject/actions/workflows/ci.yml/badge.svg)](https://github.com/teremuhamblin/YOURProject/actions/workflows/ci.yml)

---

[![Licence BSD-2-Clause](https://img.shields.io/badge/licence-BSD--2--Clause-blue.svg)](./LICENSE)
[![Ubuntu](https://img.shields.io/badge/CI-Ubuntu-E95420.svg)](.github/workflows/ci.yml)
[![Langages](https://img.shields.io/badge/langages-Node%20·%20Python%20·%20Java%20·%20Go%20·%20Rust%20·%20.NET%20·%20C%2FC%2B%2B-7c3aed.svg)](#-langages-pris-en-charge)
[![Dernier commit](https://img.shields.io/github/last-commit/teremuhamblin/YOURProject?color=brightgreen)](https://github.com/teremuhamblin/YOURProject/commits/main)

---

[📚 Documentation](docs/overview.adoc) · [🐞 Signaler un bug](https://github.com/teremuhamblin/YOURProject/issues) · [💡 Proposer une amélioration](https://github.com/teremuhamblin/YOURProject/issues) · [🛡️ Sécurité](.github/SECURITY.md)

</div>

---

## 📖 Sommaire

- [Présentation](#-présentation)
- [Fonctionnalités](#-fonctionnalités)
- [Version](#-version)
- [Démarrage rapide](#-démarrage-rapide)
- [Structure du dépôt](#-structure-du-dépôt)
- [Fonctionnement des workflows](#️-fonctionnement-des-workflows)
- [Langages pris en charge](#-langages-pris-en-charge)
- [Contribuer](#-contribuer)
- [Licence](#-licence)

## 🎯 Présentation

YOURProject fournit une base propre, légère et immédiatement fonctionnelle pour démarrer un projet dans **n'importe quel langage**. Les workflows GitHub Actions détectent automatiquement les principaux environnements depuis la racine du dépôt et exécutent les commandes adaptées. Les workflows se déclenchent lors d'un push ou d'une pull request.

## ✨ Fonctionnalités

- **Universel** : aucun langage imposé.
- **Détection automatique** : reconnaissance de Node.js, Python, Java, Go, Rust et .NET.
- **CI dédiée** : la workflow `ci.yml` exécute les étapes de build et de test.
- **Pipeline complet** : `pipeline.yml` sépare les étapes de détection, build, test et déploiement.
- **Tolérant** : langage inconnu ou tests absents, les étapes incomplètes sont signalées sans bloquer inutilement le pipeline.
- **Rapide** : Ubuntu uniquement, aucun runner macOS.
- **Documenté** : architecture, modules, CI/CD et Zero-Trust en AsciiDoc.

## 📦 Version

| Élément | Valeur |
|---------|--------|
| Release stable | `v2.1.0` |
| Édition | Quantum-Era Edition |
| Schéma | [Semantic Versioning 2.0.0](https://semver.org/spec/v2.1.0.html) |
| Détails | [VERSION.adoc](./VERSION.adoc) |
| Historique | [CHANGELOG.adoc](./CHANGELOG.adoc) |

Les releases utilisent le format `MAJOR.MINOR.PATCH` : les changements incompatibles augmentent `MAJOR`, les fonctionnalités rétrocompatibles augmentent `MINOR` et les corrections augmentent `PATCH`. Les préversions sont identifiées avec `-alpha`, `-beta` ou `-rc`.

## 🚀 Démarrage rapide

1. Cliquez sur **Use this template** (ou clonez le dépôt) :
   ```bash
   git clone https://github.com/teremuhamblin/YOURProject.git
   cd YOURProject
   ```
2. Placez les fichiers de votre projet à la racine du dépôt.
3. Ajoutez le fichier de dépendances de votre langage (`package.json`, `requirements.txt`, `pom.xml`, `build.gradle`, `go.mod`, `Cargo.toml` ou `*.csproj`).
4. Poussez vos modifications : les workflows se lancent automatiquement.
5. Vérifiez le résultat dans l'onglet **Actions** du dépôt.

> **Prérequis** : GitHub Actions doit être activé (Settings → Actions).

## 📁 Structure du dépôt

```text
YOURProject/
├── .github/
│   ├── scripts/
│   │   └── detect-language.sh   # Détection partagée du langage
│   ├── workflows/
│   │   ├── ci.yml               # Détection, build et tests
│   │   └── pipeline.yml         # Détection, build, tests, déploiement
│   ├── ISSUE_TEMPLATE/          # Modèles d'issues
│   ├── SECURITY.md              # Politique de sécurité
│   └── dependabot.yml           # Mises à jour des actions
├── docs/                        # Documentation AsciiDoc
├── src/                         # Votre code source
├── ARCHITECTURE.adoc · MODULES.adoc · GOVERNANCE.adoc
├── SECURITY.adoc · VERSION.adoc · CHANGELOG.adoc
├── LICENSE                      # BSD-2-Clause
└── README.md
```

```mermaid
flowchart LR
    A[📦 Votre code à la racine] --> B[🔎 detect-language.sh]
    B --> C[⚙️ Environnement officiel du langage]
    C --> D[🏗️ Build]
    D --> E[🧪 Tests]
    E --> F[🚀 Déploiement sur main]
```

> Adaptez cette structure à votre projet réel.

## ⚙️ Fonctionnement des workflows

Les deux workflows utilisent Ubuntu et se déclenchent sur `push` ainsi que sur `pull_request`.

| Workflow | Étape | Description |
|----------|-------|-------------|
| `ci.yml` | Détection | Recherche les fichiers de langage à la racine du dépôt |
| `ci.yml` | Build et tests | Exécute la commande associée au langage détecté |
| `pipeline.yml` | Détection | Recherche les mêmes environnements pris en charge |
| `pipeline.yml` | Build | Installe les dépendances ou construit le projet |
| `pipeline.yml` | Test | Exécute les tests disponibles |
| `pipeline.yml` | Déploiement | Affiche uniquement une étape universelle sur `main` ; à remplacer par la commande de déploiement réelle |

Si aucun langage reconnu n'est détecté, la commande connue comme fallback affiche un message et poursuit l'exécution.

## 🧩 Langages pris en charge

| Langage | Fichier détecté (exemple) | Build ou test |
|---------|---------------------------|---------------|
| Node.js | `package.json` | `npm install`, `npm test` |
| Python | `requirements.txt` | `pip install -r requirements.txt`, `pytest` |
| Java | `pom.xml` ou Gradle | `mvn verify` / `gradle build` |
| Go | `go.mod` | `go build ./...`, `go test ./...` |
| Rust | `Cargo.toml` | `cargo build`, `cargo test` |
| .NET | `*.csproj` / `*.sln` | `dotnet build`, `dotnet test` |
| C/C++ | `CMakeLists.txt` | CMake + CTest |

> D'autres langages peuvent être ajoutés dans les blocs `case` des workflows.

## 🤝 Contribuer

Les contributions sont les bienvenues :

1. Forkez le dépôt.
2. Créez une branche : `git checkout -b feature/ma-fonctionnalite`.
3. Commitez : `git commit -m "feat: ma fonctionnalité"`.
4. Poussez : `git push origin feature/ma-fonctionnalite`.
5. Ouvrez une Pull Request.

## 📜 Licence

Ce projet est distribué sous licence [BSD-2-Clause](./LICENSE).

## ✅ Checklist d'adoption du template

- [ ] Remplacer toutes les occurrences du nom du template (badges, liens d'issues, workflows) par le nom du nouveau projet.
- [ ] Supprimer les workflows des langages non utilisés plutôt que de les laisser échouer en CI.
- [ ] Adapter `CODEOWNERS`, la politique de sécurité et les modèles d'issues aux mainteneurs réels.
- [ ] Activer la protection de `main` : checks requis verts et historique linéaire, avant le premier merge.
- [ ] Vérifier qu'aucun badge ne pointe encore vers le dépôt du template.
