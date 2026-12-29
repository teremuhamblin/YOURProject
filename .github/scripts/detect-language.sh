#!/usr/bin/env bash
# Détecte le langage du projet à partir des marqueurs à la racine.
# Sortie : NODE | PYTHON | JAVA | GO | RUST | DOTNET | CPP | UNKNOWN
set -u
if [ -f package.json ]; then echo NODE
elif [ -f requirements.txt ] || [ -f pyproject.toml ]; then echo PYTHON
elif [ -f pom.xml ] || [ -f build.gradle ] || [ -f build.gradle.kts ]; then echo JAVA
elif [ -f go.mod ]; then echo GO
elif [ -f Cargo.toml ]; then echo RUST
elif compgen -G "*.csproj" > /dev/null || compgen -G "*.sln" > /dev/null; then echo DOTNET
elif [ -f CMakeLists.txt ]; then echo CPP
else echo UNKNOWN
fi
