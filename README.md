# Projet « Écran magique » (télécran sur FPGA)

Rim EL IBRAHIMI et Imane AQIRA

Ce dépôt contient le projet écran magique du TP FPGA : deux encodeurs rotatifs déplacent un pixel sur un écran HDMI (720 × 480), la trace est mémorisée dans une RAM, et un bouton efface l'écran. Le compte rendu complet est dans `COMPTE-RENDU-ecran-magique.pdf`.

Le compte rendu du TP1 et les vidéos (LED clignotante, chenillard) sont dans l'autre dépôt, `Rimelib/TP-FPGA`.

## Où trouver quoi

Les étapes ont été faites dans cet ordre.

| Étape | Fichier |
|---|---|
| 1. Encodeur (code, testbench, script ModelSim) | `encoder-AQIRA-ELIBRAHIMI.zip` |
| 1. Encodeur (simulation et schéma RTL) | `simulation_encodeur-AQIRA-ELIBRAHIMI.pdf`, `rtl-AQIRA-ELIBRAHIMI.pdf` |
| 2. Contrôleur HDMI, premier test d'affichage (dégradé) | `hdmi_controler.vhd`, `telecran.vhd` à la racine, `modelsim.png`, `resultat_hdmi.png` |
| 3. Déplacement d'un pixel | `Déplacement-d'un-pixel-AQIRA-ELIBRAHIMI.zip` |
| 4. Mémorisation | `TP_TELECRAN_MEM.zip` |
| 5. Effacement, version finale | `AQIRA-ELIBRAHIMI-version-finale.zip` |
| Schéma de la RAM | `architecture-RAM.jpeg` |

## Version finale

Le projet Quartus final est dans `AQIRA-ELIBRAHIMI-version-finale.zip`. Après décompression, ouvrir `telecran.qpf` dans Quartus. Les fichiers VHDL sont `telecran.vhd` (fichier principal), `encoder.vhd`, `hdmi_controler.vhd` et `dpram.vhd`.

## Essais

- `essais-carte/` : photos des essais sur la carte (VLC avec l'adaptateur HDMI vers USB).
- `simulations/` : testbenchs et résultats de simulation sous ModelSim.
