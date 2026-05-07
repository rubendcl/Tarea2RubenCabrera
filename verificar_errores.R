# Script para verificar e instalar paquetes necesarios
paquetes_necesarios <- c("rmarkdown", "knitr", "dplyr", "car", "ggplot2")

# Verificar qué paquetes faltan
paquetes_faltantes <- paquetes_necesarios[!paquetes_necesarios %in% installed.packages()[, "Package"]]

if (length(paquetes_faltantes) > 0) {
  cat("Los siguientes paquetes no están instalados:\n")
  print(paquetes_faltantes)
  cat("\nInstalando paquetes faltantes...\n")
  install.packages(paquetes_faltantes, dependencies = TRUE)
} else {
  cat("Todos los paquetes necesarios están instalados.\n")
}

# Intentar renderizar el documento
cat("\nIntentando renderizar el documento Rmd...\n")
tryCatch({
  rmarkdown::render("analisis_varianza_iris.Rmd", output_format = "html_document")
  cat("\n¡Documento generado exitosamente!\n")
}, error = function(e) {
  cat("\nERROR al renderizar:\n")
  print(e)
  cat("\nPor favor, comparte este mensaje de error para recibir ayuda.\n")
})