# 🛡️ Politique de sécurité — YOURProject

## Signaler une vulnérabilité

Merci de **ne pas ouvrir d'issue publique** pour une faille de sécurité. Contactez le mainteneur en privé via son [profil GitHub](https://github.com/teremuhamblin), en décrivant le problème, les étapes de reproduction et l'impact estimé.

## Principes Zero-Trust

- Permissions GitHub Actions minimales (`contents: read`).
- Aucun secret requis par défaut ; les secrets éventuels vivent dans les paramètres du dépôt, jamais dans le code.
- Actions officielles uniquement, mises à jour chaque semaine par Dependabot.
- Runners Ubuntu uniquement.

Voir aussi [SECURITY.adoc](../SECURITY.adoc) et [docs/zero-trust.adoc](../docs/zero-trust.adoc).
