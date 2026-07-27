# Estimación de Costos en Software: VBSE vs. Modelos Tradicionales de Esfuerzo

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![R-Language](https://img.shields.io/badge/Language-R%20%3E%3D%204.0-blue.svg)](https://www.r-project.org/)
[![Status](https://img.shields.io/badge/Status-Replication%20Package-success.svg)](#)

Este repositorio contiene el **Kit Experimental y Paquete de Réplica (Replication Package)** para el estudio empírico titulado: *"Estimación de Costos en Software: Enfoque Basado en el Valor (VBSE) vs. Modelos Tradicionales de Esfuerzo en Desarrolladores Independientes"*. 

El objetivo principal de esta investigación es evaluar el impacto de la estimación orientada al valor (Value-Based Software Engineering - VBSE) en comparación con los métodos tradicionales basados puramente en esfuerzo (horas-hombre) sobre la precisión de los presupuestos y la desviación de costos en proyectos desarrollados por ingenieros de software independientes.

---

## 📋 Resumen del Protocolo Experimental (5 Fases)

El experimento se estructura en un protocolo riguroso dividido en 5 fases secuenciales:

```mermaid
graph TD
    F1[Fase 1: Reclutamiento y Perfilamiento] --> F2[Fase 2: Capacitación Metodológica]
    F2 --> F3[Fase 3: Estimación Inicial Cp]
    F3 --> F4[Fase 4: Desarrollo y Bitácora Cr]
    F4 --> F5[Fase 5: Análisis Estadístico]
```

1. **Fase 1: Reclutamiento y Perfilamiento:** Selección de 30 desarrolladores independientes calificados. Se registra su experiencia laboral (años) y sus tecnologías de dominio mediante un formulario sociodemográfico.
2. **Fase 2: Capacitación Metodológica:** Los sujetos se dividen aleatoriamente en dos grupos de 15:
   * **Grupo Control (Tratamiento A):** Recibe capacitación en estimación tradicional basada en esfuerzo (WBS/EDT y horas-hombre).
   * **Grupo Experimental (Tratamiento B):** Recibe capacitación en Ingeniería de Software Basada en el Valor (VBSE), incluyendo análisis de valor para el cliente, cuantificación de requisitos no funcionales (RNF) y cálculo de ROI/VPN.
3. **Fase 3: Estimación Inicial ($C_p$):** Ambos grupos reciben el documento de especificación del objeto de software (un sistema contable de facturación y anexo ATS de ~120 horas). Cada desarrollador calcula su estimación inicial de costo planificado ($C_p$).
4. **Fase 4: Desarrollo y Bitácora ($C_r$):** Los desarrolladores implementan el software de forma independiente, registrando diariamente las horas reales invertidas, los imprevistos y el costo real incurrido ($C_r$) en una bitácora estructurada.
5. **Fase 5: Análisis Estadístico:** Se recolectan los datos financieros ($C_p$ vs. $C_r$), se valida la adherencia al protocolo con la lista de chequeo y se ejecuta un análisis estadístico comparativo en R para verificar cuál enfoque produce menor desviación financiera.

---

## 🎯 Estructura GQM (Goal-Question-Metric)

| Dimensión GQM | Definición |
| :--- | :--- |
| **Meta (Goal)** | Analizar la técnica de estimación de costos (VBSE vs. Tradicional) con el propósito de caracterizar su precisión, con respecto a la desviación del costo final desde la perspectiva de desarrolladores independientes en el contexto de proyectos web medianos. |
| **Pregunta 1 (Q1)** | ¿Existe una diferencia estadísticamente significativa en la desviación financiera ($C_r - C_p$) entre los desarrolladores que estiman con el método tradicional y aquellos que estiman bajo el enfoque VBSE? |
| **Métrica 1 (M1)** | Desviación Financiera Absoluta ($D_a = |C_r - C_p|$) y Desviación Porcentual ($D_p = \frac{C_r - C_p}{C_p} \times 100$). |
| **Pregunta 2 (Q2)** | ¿El nivel de experiencia previa de los desarrolladores influye en el error de estimación bajo ambos tratamientos? |
| **Métrica 2 (M2)** | Coeficiente de correlación de Spearman/Pearson entre Años de Experiencia y Desviación Financiera. |

---

## 🚀 Guía de Replicación Paso a Paso

Sigue estas instrucciones para ejecutar localmente el paquete de réplica y verificar los resultados estadísticos:

### Requisitos Previos
* **R (versión 4.0 o superior)** instalado en su sistema.
* Librerías de R opcionales para visualización avanzada (como `ggplot2` y `car`), aunque el script base corre en R puro.

### Instrucciones de Ejecución

1. **Clonar este repositorio:**
   ```bash
   git clone https://github.com/tu-usuario/proyecto-p3-grupo4-replication-package.git
   cd proyecto-p3-grupo4-replication-package
   ```

2. **Explorar el Objeto de Software y Guías:**
   * Revisa la especificación técnica en `docs/Especificacion_Objeto_O1_SistemaContable.md`.
   * Analiza las guías de estimación metodológica de ambos tratamientos en la carpeta `docs/`.

3. **Ejecutar el Análisis Estadístico:**
   Abre una terminal o consola de R en la raíz del proyecto y ejecuta el script de análisis:
   ```bash
   Rscript scripts/analisis_estadistico.R
   ```
   *El script cargará automáticamente los datos de `data/raw/datos_simulados_30_sujetos.csv`, imprimirá estadísticas descriptivas en consola, evaluará la normalidad mediante la prueba Shapiro-Wilk y aplicará la prueba de hipótesis (t-Student o Mann-Whitney U según corresponda) para comparar la desviación entre ambos grupos.*

4. **Verificar Resultados de Adherencia:**
   Revisa en `kit_experimental/Lista_Chequeo_Protocolo.md` los criterios aplicados para garantizar la validez interna del experimento.

---

## 📂 Estructura de Directorios

El repositorio está organizado de la siguiente manera:

```text
├── README.md                                 <- Archivo principal de presentación.
├── docs/
│   ├── Guias_Tratamiento_A_Esfuerzo.md       <- Guía metodológica para el Grupo Control (Esfuerzo).
│   ├── Guias_Tratamiento_B_VBSE.md           <- Guía metodológica para el Grupo Experimental (VBSE).
│   └── Especificacion_Objeto_O1_SistemaContable.md <- Especificación técnica del sistema a estimar.
├── kit_experimental/
│   ├── Formulario_Registro_Estimacion_Inicial.json  <- Plantilla para registrar Cp.
│   ├── Bitacora_Costos_Reales.csv            <- Plantilla para registrar la bitácora diaria.
│   └── Lista_Chequeo_Protocolo.md            <- Rúbrica de adherencia metodológica.
├── data/
│   └── raw/
│       └── datos_simulados_30_sujetos.csv    <- Dataset de 30 sujetos simulados.
└── scripts/
    └── analisis_estadistico.R                <- Script de R para el análisis estadístico inferencial.
```

---

## 📄 Licencia

Este proyecto está bajo la Licencia MIT. Para más detalles, consulta el archivo [LICENSE](LICENSE) o revisa la cabecera en el pie de página de esta sección.

*Licencia MIT © 2026. Grupo 4 - ESPE.*
