# Script de génération du rendu PDF de l'Annexe 5 (Partie 1)

if (!requireNamespace("rmarkdown", quietly = TRUE)) {
  stop("Le package 'rmarkdown' est requis.")
}

# Installe TinyTeX automatiquement si aucun moteur pdflatex n'est présent sur le poste
if (Sys.which("pdflatex") == "" && (!requireNamespace("tinytex", quietly = TRUE) || !tinytex::is_tinytex())) {
  if (!requireNamespace("tinytex", quietly = TRUE)) {
    install.packages("tinytex")
  }
  tinytex::install_tinytex()
}

rmarkdown::render(
  input       = "Annexe_5_test.rmd",
  output_file = "Annexe_5_test.pdf",
  output_dir  = ".",
  params      = list(
    parquet_path = "../source/xclu_dpdas_mco_v2027.parquet"
  ),
  encoding    = "UTF-8"
)
