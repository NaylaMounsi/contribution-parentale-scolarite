*~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~
*********************************************************Influence de la contribution éducative parentale sur les trajectoires scolaires des enfants*********************************
*******************************************************************************Analyse descriptive et économétrique****************************************************************** 
*~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*~~*

**Chargement des données**
cd "F:/Projet Data /STATA/parent_scolarite/données"
use efparent, clear
sort ident

***Appariement des données : fichier parent et ménage***
use efparent, clear
 sort ident
 save efparentemp , replace 
 
 use efmena , clear 
 keep ident pcspr8 typmen nbas6 nbpers  expo thea
 sort ident 
 save efmenatemp , replace 
 
use efparentemp, clear
merge 1:1  ident  using efmenatemp
tab _merge
keep if _merge==3
drop _merge
sort ident

***Réstriction du périmètre de l'étude ***

*Le champ d'etude : enfant en primaire, college ou lycée*

*Niveau de scolarisation en 2002-2003*

**élimination des enfants en etude sup et des enfants en maternelle**

tab ns0304a
drop if ns0203a=="4" | ns0203a=="1" | ns0203a=="0"
destring ns0304a , replace 
destring ns0203a , replace 

*Description de l'échantillon*
tab ns0203a

**Préparation des variables ***

*Nombre de redoublement*
replace nbredoub=2 if nbredoub >=2

*Refoublement : Oui=1 | Non=0**
gen redoublement=.
replace redoublement=0 if nbredoub==0
replace redoublement=1 if nbredoub==1 | nbredoub==2 

 *profession de la mére *
 
destring profm , replace 
drop if profm==99  | profm==7 | profm==8

 *proféssion du père*
 destring profp , replace 
 drop if profp==99  | profp==7 | profp==8 | profp==10

 *CSP de reference*
 drop if pcspr8=="8"
 gen csp=.
 replace csp=1 if pcspr8=="1"
 replace csp=2 if pcspr8=="2"
 replace csp=3 if pcspr8=="3"
 replace csp=4 if pcspr8=="4"
 replace csp=5 if pcspr8=="5"
 replace csp=6 if pcspr8=="6"
 replace csp=7 if pcspr8=="7"
 
*prof du père*
replace profp=7 if profp==9 | profp==11

*Culture*
gen  theatre=.
replace theatre=0 if thea=="00"
replace theatre=1 if thea>="01"

gen musee=.
replace musee=0 if expo=="00"
replace musee=1 if expo>="01"


*Specialités au lycée*
gen etudebac=.
replace etudebac=1 if curb2=="001" | curb2=="002" | curb2=="003"
replace etudebac=2 if curb2=="101" | curb2=="102" | curb2=="103" | curb2=="104" | curb2=="105" | curb2=="106" | curb2=="108"
replace etudebac=3 if curb2=="301" | curb2=="302" | curb2=="303"| curb2=="305" | curb2=="306" | /*
*/ curb2=="307" | curb2=="308" | curb2=="311" | curb2=="312" | curb2=="314" | curb2=="316" | curb2=="317" /*
*/ | curb2=="319" | curb2=="324" | curb2=="325" | curb2=="327" | curb2=="328" | curb2=="330" | curb2=="331" | curb2=="332" | curb2=="333" | curb2=="334" | curb2=="335" |curb2=="337"| curb2=="338" | curb2=="339" | curb2=="341" | curb2=="342"


* types de ménage *
*Supression personnes seules,"autre",couple sans enfant*
drop if typmen=="50" | typmen=="11" | typmen=="12" | typmen=="21" | typmen=="22"

*création structures familiales : couple avec 1 enfant; couple avec 2 enfants; couple avec 3 enfants et +; familles monoparentales*
gen typmenage=.
replace typmenage=30 if typmen=="30"
replace typmenage=31 if typmen=="31"
replace typmenage=32 if typmen=="32"
replace typmenage=40 if typmen=="40"


*variable niveau scolaire estimé par les parents (variable ordinale)*

gen niveauestim=.
replace niveauestim=1 if am12=="1"
replace niveauestim=2 if am12=="2"
replace niveauestim=3 if am12=="3"
replace niveauestim=4 if am12=="4"

*nombre d'enfant dans le ménage*
replace nberec=4 if nberec>=4
gen enfunique=.
replace enfunique=1 if nberec==1
replace enfunique= 2 if nberec==2
replace enfunique=3 if nberec >=3

*partage de la chambre de l'élève avec une soeur ou un frère*
destring aid42, replace 
 gen partage=.
 replace partage=1 if aid42==1
 replace partage=0 if aid42==2

*origine : langue maternelle*
destring parlanf , replace 

destring parlanh , replace 

*Langue de la mère*
gen mparlane=.
replace mparlane=0 if parlanf==1
replace mparlane=1 if parlanf==2 | parlanf==3

*Langue du père* 
gen pparlane=.
destring parlanh , replace 
replace pparlane=0 if parlanh==1
replace pparlane=1 if parlanh==2 | parlanh==3

*âge de l'enfant
gen agenf=.
replace agenf=1 if agea>=0 
replace agenf=2 if agea>=5
replace agenf=3 if agea>=10
replace agenf=4 if agea>=15
replace agenf=5 if agea>=20
replace agenf=6 if agea>=25 
tab agenf 

*sexe enfant*
gen sexenf=.
replace sexenf=0 if sexea=="1"
replace sexenf=1 if sexea=="2"
*Filles*

gen sexfille=.
replace sexfille=0 if sexenf==0
replace sexfille=1 if sexenf==1


*garçon*
gen sexgars=.
replace sexgars=0 if sexenf==1
replace sexgars=1 if sexenf==0

*Aide scolaire dispensée par la mère*
destring aid38f , replace
 gen aidmere=.
 replace aidmere=0 if aid38f==1
 replace aidmere=1 if aid38f==2 | aid38f==3 | aid38f==4 
 
 *Aide scolaire dispensée par le père*
 destring aid38h , replace
 gen aidpere=.
 replace aidpere=0 if aid38h==1
 replace aidpere=1 if aid38h==2 | aid38h==3 | aid38h==4
 
 *Nombre de personnes dans le ménage*
 
gen nbmen=.
replace nbmen=2 if nbper=="02"
replace nbmen=3 if nbper=="03"
replace nbmen=4 if nbper=="04"
replace nbmen=5 if nbper=="05"
replace nbmen=6 if nbper>="06"

*Présence d'un handicap chez l'élève*
gen handicapenf=.
replace handicapenf=0 if handicap=="3"
replace handicapenf=1 if handicap=="2" | handicap=="1"

******************************************************************************************************************************************************************************
******************************************************************Analyse descriptive*****************************************************************************************
******************************************************************************************************************************************************************************

*I. participation parentale à la scolarité*****

*1.1 millieu social d'origine et redoublement*

*lien entre milieu et resultat scolaire * 

*Evaluation du niveau scolaire de l'enfant par les parents en 2002-2003 (selon csp)**

*test d'independance de chi2 *
tab csp niveauestim , nofreq cell chi2

*-> la p-value est inferrieure à 0.05 on rejet l'hypothése d'independance (h0) au seil de 5%*

*Etude des redoublements : lien avec le  milieu social plus visible*

* Relation Csp et nb redoublement *
tab csp nbredoub , nofreq row 
pwcorr csp nbredoub  , sig

*nombre de redoublement et prof mére*
tab profm nbredoub , nofreq row

correlate nbredoub profm
pwcorr nbredoub profm ,sig
*->pas significatif (beaucoup de femmes au foyer dans l'echantillon (biais) plus de temps pour l'éducation, le niveau socio-economique de la famille est par consequent porté par le pére**

*Relation avec la prof du pére*
tab profp nbredoub , nofreq row
correlate nbredoub profp
pwcorr nbredoub profp , sig


*graphique : Redoublement selon le milieux social d'appartenance de l'enfant*


graph bar redoublement , over(csp, relabel (1 "Agriculteurs exploitants " 2 " Art, com, chefs d'ent" 3 "cadres" 4 "Professions intermédiaires" 5 "Employés" 6 "Ouvriers" 7 "Sans emplois" ))blabel(bar) title("Taux moyen de redoublement selon le milieu de référence")
gr_edit .scaleaxis.title.text = {}
gr_edit .scaleaxis.title.text.Arrpush Taux moyen de redoublement
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy
gr_edit .title.style.editstyle size(medium) editcopy
gr_edit .scaleaxis.title.style.editstyle size(small) editcopy
gr_edit .scaleaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy


*graphique: nombre de redoublement selon la profession du père* 

graph bar nbredoub , over(profp, relabel (1 "Agriculteurs exploitants " 2 " Art, com, chefs d'ent" 3 "cadres" 4 "Professions intermédiaires" 5 "Employés" 6 "Ouvriers" 7 "Sans emplois" ))blabel(bar) title("Nombre de redoublements selon la profession du pére")
gr_edit .scaleaxis.title.text = {}
gr_edit .scaleaxis.title.text.Arrpush Nombre moyen de redoublements 
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy
gr_edit .title.style.editstyle size(medium) editcopy
gr_edit .scaleaxis.title.style.editstyle size(small) editcopy
gr_edit .scaleaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy


*csp et culture : lien entre le loisir de la personne de réference et le nombre de redoublements de l'enfant *

tab csp musee , nofreq row 
tab csp theatre , nofreq row 

tab nbredoub musee , nofreq cell chi2 


*spécialité au lycée *

*lien avec le pére *
tab profp etudebac , nofreq row 

tab etudebac profp, nofreq cell chi2
*-> Existance d'un lien et rejet de l'hypothèse d'indépendance*

*significativité de la relation*
correlate etudebac  profp
pwcorr etudebac profp , sig


*Type de ménage*

 tab typmen
 tab typmenage
 tab typmenage nbredoub , nofreq row 
 
*Relation entre le type de ménage et le nombre redoublement de l'enfant*

correlate typmenage nbredoub
pwcorr typmenage nbredoub  , sig


*Redoublements et structure familiale*

graph bar (mean) redoub1 , over (typmenage, relabel (1 "Couple avec un enfant" 2 "Couple avec deux enfants" 3 "Couple avec 3 enfants et plus" 4 "Familles monoparentales")) blabel(bar) title("Taux de redoublement moyen pour l'année 2002-2003 selon le ménage ")
gr_edit .scaleaxis.title.text = {}
gr_edit .scaleaxis.title.text.Arrpush Taux de redoublement 
gr_edit .scaleaxis.title.style.editstyle size(small) editcopy
gr_edit .scaleaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .title.DragBy .4008811573841953 5.000508332139735
gr_edit .title.style.editstyle size(medium) editcopy
gr_edit .title.DragBy .1685101679035344 -3.370203358070641
gr_edit .title.DragBy 0 -1.179571175324725
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy
gr_edit .scaleaxis.title.DragBy .67404067161413 -2.022122014842375


*Lien entre le nombre d'enfants et la réussite scolaire *

tab enfunique nbredoub, nofreq cell chi2
pwcorr enfunique nbredoub, sig
*-> relation signicative pour le nombre de redoublement*

*langue des parents et nombre de redoublement de l'enfant*


tab pparlane nbredoub, nofreq cell chi2
tab mparlane nbredoub, nofreq cell chi2

*->relation significative pour la  mére*
*->Relation significative pour le pere*


*1.2 modalités d'influence sur les résultats scolaires : temps "d'aide parentale_" *

* 1.2.1 temps consacré au travail scolaire à domicile de l'enfant en min par mois*

*les deux parents *

destring aid38f , replace
destring aid38h , replace 

gen tpsaidparent = aid39h+aid39f
sum tpsaidparent , detail

 graph bar (mean) tpsaidparent , over (csp, relabel(1 "Agriculteurs exploitants " 2 " Art, com, chefs d'ent" 3 "cadres" 4 "Professions intermédiaires" 5 "Employés" 6 "Ouvriers" 7 "Retraités")) blabel(bar) title("Aide aux devoirs annuelle par les parents selon la CSP")
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy
gr_edit .scaleaxis.title.text = {}
gr_edit .scaleaxis.title.text.Arrpush Temps moyen d'aide aux devoirs en minutes 
gr_edit .scaleaxis.title.style.editstyle size(small) editcopy
gr_edit .scaleaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .title.style.editstyle size(medlarge) editcopy


*Attitude préferable de la mére vis à vis des devoirs*

*au primaire*
destring aid1a , replace 
drop if aid1a==9
tab aid1a 

*collège*
destring aid1b , replace 
tab aid1b 
drop if aid1b==9

*lycee*
destring aid1c , replace 
tab aid1c 
drop if aid1c==9

*graph: lien entre l'âge de l'enfant et le temps consacré au travail scolaire par les parents*

drop if agea >23
 preserve 
collapse (mean)  tpsaidparen, by(agea)
scatter  tpsaidparen agea, connect(line)
gr_edit .xaxis1.title.text = {}
gr_edit .xaxis1.title.text.Arrpush Age de l'enfant 
gr_edit .xaxis1.title.DragBy -1.685101679035312 48.36241818831351
gr_edit .xaxis1.title.style.editstyle size(small) editcopy
gr_edit .yaxis1.title.text = {}
gr_edit .yaxis1.title.text.Arrpush Temps moyen consacré à l'aide aux devoirs 
gr_edit .yaxis1.title.style.editstyle size(small) editcopy
gr_edit .yaxis1.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .xaxis1.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .title.text = {}
gr_edit .title.text.Arrpush Temps moyen mensuelle consacré à l'aide au devoir par les parents selon l'age de l'enfant 
gr_edit .title.style.editstyle size(medium) editcopy
gr_edit .title.style.editstyle size(small) editcopy
gr_edit .title.style.editstyle size(medsmall) editcopy
gr_edit .title.DragBy -.1685101679035344 -4.04424402968477
gr_edit .title.style.editstyle size(small) editcopy
gr_edit .title.style.editstyle size(medsmall) editcopy
gr_edit .title.DragBy 2.35914235064945 .3370203358070688
restore


 *graph:  Aide au devoir parentale selon le genre et la CSP*
 
graph bar aidmere aidpere , over (csp, relabel(1 "Agriculteurs exploitants " 2 " Art, com, chefs d'ent" 3 "cadres" 4 "Professions intermédiaires" 5 "Employés" 6 "Ouvriers" 7 "Retraités")) blabel(bar) title("Aide au devoir parentale selon le genre et la CSP ")
gr_edit .title.style.editstyle size(medium) editcopy
gr_edit .scaleaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .scaleaxis.title.style.editstyle size(small) editcopy
gr_edit .scaleaxis.title.text = {}
gr_edit .scaleaxis.title.text.Arrpush Taux moyen d'aide parentale
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy
gr_edit .legend.plotregion1.label[1].text = {}
gr_edit .legend.plotregion1.label[1].text.Arrpush Aide aux devoirs moyenne mére 
gr_edit .legend.plotregion1.label[2].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[2].text = {}
gr_edit .legend.plotregion1.label[2].text.Arrpush Aide aux devoirs moyenne père
gr_edit .legend.plotregion1.label[1].style.editstyle size(small) editcopy
gr_edit .plotregion1.barlabels[1].text = {}
gr_edit .plotregion1.barlabels[1].text.Arrpush .81
gr_edit .plotregion1.barlabels[2].text = {}
gr_edit .plotregion1.barlabels[2].text.Arrpush .52
gr_edit .plotregion1.barlabels[1].text = {}
gr_edit .plotregion1.barlabels[1].text.Arrpush .815
gr_edit .plotregion1.barlabels[2].text = {}
gr_edit .plotregion1.barlabels[2].text.Arrpush .526
gr_edit .plotregion1.barlabels[3].text = {}
gr_edit .plotregion1.barlabels[3].text.Arrpush .865
gr_edit .plotregion1.barlabels[4].text = {}
gr_edit .plotregion1.barlabels[4].text.Arrpush .558
gr_edit .plotregion1.barlabels[5].text = {}
gr_edit .plotregion1.barlabels[5].text.Arrpush .886
gr_edit .plotregion1.barlabels[6].text = {}
gr_edit .plotregion1.barlabels[6].text.Arrpush .760
gr_edit .plotregion1.barlabels[7].text = {}
gr_edit .plotregion1.barlabels[7].text.Arrpush .875
gr_edit .plotregion1.barlabels[8].text = {}
gr_edit .plotregion1.barlabels[8].text.Arrpush .765
gr_edit .plotregion1.barlabels[9].text = {}
gr_edit .plotregion1.barlabels[9].text.Arrpush .855
gr_edit .plotregion1.barlabels[10].text = {}
gr_edit .plotregion1.barlabels[10].text.Arrpush .694
gr_edit .plotregion1.barlabels[11].text = {}
gr_edit .plotregion1.barlabels[11].text.Arrpush .835
gr_edit .plotregion1.barlabels[12].text = {}
gr_edit .plotregion1.barlabels[12].text.Arrpush .584
gr_edit .plotregion1.barlabels[13].text = {}
gr_edit .plotregion1.barlabels[13].text.Arrpush .594
gr_edit .plotregion1.barlabels[14].text = {}
gr_edit .plotregion1.barlabels[14].text.Arrpush .545

*graphique: modalités d'aide scolaire maternelle *
 
graph pie, over(aidmere) plabel(_all percent)
gr_edit .legend.plotregion1.label[1].text = {}
gr_edit .legend.plotregion1.label[1].text.Arrpush Absence d'aide de la mére
gr_edit .legend.plotregion1.label[2].text = {}
gr_edit .legend.plotregion1.label[2].text.Arrpush Aide sur demande de l'enfant
gr_edit .legend.plotregion1.label[3].text = {}
gr_edit .legend.plotregion1.label[3].text.Arrpush Simple control des devoirs
gr_edit .legend.plotregion1.label[4].text = {}
gr_edit .legend.plotregion1.label[4].text.Arrpush Suivi des devoirs sans demande de l'enfant
gr_edit .legend.plotregion1.label[1].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[2].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[4].DragBy 0 -2.864672854360006
gr_edit .legend.plotregion1.label[4].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[4].DragBy .1685101679035285 2.527652518552985
gr_edit .legend.plotregion1.label[3].style.editstyle size(small) editcopy
gr_edit .title.text = {}
gr_edit .title.text.Arrpush  Modalités de l'aide au devoir de la mère 
gr_edit .title.style.editstyle size(medlarge) editcopy

* Graphique: modalités de l'aide aux devoirs du père*
graph pie, over(aidpere) plabel(_all percent)
gr_edit .legend.plotregion1.label[1].text = {}
gr_edit .legend.plotregion1.label[1].text.Arrpush Absence d'aide du père
gr_edit .legend.plotregion1.label[2].text = {}
gr_edit .legend.plotregion1.label[2].text.Arrpush Aide sur demande de l'enfant
gr_edit .legend.plotregion1.label[3].text = {}
gr_edit .legend.plotregion1.label[3].text.Arrpush Simple control des devoirs
gr_edit .legend.plotregion1.label[4].text = {}
gr_edit .legend.plotregion1.label[4].text.Arrpush Suivi des devoirs sans demande de l'enfant
gr_edit .legend.plotregion1.label[1].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[2].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[4].DragBy 0 -2.864672854360006
gr_edit .legend.plotregion1.label[4].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[4].DragBy .1685101679035285 2.527652518552985
gr_edit .legend.plotregion1.label[3].style.editstyle size(small) editcopy
gr_edit .title.text = {}
gr_edit .title.text.Arrpush  Modalités de l'aide aux devoirs du père
gr_edit .title.style.editstyle size(medlarge) editcopy

**temp d'aide**

*par la mére *
 tab aid39f
 sum aid39f , detail
ci aid39f , level (95)

 *par le pére *
 sum aid39h , detail
 ci aid39h , level (95)
 
 *graphique: Temps moyen accordé à l'aide au devoirs par les parents selon la CSP*
 
graph bar aid39h aid39f , over (csp , relabel(1 "Agriculteurs exploitants " 2 " Art, com, chefs d'ent" 3 "cadres" 4 "Professions intermédiaires" 5 "Employés" 6 "Ouvriers" 7 "Retraités")) blabel(bar) title(" Temps moyen mensuel accordé à l'aide aux devoirs par les parents selon la CSP" )
gr_edit .title.style.editstyle size(medium) editcopy
gr_edit .scaleaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .scaleaxis.title.text = {}
gr_edit .scaleaxis.title.text.Arrpush Taux moyen d'aide aux devoirs en minutes
gr_edit .scaleaxis.title.style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[1].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[1].text = {}
gr_edit .legend.plotregion1.label[1].text.Arrpush Moyenne père
gr_edit .legend.plotregion1.label[2].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[2].text = {}
gr_edit .legend.plotregion1.label[2].text.Arrpush Moyenne mère 
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy
gr_edit .plotregion1.barlabels[1].text = {}
gr_edit .plotregion1.barlabels[1].text.Arrpush 86.09
gr_edit .plotregion1.barlabels[2].text = {}
gr_edit .plotregion1.barlabels[2].text.Arrpush 368.72
gr_edit .plotregion1.barlabels[3].text = {}
gr_edit .plotregion1.barlabels[3].text.Arrpush 161.74
gr_edit .plotregion1.barlabels[4].text = {}
gr_edit .plotregion1.barlabels[4].text.Arrpush 606.69
gr_edit .plotregion1.barlabels[5].text = {}
gr_edit .plotregion1.barlabels[5].text.Arrpush 246.38
gr_edit .plotregion1.barlabels[6].text = {}
gr_edit .plotregion1.barlabels[6].text.Arrpush 539.06
gr_edit .plotregion1.barlabels[7].text = {}
gr_edit .plotregion1.barlabels[7].text.Arrpush 312.24
gr_edit .plotregion1.barlabels[8].text = {}
gr_edit .plotregion1.barlabels[8].text.Arrpush 635.29
gr_edit .plotregion1.barlabels[9].text = {}
gr_edit .plotregion1.barlabels[9].text.Arrpush 304.26
gr_edit .plotregion1.barlabels[10].text = {}
gr_edit .plotregion1.barlabels[10].text.Arrpush 670.52
gr_edit .plotregion1.barlabels[12].text = {}
gr_edit .plotregion1.barlabels[12].text.Arrpush 617.93
gr_edit .plotregion1.barlabels[13].text = {}
gr_edit .plotregion1.barlabels[13].text.Arrpush 203.76
gr_edit .plotregion1.barlabels[14].text = {}
gr_edit .plotregion1.barlabels[14].text.Arrpush 356.62

*Sentiment d'être "dépassé par les devoirs" du parent*

*pour le pére* 
destring aid3h , replace 
tab aid3h

*pour la mére* 
destring aid3f , replace 
tab aid3f 
tab profm aid3f  , nofreq row 
tab profp aid3h  , nofreq row 

*Lien avec le niveau d'étude de l'enfant * 
tab ns0203a aid3f , nofreq row 
tab ns0203a aid3h , nofreq row 

*endroit est effectuer les devoirs et niveau estimé*
destring aid42 , replace 
tab aid42 redoub1, nofreq cell chi2
pwcorr partage redoub1 , sig

*lien avec la csp tres significativement lié au ressources des parents** 
correlate partage csp
pwcorr partage csp, sig

*1.2.3 inégalités intrafamilale contribution parentale et  nombre d'enfant *

*test de moyenne temps devoir mére selon le sexe de l'enfant*

 ttest aid39f , by (sexenf)

*aide au garçon par la mére est plus important que celle dispensée à la fille.
*test d'hypothése significatif : rejet de h0 selon laquelle la diff de moyenne =0*
 

***1.3 communication école-parent***

* college/ lycee*

*utilité d'aller voir un prof au coll ou lycee *
destring ec8 , replace 
tab ec8


*participant à la rencontre (mere ou pere )*
destring ec10 , replace 
drop if ec10==4

*partipation au rencontres parent-prof ou portes ouvertes ec11*
destring ec11 , replace 
tab redoub1 ec11 , nofreq row 

*particiaption à la vie scolaire : mére menbre asso d'eleve : as01f 
destring as01f , replace 

tab  profm as01f, nofreq row

destring part01f , replace 
tab profm part01f

*pères(moins que les méres)*
destring as01h , replace 
tab  profp as01h, nofreq row

****1.4 style éducatif et ambitions scolaires**** 
 
*lecture des revues spé d'education et orientation scolaire (ec4)*
destring ec4 , replace 
tab ec4
replace ec4=0 if ec4==2

tab csp ec4 , nofreq row 

*ambitions parenatales*

*importance pour le parent que l'enfant aille le plus loin possible*

gen etudeleplusloin=.
replace etudeleplusloin=1 if am7=="1" | am2=="1"
replace etudeleplusloin=2 if am7=="2" | am2=="2"

* bac voulu pour les collegien et les parents**
gen bacvoulu=.
 replace bacvoulu=0 if am6=="1"
 replace bacvoulu=1 if am6=="2"
 replace bacvoulu=2 if am6=="3"
 replace bacvoulu=3 if am6=="4"

 gen aucunepref=.
 replace aucunepref=1 if bacvoulu==0
 replace aucunepref=0 if bacvoulu==1 | bacvoulu==2 |bacvoulu==3
 gen bacpro=.
 replace bacpro=1 if bacvoulu==1
 replace bacpro=0 if bacvoulu==0 | bacvoulu==2 |bacvoulu==3
 gen bactech=.
 replace bactech=1 if bacvoulu==2
 replace bactech=0 if bacvoulu==0 | bacvoulu==1 |bacvoulu==3
 gen bacgene=.
 replace bacgene= 1 if bacvoulu==3
 replace bacgene=0 if bacvoulu==0 | bacvoulu==1 |bacvoulu==2
 
graph bar aucunepref bacpro bactech bacgene , over (csp, relabel (1 "Agriculteurs" 2 " Art, com, chefs d'ent" 3 "cadres" 4 "Professions intermédiaires" 5 "Employés" 6 "Ouvriers" 7 "Inactifs" ))stack
 
gr_edit .legend.plotregion1.label[1].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[1].text = {}
gr_edit .legend.plotregion1.label[1].text.Arrpush Aucune préfèrence
gr_edit .legend.plotregion1.label[2].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[2].text = {}
gr_edit .legend.plotregion1.label[2].text.Arrpush Préférence pour un bac professionel
gr_edit .legend.plotregion1.label[3].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[3].text = {}
gr_edit .legend.plotregion1.label[3].text.Arrpush Préférence pour un bac technologique
gr_edit .legend.plotregion1.label[4].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[4].text = {}
gr_edit .legend.plotregion1.label[4].text.Arrpush Préférence pour un bac général
gr_edit .scaleaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy
gr_edit .title.text = {}
gr_edit .title.text.Arrpush Bac de préférence selon la CSP de référence 
gr_edit .title.style.editstyle size(medsmall) editcopy

 *lien stat avec la csp de refereance*
 tab csp bacvoulu , nofreq cell chi2
  tab csp bacvoulu , nofreq row

 *lien stat avec le niveau de l'enfant : plus de redoublement = filliére pro*
 tab nbredoub bacvoulu , nofreq cell chi2
 
*volonté des parents que l'enfant a fasse des études sup au collège ou au lycee*
gen etudesup=.
replace etudesup=1 if am8=="1"
replace etudesup=2 if am8=="2"
tab csp etudesup , nofreq row

*diff entre fille et garçon*
tab sexenf etudesup , nofreq row  
pwcorr csp etudesup , sig 
ttest etudesup, by (sexenf) 

*opinion sur la situation pro future de l'enfant par la mére*
gen opinionm=.
replace opinionm=1 if am14f=="1"
replace opinionm=2 if am14f=="2"
replace opinionm=3 if am14f=="3"
replace opinionm=4 if am14f=="4"

* par le père*

gen opinionp=.
replace opinionp=1 if am14h=="1"
replace opinionp=2 if am14h=="2"
replace opinionp=3 if am14h=="3"
replace opinionp=4 if am14h=="4"
tab csp opinionp , nofreq row 
tab opinionp nbredoub, nofreq row

*les parent veulent majoritairement que les enfants fasse des étude sup quelque soit la classe sociale*

tab opinionp nbredoub, nofreq row

*diff d'ambition selon le sexe de l'enfant*
tab sexenf opinionp , nofreq row 
gen meilleuresituation=.
replace meilleuresituation=0 if opinionp==2 | opinionp==3  | opinionm==2 | opinionm==3 
replace meilleuresituation=1 if opinionp==1 | opinionm==1
* test t : pas significatif*

ttest meilleuresituation, by (sexenf) 

* Ambitions parentales genréees: meilleure diplome que les parents et sexe de l'enfant

* avec le diplome père *
gen opiniondipp=.
replace opiniondipp=1 if am15h=="1"
replace opiniondipp=2 if am15h=="2"
replace opiniondipp=3 if am15h=="3"
replace opiniondipp=4 if am15h=="4"

* avec le diplome père *

gen opiniondipm=.
replace opiniondipm=1 if am15f=="1"
replace opiniondipm=2 if am15f=="2"
replace opiniondipm=3 if am15f=="3"
replace opiniondipm=4 if am15f=="4"

gen meilleurdip=.
replace meilleurdip=1 if opiniondipp==1 | opiniondipm==1
replace meilleurdip=2 if opiniondipp==2 | opiniondipm==2 
replace meilleurdip=3 if opiniondipp==3 | opiniondipm==3
replace meilleurdip=4 if opiniondipp==4 | opiniondipm==4 


graph bar sexfille sexgars , over (meilleurdip, relabel (1 "Meilleur diplôme"  2 "Diplôme équivalent" 3"Moins bon diplôme" 4 "On ne peut pas comparer")) blabel(total) 
gr_edit .scaleaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy
gr_edit .legend.plotregion1.label[1].text = {}
gr_edit .legend.plotregion1.label[1].text.Arrpush Fille 
gr_edit .legend.plotregion1.label[2].text = {}
gr_edit .legend.plotregion1.label[2].text.Arrpush Garçon
gr_edit .legend.plotregion1.label[1].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[2].style.editstyle size(small) editcopy
gr_edit .title.text = {}
gr_edit .title.text.Arrpush Ambition parentale selon le genre de l'enfant
gr_edit .title.style.editstyle size(medium) editcopy


gen meilleur=.
replace meilleur=0 if opiniondipp==2 | opiniondipp==3  | opiniondipm==2 | opiniondipm==3 
replace meilleur=1 if opiniondipp==1 | opiniondipm==1

* test t de moyenne : significatif : ambitions différentes selon le sexe de l'enfant*
ttest meilleur, by (sexenf) 


*tableau : genre et bac souhaité par les parents *
tab sexenf bacvoulu  , nofreq row

*Graphique : 
graph bar sexfille sexgars , over (bacvoulu, relabel (1 "Aucune préférence "  2 "Préférence pour un bac professionel" 3"Préférence pour un bac technologique" 4 "Préférence pour un bac général")) blabel(total)
gr_edit .scaleaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickstyle(textstyle(size(small)))) editcopy
gr_edit .grpaxis.style.editstyle majorstyle(tickangle(forty_five)) editcopy
gr_edit .legend.plotregion1.label[2].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[2].text = {}
gr_edit .legend.plotregion1.label[2].text.Arrpush Garçon
gr_edit .legend.plotregion1.label[1].style.editstyle size(small) editcopy
gr_edit .legend.plotregion1.label[1].text = {}
gr_edit .legend.plotregion1.label[1].text.Arrpush Fille
gr_edit .title.text = {}
gr_edit .title.text.Arrpush Bac de préférence selon le sexe de l'enfant 
gr_edit .title.style.editstyle size(medsmall) editcopy

*sexe enfant et redoublement*
tab sexenf nbredoub , nofreq row 


 *lien statistique entre le bac voulu par les parents et la csp de réfereance*
 tab csp bacvoulu , nofreq cell chi2
 *lien stat avec le niveau de l'enfant : plus de redoublements = filliére pro*
 tab nbredoub bacvoulu , nofreq cell chi2
 
 
*différence entre les filles et garçons*
tab sexenf etudesup , nofreq row  
pwcorr csp etudesup , sig 
tab sexenf etudesup, chi2 row

*condition à laquelle le parent est satisfait des résultats de l'enfant *
gen satisfparent=.
replace satisfparent=1 if am13=="1"
replace satisfparent=2 if am13=="2"
replace satisfparent=3 if am13=="3"
tab csp satisfparent , nofreq row 

tab csp satisfparent , nofreq cell chi2

*-> lien significatif entre la csp et le niveau de satisfaction des parents*

*style educatif : relation éducation et scoalrité*

*respect des règles de la vie quotidienne *

gen regle=.
replace regle=1 if reg12=="1"
replace regle=2 if reg12=="2"
replace regle=3 if reg12=="3"
replace regle=4 if reg12=="4"
replace regle=5 if reg12=="5"
tab nbredoub regle , nofreq row
pwcorr nbredoub regle , sig
tab  regle nbredoub, nofreq row

gen conflietude=.
replace conflietude=0 if conflb1=="2"
replace conflietude=1 if conflb1=="1"
tab conflietude

*1.5 Aides financières et matérielles*

*pratique d'une activité extrascolaire*

gen activex=.
replace activex=0 if loi1=="2"
replace activex=1 if loi1=="1"
tab activex
pwcorr nbredoub activex  , sig
pwcorr nbredoub nbact , sig

*personne à l'origine des activités scolaires *

gen persorigine=.
replace persorigine=1 if loi2c3=="1"
replace persorigine=2 if loi2c3=="2"
replace persorigine=3 if loi2c3=="3"
replace persorigine=4 if loi2c3=="4"
tab persorigine

gen actpersref=.
replace actpersref=0 if nbas6=="00"
replace actpersref=1 if nbas6>="01"
tab actpersref activex , nofreq cell chi2

*occasion pour un des parent de voir un prof l'année derniere *
destring ec9 , replace
destring ec6 , replace

tab ec9
gen rencontre=.
replace rencontre=1 if ec9==1 | ec6==2| ec6==3 | ec6==4
replace rencontre=0 if ec6==1 | ec9==2

*charge financière selon la csp*

gen finsup=.
replace finsup=1 if fin3=="1"
replace finsup=2 if fin3=="2"
replace finsup=3 if fin3=="3"
replace finsup=4 if fin3=="4"
tab csp finsup, nofreq row 


**********************************************************************************************************************************
*******************2. Analyse économetrique de l'influence parentale sur la performance scolaire de l'enfant**********************
**********************************************************************************************************************************
*Construction du modèle*
 reg nbredoub profp ec11 sexenf agea partage i.typmenage aid39f ib(2).as01f ec4 
reg nbredoub agea sexenf handicapenf  ib(3).csp musee theatre i.typmenage partage ib(4).aid38h i.satisfparent regle rencontre ec5gb  activex
