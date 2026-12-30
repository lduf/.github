# 0011 — Préversions par label de PR

- Statut : Proposée
- Date : 2026-12-30

## Contexte

Essayer une app avant de fusionner sa PR demandait de la lancer sur son poste, ou de fusionner et de voir en production.
Les minutes d'Actions sont comptées ([0009](0009-sobriete-ci.md)), et le code d'une PR n'est pas encore relu.

## Décision

- Un label `preview` met la PR en ligne, `preview-public` l'ouvre sans connexion. Rien sans label.
- Le workflow commun `preview.yml` construit l'image (`pr-<N>-<commit>`) et envoie une demande à `lduf/oikos` :
  nom de l'app, PR, commit, digest. Oikos vérifie, déploie et répond dans la PR (ADR 0015 d'Oikos).
- L'app l'appelle depuis un fichier à part : `ci.yml` n'écoute toujours pas les labels.
- Le cache de construction de `main` est lu, jamais écrit.

## Conséquences

- Une préversion coûte une construction d'image par commit, plus une à deux minutes dans Oikos.
- Les images `pr-…` sont supprimées au retrait. Une suppression ratée est signalée, sans faire échouer le retrait.
- Une PR venue d'un fork n'a jamais de préversion.
- Poser un label demande le droit d'écrire dans le repo : c'est la seule autorisation.

## Alternatives écartées

- **Construire à chaque PR** : des minutes dépensées pour des PR que personne n'essaie.
- **Laisser l'app écrire dans Oikos** : son code, non relu, choisirait ce qui tourne sur le serveur.
