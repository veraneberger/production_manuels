# production_manuels

Production automatisée en PDF des annexes du Manuel des GHM.

## Générer le PDF de l'Annexe 5 (Partie 1)

Depuis R / RStudio / Positron (avec le répertoire de travail placé dans `production_manuels`), soit cliquer sur **Knit** dans `Annexe_5_test.rmd`, soit exécuter :

```r
source("render_annexe5_pdf.R")
```

Ou directement dans la console R en précisant le chemin du fichier `.parquet` :

```r
rmarkdown::render(
  input       = "Annexe_5_test.rmd",
  output_file = "Annexe_5_test.pdf",
  output_dir  = ".",
  params      = list(
    parquet_path = "../source/xclu_dpdas_mco_v2027.parquet"
  ),
  encoding    = "UTF-8"
)
```
