- moto, livreur, depot, zone sont independants entre eux
**MOTO** (id_mot, matricule_mot, modele_mot, versement_minimum_mot)
**LIVREUR** (id_liv, nom_liv, prenom_liv, telephone_liv)
**DEPOT** (id_dep, nom_dep, adresse_dep)
**ZONE** (id_zon, nom_zon)

- On connaît à l'avance la distance en km d'une tournée (selon le dépôt de départ et la zone de livraison) => *desservir* relie les zones et les dépots avec le kilometrage (distance entre les 2 endroits).
**DESSERVIR** (#id_dep, #id_zon, distance_km_des) - **PK** (id_dep, id_zon), **FKs** vers *DEPOT* and *ZONE*

- Une tournée correspond à un départ d’un dépôt A vers une zone de livraison B (ex : Analakely, Ivandry), cela correspond à un ALLER, ensuite vient le RETOUR au dépôt. La *tournee* relie moto, livreur, depot, et la zone de livraison.
**TOURNEE** (id_tou, date_debut_tou, date_fin_tou, recette_tou, carburant_tou, #id_moto, #id_liv, #id_dep, #id_zon) - **PK** id_tou, **FKs** to *MOTO*, *LIVREUR*, and *DESSERVIR*(id_dep, id_zon`)

- Un moto ne peu avoir qu'une seule panne à la fois, mais tous les motos peuvent être en panne
**PANNE** (id_pan, date_debut_pan, date_fin_pan, description_pan, #id_moto) - **PK** id_pan, **FK** to *MOTO*

- Le livreur gagne 25 % (taux superieur) du montant du versement si celui-ci est supérieur ou égal au versement minimum, et 8 % (taux inferieur) s’il est inférieur (modifiable et hirtoriable avec les dates)
**REGLE_SALAIRE** (id_reg, date_application_reg, taux_superieur_reg, taux_inferieur_reg) - **PK** id_reg