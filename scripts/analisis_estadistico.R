# ==============================================================================
# PROYECTO: Estimación de Costos en Software: VBSE vs. Modelos Tradicionales
# SCRIPT: Análisis Estadístico Inferencial (Replication Package)
# AUTOR: Grupo 4 - ESPE
# FECHA: Julio 2026
# DESCRIPCIÓN: Este script carga los datos de 30 sujetos, realiza estadística
#              descriptiva, evalúa la normalidad de las desviaciones financieras 
#              e implementa pruebas de hipótesis de comparación de grupos (t-Student 
#              o Mann-Whitney U) y análisis de correlación con la experiencia.
# ==============================================================================

# 1. Configuración del Entorno y Carga de Datos
cat("\n>>> Cargando datos y configurando entorno...\n")

# Intentar detectar la ruta correcta del archivo
file_path <- "data/raw/datos_simulados_30_sujetos.csv"

if (!file.exists(file_path)) {
  # Si se ejecuta desde la carpeta 'scripts/', retroceder un nivel
  file_path <- "../data/raw/datos_simulados_30_sujetos.csv"
}

if (!file.exists(file_path)) {
  stop("ERROR: No se encontró el archivo 'datos_simulados_30_sujetos.csv'. Asegúrese de ejecutar el script desde la raíz del proyecto.")
}

datos <- read.csv(file_path, header = TRUE, stringsAsFactors = FALSE)
cat("Dataset cargado correctamente. Total registros:", nrow(datos), "\n")

# Calcular Desviación Porcentual
datos$Desviacion_Porcentual <- ((datos$Costo_Real - datos$Costo_Planificado) / datos$Costo_Planificado) * 100

# 2. Estadística Descriptiva
cat("\n==============================================================================\n")
cat("📊 ESTADÍSTICA DESCRIPTIVA GENERAL POR TRATAMIENTO\n")
cat("==============================================================================\n")

library_by_group <- function(df) {
  groups <- unique(df$Tratamiento)
  for (g in groups) {
    sub_df <- subset(df, Tratamiento == g)
    cat("\n--------------------------------------------------\n")
    cat("Tratamiento:", g, ifelse(g == "A", " (Control - Esfuerzo)", " (Experimental - VBSE)"), "\n")
    cat("--------------------------------------------------\n")
    cat(sprintf("Sujetos (n):          %d\n", nrow(sub_df)))
    cat(sprintf("Años Exp. Promedio:   %.2f (SD = %.2f)\n", mean(sub_df$Anios_Experiencia), sd(sub_df$Anios_Experiencia)))
    cat(sprintf("Costo Planificado (Med): $%.2f\n", median(sub_df$Costo_Planificado)))
    cat(sprintf("Costo Real Promedio:     $%.2f\n", mean(sub_df$Costo_Real)))
    cat(sprintf("Desviación Abs. Med:     $%.2f (SD = $%.2f)\n", mean(sub_df$Desviacion_Financiera), sd(sub_df$Desviacion_Financiera)))
    cat(sprintf("Desviación Porc. Med:    %.2f%% (SD = %.2f%%)\n", mean(sub_df$Desviacion_Porcentual), sd(sub_df$Desviacion_Porcentual)))
  }
}

library_by_group(datos)

# 3. Verificación de Supuestos: Prueba de Normalidad (Shapiro-Wilk)
cat("\n==============================================================================\n")
cat("🔬 PRUEBA DE NORMALIDAD (SHAPIRO-WILK)\n")
cat("==============================================================================\n")
cat("H0: Los datos de desviación financiera provienen de una distribución normal.\n")
cat("H1: Los datos no provienen de una distribución normal.\n\n")

grupo_a <- subset(datos, Tratamiento == "A")$Desviacion_Financiera
grupo_b <- subset(datos, Tratamiento == "B")$Desviacion_Financiera

shapiro_a <- shapiro.test(grupo_a)
shapiro_b <- shapiro.test(grupo_b)

cat("Grupo A (Tradicional) - Shapiro-Wilk:\n")
cat("  W =", shapiro_a$statistic, "| p-valor =", shapiro_a$p.value, "\n")
cat("  Resultado:", ifelse(shapiro_a$p.value > 0.05, "Se acepta H0 (Normal)", "Se rechaza H0 (No Normal)"), "\n\n")

cat("Grupo B (VBSE) - Shapiro-Wilk:\n")
cat("  W =", shapiro_b$statistic, "| p-valor =", shapiro_b$p.value, "\n")
cat("  Resultado:", ifelse(shapiro_b$p.value > 0.05, "Se acepta H0 (Normal)", "Se rechaza H0 (No Normal)"), "\n")

# Decisión del test estadístico
es_normal <- (shapiro_a$p.value > 0.05) && (shapiro_b$p.value > 0.05)

# 4. Pruebas de Hipótesis Inferencial
cat("\n==============================================================================\n")
cat("🧪 PRUEBA DE COMPARACIÓN DE GRUPOS (HIPÓTESIS PRINCIPAL)\n")
cat("==============================================================================\n")
cat("H0: No hay diferencia en la desviación financiera entre el Tratamiento A y el Tratamiento B.\n")
cat("H1: Hay una diferencia significativa en la desviación financiera entre ambos tratamientos.\n\n")

if (es_normal) {
  cat(">> Ambos grupos cumplen con el supuesto de normalidad. Se aplica t-Student para muestras independientes.\n")
  # Prueba de homogeneidad de varianzas (F-test)
  var_test <- var.test(Desviacion_Financiera ~ Tratamiento, data = datos)
  cat("  Homogeneidad de varianza (p-valor):", var_test$p.value, "\n")
  
  # Ejecución de t-Student (Welch t-test por defecto si varianzas difieren, o t-test estándar si son iguales)
  iguales_var <- var_test$p.value > 0.05
  test_res <- t.test(Desviacion_Financiera ~ Tratamiento, data = datos, var.equal = iguales_var)
  
  cat("\n--- RESULTADO DE T-STUDENT ---\n")
  print(test_res)
} else {
  cat(">> Al menos un grupo no cumple normalidad. Se aplica el Test no paramétrico de Wilcoxon-Mann-Whitney.\n")
  test_res <- wilcox.test(Desviacion_Financiera ~ Tratamiento, data = datos, conf.int = TRUE)
  
  cat("\n--- RESULTADO DE MANN-WHITNEY U TEST ---\n")
  print(test_res)
}

# 5. Análisis de Correlación (Q2 / M2: Experiencia vs Desviación)
cat("\n==============================================================================\n")
cat("📈 ANÁLISIS DE CORRELACIÓN: EXPERIENCIA VS DESVIACIÓN FINANCIERA\n")
cat("==============================================================================\n")
cat("H0: No existe correlación entre los años de experiencia del desarrollador y la desviación de costos.\n")
cat("H1: Existe una correlación significativa.\n\n")

# Se evalúa con correlación de Spearman por precaución ante comportamientos no lineales
corr_test <- cor.test(datos$Anios_Experiencia, datos$Desviacion_Financiera, method = "spearman", exact = FALSE)
cat("Prueba de Correlación de Spearman:\n")
cat("  Coeficiente de correlación (rho):", corr_test$estimate, "\n")
cat("  p-valor del test:", corr_test$p.value, "\n")
cat("  Conclusión:", ifelse(corr_test$p.value < 0.05, 
                           "Existe una correlación estadísticamente significativa.", 
                           "No hay suficiente evidencia estadística para afirmar correlación."), "\n")

# 6. Generación de Gráfico Boxplot para el Reporte
cat("\n==============================================================================\n")
cat("🖼️ GENERACIÓN DE GRÁFICOS DE COMPROBACIÓN\n")
cat("==============================================================================\n")

# Crear carpeta de reportes si no existe
dir.create("reports", showWarnings = FALSE)
plot_path <- "reports/boxplot_desviaciones.png"

png(plot_path, width = 800, height = 600, res = 120)
boxplot(Desviacion_Porcentual ~ Tratamiento, data = datos,
        names = c("Grupo Control (A - Esfuerzo)", "Grupo Experimental (B - VBSE)"),
        col = c("#ffcccc", "#ccffcc"),
        main = "Desviación Porcentual del Costo Real vs Planificado",
        xlab = "Tratamiento de Estimación",
        ylab = "Desviación Porcentual (%)",
        border = "#333333",
        frame.plot = FALSE)
abline(h = 0, col = "red", lty = 2, lwd = 1.5)
dev.off()

cat("Grafico guardado exitosamente en:", plot_path, "\n")
cat("\n>>> ANÁLISIS FINALIZADO CON ÉXITO <<<\n")
# ==============================================================================
