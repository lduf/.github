# Préversions : essayer une PR en ligne

Le label `preview` sur la PR d'une app la met en ligne sur `https://<app>-pr-<N>.preview.ldev.xyz`, pour l'essayer
avant de la fusionner. Workflow : [`preview.yml`](../.github/workflows/preview.yml). Raisons :
[ADR 0011](adr/0011-preversions-par-label.md).

## Utiliser

| Je veux… | Faire |
|---|---|
| voir la PR en ligne, même en brouillon | label `preview` |
| l'ouvrir à quelqu'un sans compte | label `preview-public` en plus |
| la mettre à jour | pousser un commit |
| la retirer | enlever le label `preview`, ou fermer la PR |
| essayer une branche sans PR | *Actions* → `preview` → *Run workflow* : `<app>-next.preview.ldev.xyz` |

Un commentaire dans la PR donne l'adresse, ou la raison d'un refus. Sans `preview-public`, il faut se connecter avec un
compte du groupe `Adminstration`.

Limites, réglées dans Oikos : 3 préversions à la fois, retirées 3 jours après leur dernier commit (14 pour `next`). Pas
de base de données, pas de secret, pas d'accès à Internet pour le serveur de l'app, aucune donnée gardée.

Coût : une construction d'image par commit tant que le label est là. Sans label, rien ne tourne.

## Brancher une app

1. Dans `lduf/oikos` : `stacks/<app>/preview.yml`, sur le modèle de celui de paidia. Sans ce fichier, Oikos refuse.
2. Dans l'app : `.github/workflows/preview.yml`, sur le modèle de
   [celui de paidia](https://github.com/lduf/paidia/blob/main/.github/workflows/preview.yml).

Les labels sont créés par `setup-repo`, et chaque lundi par `gouvernance`.

Une app qui a besoin d'une base, d'un secret ou d'Internet ne peut pas avoir de préversion pour l'instant.
