# analisis.R
# Horas de práctica con R y puntaje en estadística (correlación de Pearson)
# Ejecutar con el proyecto abierto en su raíz: source("analisis.R")

# ---- 1. Rutas relativas y carpeta de salida --------------------------------
ruta_datos <- file.path("datos", "practica.csv")
dir_salida <- "resultados"
if (!file.exists(ruta_datos)) {
  stop("No se encuentra ", ruta_datos,
       ". Abra practica-r.Rproj para que el directorio de trabajo sea la raíz.")
}
if (!dir.exists(dir_salida)) dir.create(dir_salida, recursive = TRUE)

# ---- 2. Importación ---------------------------------------------------------
datos <- read.csv(ruta_datos, stringsAsFactors = FALSE, na.strings = c("NA", ""))

# ---- 3. Verificaciones ------------------------------------------------------
columnas_esperadas <- c("id", "horas", "puntaje")
if (!identical(names(datos), columnas_esperadas)) {
  stop("Columnas inesperadas. Se esperaba: ",
       paste(columnas_esperadas, collapse = ", "))
}
if (anyNA(datos$id) || anyDuplicated(datos$id) > 0) {
  stop("El identificador 'id' tiene valores faltantes o duplicados.")
}
if (!is.numeric(datos$horas) || !is.numeric(datos$puntaje)) {
  stop("'horas' y 'puntaje' deben ser numéricas.")
}
if (anyNA(datos$horas) || any(datos$horas < 0)) {
  stop("'horas' debe ser >= 0 y sin faltantes.")
}
if (any(datos$puntaje < 0 | datos$puntaje > 20, na.rm = TRUE)) {
  stop("'puntaje' debe estar entre 0 y 20.")
}

# ---- 4. Casos completos (pares completos) -----------------------------------
completos <- complete.cases(datos$horas, datos$puntaje)
excluidos <- datos$id[!completos]
analisis  <- datos[completos, ]
n_recibidos  <- nrow(datos)
n_analizados <- nrow(analisis)

cat("Registros recibidos: ", n_recibidos, "\n", sep = "")
cat("Registros analizados:", n_analizados, "\n")
cat("Registro(s) excluido(s):", paste(excluidos, collapse = ", "), "\n")

# ---- 5. Descriptivos --------------------------------------------------------
resumen <- data.frame(
  variable = c("horas", "puntaje"),
  n        = n_analizados,
  media    = c(mean(analisis$horas), mean(analisis$puntaje)),
  de       = c(sd(analisis$horas),   sd(analisis$puntaje))
)
write.csv(resumen, file.path(dir_salida, "resumen.csv"), row.names = FALSE)
print(resumen)

# ---- 6. Diagrama de dispersión ---------------------------------------------
png(file.path(dir_salida, "dispersion.png"), width = 1200, height = 900, res = 150)
plot(analisis$horas, analisis$puntaje,
     pch = 19, col = "steelblue",
     xlab = "Horas semanales de práctica con R",
     ylab = "Puntaje en la evaluación (0-20)",
     main = "Horas de práctica y puntaje (n = 10, datos simulados)")
abline(lm(puntaje ~ horas, data = analisis), col = "firebrick", lty = 2)
dev.off()

# ---- 7. Correlación de Pearson bilateral (alfa = 0,05) ----------------------
prueba <- cor.test(analisis$horas, analisis$puntaje,
                   method = "pearson", alternative = "two.sided",
                   conf.level = 0.95)
lineas <- c(
  "Correlación de Pearson (bilateral, alfa = 0,05)",
  sprintf("n = %d", n_analizados),
  sprintf("r = %.3f", unname(prueba$estimate)),
  sprintf("t = %.2f (gl = %d)", unname(prueba$statistic), unname(prueba$parameter)),
  sprintf("p = %.3g", prueba$p.value),
  sprintf("IC 95%% = [%.3f; %.3f]", prueba$conf.int[1], prueba$conf.int[2]),
  sprintf("r^2 = %.3f", unname(prueba$estimate)^2),
  sprintf("Decisión: %s H0 (rho = 0)",
          ifelse(prueba$p.value < 0.05, "se rechaza", "no se rechaza"))
)
writeLines(lineas, file.path(dir_salida, "correlacion.txt"))
cat(lineas, sep = "\n")

# ---- 8. Información de la sesión -------------------------------------------
writeLines(capture.output(sessionInfo()), file.path(dir_salida, "sesion.txt"))

cat("\nListo. Archivos en '", dir_salida, "/'.\n", sep = "")
