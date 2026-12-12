# Impact de la contribution éducative parentale sur les trajectoires scolaires des enfants

---

## Contexte de l'étude

Les parents, premiers acteurs de la construction de l’individu, jouent un rôle central dans la transmission d’un capital éducatif inégale qui façonne les chances de réussite de leurs enfants. Les trajectoires des élèves relèvent d'un produit entre des caractéristiques individuelles et un bagage éducatif inégal qui remet en cause une réussite imputable à la simple notion de "talent". 


Cette étude vise à :

* apprécier les effets directs et indirects du rôle des parents sur les performances scolaires
* quantifier l’influence plurielle de la contribution parentale
* identifier les mécanismes de transfert entre inégalités sociales et scolaires.
  
---
## Périmètre de l'analyse 

### Source de données et échantillon
*	**Source** : Enquête Éducation et Famille (INSEE, 2003) – EPCV 
*	**Échantillon initial** : 4 114 ménages 
*	**Échantillon final** : 2 650 ménages (après exclusion des enfants en maternelle et des étudiants de l’enseignement supérieur).


**Sous-groupes (périodes de forte influence éducative parentale)**:
*	954 élèves en primaire 
*	1 696 collégiens / lycéens
  
 
### Préparation des données 

*  Fusion des fichiers ménage et enfant (jointure 1:1) 
*  Nettoyage et restructuration des données individuelles 
*  Exclusion des élèves en maternelle et de l'enseignement supérieur 

## Modélisation économétrique 

* **Modèle** : Modèle linéaire (OLS)

  
Deux spécifications

*	**Modèle 1 - famille nucléaire (1 852 ménages)** : comparaison des contributions éducatives (père et mère).
*	**Modèle 2 - Échantillon complet (2650 ménages)** : tout type de structures familiales

**Variable dépendante** 

*	Nombre de redoublements (proxy de la performance scolaire)


**Variables explicatives** 

* Caractéristiques individuelles de l'enfant
* Milieu socio-économique
* structure familiale
*	Indicateurs d'investissement éducatif parental

##  Principaux résultats

<details>
<summary>Inégalités sociales fortes : la réussite scolaire reste fortement corrélée au milieu social (inégalité des chances)</summary>

![graph](images/redoublement_csp.png)

  * Concentration de la réussite dans les milieux favorisés.
  * Système scolaire tend à reproduire les inégalités sociales en valorisant l’héritage culturel des catégories sociales favorisées


</details>

<details>
<summary>Structure familiale : plus de redoublements dans les familles monoparentales </summary>

![graph](images/redoublement_type_men.png)

</details>

*	Fratrie : augmentation du nombre de redoublement avec le nombre de frères et sœurs.
  
 <details>
   
<summary>Niveau d’exigence genrée: Les filles font l'objet d'ambitions et d'un contrôle parental plus élevés</summary>

![graph](images/ambitions_genre.png)

*	Ce cadre educatif plus exigeant semble protéger les filles du risques de redoublement multiple.
*	Genre : les garçons présentent un risque plus élevé d’échec scolaire.

</details>   
  

### Pouvoir explicatif du modèle

Les régressions présentent un pouvoir explicatif satisfaisant :

*	**Modèle famille nucléaire** : R² ajusté = 0,32 
*	**Modèle complet** : R² ajusté = 0,31 

## Code
[script_contribution_parentale_scolarite.do](./script_contribution_parentale_scolarite.do)

## Rapport écrit 
**[Lire ou télécharger le rapport complet (PDF)](./Rapport_d'analyse__education_parentale_trajectoires_scolaires_N.Mounsi.pdf)**
