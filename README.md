<div align="center">

# YOURProject ⚡

**Template GitHub minimaliste, universel et compatible avec tous les langages.**

**Version stable : `v2.0.0` — Quantum-Era Edition**

---

[![Universal Pipeline](https://github.com/teremuhamblin/YOURProject/actions/workflows/pipeline.yml/badge.svg)](https://github.com/teremuhamblin/YOURProject/actions/workflows/pipeline.yml)
[![Universal CI](https://github.com/teremuhamblin/YOURProject/actions/workflows/ci.yml/badge.svg)](https://github.com/teremuhamblin/YOURProject/actions/workflows/ci.yml)

---

[![Licence](https://img.shields.io/github/license/teremuhamblin/YOURProject)](./LICENSE)
[![Site](https://img.shields.io/badge/docs-GitHub%20Pages-green)](https://teremuhamblin.github.io/YOURProject/)

---

[Documentation](https://teremuhamblin.github.io/YOURProject/) · [Signaler un bug](https://github.com/teremuhamblin/YOURProject/issues) · [Proposer une amélioration](https://github.com/teremuhamblin/YOURProject/issues)

</div>

---

## 📖 Sommaire

- [Présentation](#-présentation)
- [Fonctionnalités](#-fonctionnalités)
- [Version](#-version)
- [Démarrage rapide](#-démarrage-rapide)
- [Structure du dépôt](#-structure-du-dépôt)
- [Fonctionnement de la CI](#️-fonctionnement-de-la-ci)
- [Langages pris en charge](#-langages-pris-en-charge)
- [Contribuer](#-contribuer)
- [Licence](#-licence)

## 🎯 Présentation

YOURProject fournit une base propre, légère et immédiatement fonctionnelle pour démarrer un projet dans **n'importe quel langage**. Le workflow CI détecte automatiquement le type de projet et exécute les commandes de build et de test adaptées, sans configuration préalable.

## ✨ Fonctionnalités

- **Universel** : aucun langage imposé.
- **Zéro configuration** : détection automatique du langage dans `src/`.
- **Tolérant** : si le langage n'est pas reconnu, le workflow se termine sans erreur.
- **Léger** : uniquement GitHub Actions, sans dépendance externe.
- **Documenté** : site publié sur GitHub Pages.

## 📦 Version

| Élément | Valeur |
|---------|--------|
| Release stable | `v2.0.0` |
| Édition | Quantum-Era Edition |
| Schéma | [Semantic Versioning 2.0.0](https://semver.org/spec/v2.0.0.html) |
| Détails | [VERSION.adoc](./VERSION.adoc) |
| Historique | [CHANGELOG.adoc](./CHANGELOG.adoc) |

Les releases utilisent le format `MAJOR.MINOR.PATCH` : les changements incompatibles augmentent `MAJOR`, les fonctionnalités rétrocompatibles augmentent `MINOR` et les corrections augmentent `PATCH`. Les préversions sont identifiées avec `-alpha`, `-beta` ou `-rc`.

## 🚀 Démarrage rapide

1. Cliquez sur **Use this template** (ou clonez le dépôt) :
   ```bash
   git clone https://github.com/teremuhamblin/YOURProject.git
   cd YOURProject
   ```
2. Placez votre code source dans `src/`.
3. Ajoutez le fichier de dépendances de votre langage (`package.json`, `requirements.txt`, `pom.xml`, `go.mod`, etc.).
4. Poussez vos modifications : la CI se lance automatiquement.
5. Vérifiez le résultat dans l'onglet **Actions** du dépôt.

> **Prérequis** : GitHub Actions doit être activé (Settings → Actions).

## 📁 Structure du dépôt

```text
YOURProject/
├── .github/
│   └── workflows/
│       ├── ci.yml          # Détection du langage, build et tests
│       └── pipeline.yml    # Pipeline global
├── src/                    # Votre code source
├── LICENSE
└── README.md
```

> Adaptez cet arbre à la structure réelle du dépôt.

## ⚙️ Fonctionnement de la CI

| Étape | Description |
|-------|-------------|
| 1. Détection | Analyse de `src/` pour identifier le langage |
| 2. Build | Exécution de la commande de build correspondante |
| 3. Test | Exécution des tests, si disponibles |
| 4. Fallback | Langage inconnu : le workflow réussit sans rien exécuter |

## 🧩 Langages pris en charge

| Langage | Fichier détecté (exemple) |
|---------|---------------------------|
| Node.js | `package.json` |
| Python | `requirements.txt`, `pyproject.toml` |
| Java | `pom.xml`, `build.gradle` |
| Go | `go.mod` |
| Rust | `Cargo.toml` |
| Ruby | `Gemfile` |
| PHP | `composer.json` |
| .NET | `*.csproj`, `*.sln` |

> Adaptez ce tableau aux fichiers réellement détectés par votre `ci.yml`.

## 🤝 Contribuer

Les contributions sont les bienvenues :

1. Forkez le dépôt.
2. Créez une branche : `git checkout -b feature/ma-fonctionnalite`.
3. Commitez : `git commit -m "feat: ma fonctionnalité"`.
4. Poussez : `git push origin feature/ma-fonctionnalite`.
5. Ouvrez une Pull Request.

## 📜 Licence

Ce projet est libre d'utilisation et de modification, selon les termes du fichier [LICENSE](./LICENSE).
