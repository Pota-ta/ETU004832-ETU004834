
# REGLES DE GESTION

## Projet

Coopérative de livraison à moto - Antananarivo

## 1. Gestion des motos

- Chaque moto possède un identifiant unique.
- Une moto peut effectuer plusieurs tournées.
- Une moto peut avoir plusieurs périodes de panne.
- Chaque moto possède un montant minimum de versement.

## 2. Gestion des livreurs

- Chaque livreur possède un identifiant unique.
- Un livreur peut effectuer plusieurs tournées.
- Un livreur peut utiliser différentes motos selon les jours.
- Un livreur ne peut jamais changer de moto pendant une tournée.

## 3. Gestion des dépôts

- Chaque dépôt possède un identifiant unique.
- Un dépôt peut desservir plusieurs zones de livraison.

## 4. Gestion des zones

- Chaque zone possède un identifiant unique.
- Une zone peut être desservie depuis plusieurs dépôts.

## 5. Gestion des distances

- La distance est définie par un couple dépôt-zone.
- Chaque couple dépôt-zone possède une distance exprimée en kilomètres.

## 6. Gestion des tournées

- Chaque tournée concerne un seul livreur.
- Chaque tournée utilise une seule moto.
- Chaque tournée possède un dépôt de départ et une zone de livraison.
- Chaque tournée possède une date et une heure de début.
- Chaque tournée possède une date et une heure de fin.
- Chaque tournée enregistre une recette.
- Chaque tournée enregistre le montant du carburant consommé.
- La date de fin doit être postérieure à la date de début.

## 7. Gestion des pannes

- Chaque panne concerne une seule moto.
- Chaque panne possède une date de début.
- Chaque panne possède une date de fin.
- Une moto en panne est indisponible pendant cette période.

## 8. Gestion des salaires

- Chaque moto possède un montant minimum de versement.
- Si le versement atteint ou dépasse le minimum, le livreur reçoit 25 %.
- Si le versement est inférieur au minimum, le livreur reçoit 8 %.
- Les paramètres de salaire doivent être historisés.
- Une modification des pourcentages ne doit pas modifier les anciens calculs de salaire.
