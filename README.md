# TP2 — EDO — S4 — Groupe [23]
 
## Groupe et contributions
 
| Membre | Identifiant GitHub | Contributions concrètes |
|---|---|---|
| DICKO Abdoulaye Salahadine | `@dickoabdoulayesalahadine-commits` | Implémentation de Heun (`TP_02_Outils_EDO.sci`), contrôles Q1-Q2, erreur nodale `TODO A`, rédaction de `README.md` et synthèse finale. |
| MARIKO Abdoul Gafour | `@abdoulgafourmariko-ux` | Implémentation de RK4 (`TP_02_Outils_EDO.sci`), étude de convergence Q3-Q4, comparaison à coût égal Q5 (`TODO B`) et figure log-log (`TODO C`). |
| THIOMBIANO Jessica | `@thiombianojessica` | Analyse de stabilité Q6-Q7, simulation thermique Q8-Q9 (`TODO D`), sensibilité à H Q10 (`TODO E`), export des fichiers CSV et PNG. |
 
## Objectif
 
Comparer les schémas numériques explicites d'Euler (ordre 1), de Heun (ordre 2) et de Runge–Kutta classique à quatre étapes RK4 (ordre 4) en termes de précision, d'ordre observé, de stabilité linéaire et de coût d'évaluation (`nfev`), afin de sélectionner une méthode et un pas de temps adaptés à la simulation thermique d'un équipement.
 
## Dépôt
 
- **Lien du dépôt :** [https://github.com/dickoabdoulayesalahadine-commits/TP2_EDO_S4](https://github.com/dickoabdoulayesalahadine-commits/TP2_EDO_S4)
- **Accès :** Dépôt privé partagé entre les trois membres du groupe et l'enseignant.
- **Remise :** Le rapport PDF déposé sur Moodle indique l'URL exacte du commit final correspondant à l'archive ZIP soumise.
## Environnement et relance
 
- **Version Scilab utilisée :** Scilab 2025.1.0
- **Procédure de relance :**
  1. Placer les fichiers `TP_02_Outils_EDO.sci` et `TP_02_Application_Etudiant.sce` à la racine d'un même dossier.
  2. Ouvrir ce dossier dans Scilab, puis exécuter dans la console :
```scilab
exec("TP_02_Application_Etudiant.sce", -1);
```
 
- **Sorties produites automatiquement à la racine :**
  - `TP2_methodes.csv` : table de correspondance des identifiants (`1=euler`, `2=heun`, `3=rk4`).
  - `TP2_convergence.csv` : erreurs maximales `Emax`, coûts `nfev`, ordres observés `p` et diagnostics de stabilité/interprétabilité sur `y' = -15y`.
  - `TP2_thermique.csv` : erreurs maximales en degrés Celsius (°C) et coûts pour `N = 100, 10, 4` sur le modèle thermique.
  - `fig1_convergence.png` : courbe de convergence `log(E_N)` en fonction de `log(h)`.
  - `fig2_stabilite.png` : comparaison des trajectoires pour `h = 0,2` (`z = -3`) illustrant l'instabilité des trois méthodes (Euler, Heun et RK4).
  - `fig3_thermique.png` : évolution thermique `theta(t)` pour `h = 250 s` (`N = 4`, `z = -2,5`).
  - `fig4_sensibilite_H.png` : courbes de référence pour `H = 8, 10, 12 W/K`.
## Vérifications effectuées
 
- **Contrôles Q1 et Q2 :**
  - Pour `y' = -2y`, `y(0) = 1`, `h = 0,1` (`y_ref(0,1) = exp(-0,2) = 0,818730753078`) : Euler donne `0,8` (1 éval.), Heun donne `0,82` (2 éval.) et RK4 donne `0,818733333333` (4 éval.).
  - Pour `y' = 1`, `y(0) = 2` sur `[0, 1]` (`N = 10`) : les trois schémas retrouvent `2 + t` avec une erreur inférieure à `1e-12` et des coûts exacts de 10, 20 et 40 évaluations.
  - **Test dépendant du temps (`y' = t`, `y(0) = 0`, `h = 0,2`) :** Euler donne `0` tandis que Heun et RK4 retrouvent la solution exacte `0,02`, validant les temps intermédiaires `t_n + h/2` et `t_n + h`.
- **Valeurs `NaN` légitimes et diagnostics de stabilité :**
  - La dernière ligne de chaque bloc de méthode (`N = 160`) affiche `p_vers_ligne_suivante = NaN`, car aucun maillage plus fin n'est calculé après `N = 160`.
  - Sur `y' = -15y`, pour `h = 0,2` (`z = -3`), `|R_E(-3)| = 2 > 1` et `|R_H(-3)| = 2,5 > 1` : les calculs Euler et Heun sont **instables** (`E_5 = 32` pour Euler, `E_5 = 97,65625` pour Heun) et leurs ordres calculés sont marqués `non` interprétables. RK4 est également instable (`|R_RK4(-3)| = 1,375 > 1`), mais avec une amplification plus faible (`E_5 = 4,91`).
## Fichiers et résultats
 
- `TP_02_Outils_EDO.sci` : fonction `integrer_edo` (schémas d'Euler, Heun et RK4) et fonction `ordre_edo`.
- `TP_02_Application_Etudiant.sce` : script principal exécutant les contrôles Q1-Q2, l'étude de convergence et de coût égal Q3-Q5, l'analyse de stabilité Q6-Q7 et la simulation thermique Q8-Q10.
- `TP2_methodes.csv`, `TP2_convergence.csv`, `TP2_thermique.csv` : données numériques complètes issues des simulations.
- `fig1_convergence.png`, `fig2_stabilite.png`, `fig3_thermique.png`, `fig4_sensibilite_H.png` : figures explicatives avec unités.
## Synthèse et limites
 
- **Comparaison et choix thermique :** À budget égal (400 évaluations de `f` sur `y' = -15y`), RK4 (`N = 100`, `Emax = 1,756903e-06`) est environ 208 fois plus précis que Heun (`N = 200`, `Emax = 3,649281e-04`) et 3 988 fois plus précis qu'Euler (`N = 400`, `Emax = 7,007033e-03`). Pour le modèle thermique (`Cth = 1000 J/K`, `H = 10 W/K`, `P = 100 W`, `theta_inf = 30 °C`, `tau = 100 s`), la paire **RK4 avec `N = 10` (`h = 100 s`, `z = -1`, `Emax = 0,0712 °C ≤ 0,1 °C` pour 40 évaluations)** atteint la précision demandée au moindre coût, alors qu'Euler à `h = 250 s` (`N = 4`, `z = -2,5`) est instable (`Emax = 50,62 °C`).
- **Limites du modèle :** Une variation de `±2 W/K` sur le coefficient d'échange `H` entraîne un écart physique maximal de `2,4963 °C` (pour `H = 8 W/K`) et `1,6663 °C` (pour `H = 12 W/K`) sur les temps `0, 100, 500, 1000 s`, bien supérieur à l'erreur numérique (`0,0712 °C`). Réduire le pas `h` ne corrige pas une incertitude sur les paramètres physiques (`H`, `P`, `theta_a` supposés constants) ni l'hypothèse de température uniforme dans l'équipement.
- Voir le **rapport PDF (3 pages maximum)** déposé sur Moodle pour l'analyse complète et les tableaux détaillés.
## Sources et aides
 
- Sujet et squelettes de code fournis par Dr Babacar LEYE (Institut 2iE, Méthodes numériques 2 — S4, 2026–2027).
- Documentation officielle Scilab : https://scilab.org
- Aide d'un assistant IA utilisée pour la structuration du dépôt GitHub, la vérification de la syntaxe Scilab (export CSV/PNG) et la relecture du README, après validation des formules mathématiques et des tests numériques par les membres du groupe.
