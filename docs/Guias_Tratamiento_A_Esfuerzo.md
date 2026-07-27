# Guía metodológica: Tratamiento A - Estimación Tradicional Basada en Esfuerzo
## Grupo Control

Esta guía detalla el protocolo y los pasos que los desarrolladores asignados al **Grupo Control (Tratamiento A)** deben seguir para estimar el costo de desarrollo del Objeto de Software (Sistema Contable). Este enfoque se fundamenta en la descomposición del trabajo y la asignación directa de tiempo de esfuerzo en horas-hombre.

---

## 1. Fundamentos Teóricos

La estimación tradicional basada en esfuerzo asume que el costo del software es directamente proporcional al tiempo necesario para construirlo. Se rige por la ecuación fundamental:

$$C_p = \sum_{i=1}^{n} (E_i \times H_D) + M_C$$

Donde:
*   **$C_p$**: Costo total planificado del proyecto.
*   **$E_i$**: Esfuerzo estimado en horas para la tarea $i$.
*   **$H_D$**: Tarifa por hora del desarrollador (costo por hora de trabajo).
*   **$M_C$**: Margen de contingencia o buffer financiero arbitrario para imprevistos (generalmente un porcentaje fijo entre el 10% y el 20%).

---

## 2. Proceso Paso a Paso para la Estimación

Los sujetos del Tratamiento A deben ejecutar las siguientes fases en orden estricto:

### Paso 1: Análisis de Requisitos y Desglose WBS/EDT
1. Estudie detenidamente el documento [Especificacion_Objeto_O1_SistemaContable.md](Especificacion_Objeto_O1_SistemaContable.md).
2. Construya la **Estructura de Desglose del Trabajo (WBS / EDT)** identificando todas las tareas necesarias para completar el entregable.
3. Descomponga las tareas hasta llegar a paquetes de trabajo medibles (tareas de 2 a 8 horas).

### Paso 2: Estimación de Esfuerzo en Horas
Para cada paquete de trabajo del WBS, estime las horas de desarrollo considerando únicamente el esfuerzo técnico necesario para codificar, probar y desplegar.
*   *Nota:* No evalúe el valor financiero del software para el cliente ni prioridades de negocio. Estime bajo el supuesto de que todas las características deben implementarse al 100% de acuerdo a la especificación técnica.

### Paso 3: Asignación de Tarifas y Margen de Contingencia
1. Multiplique el total de horas estimadas por su tarifa por hora ($H_D$).
2. Aplique un margen de contingencia tradicional de amortiguamiento (ej. 15% del costo de esfuerzo) para cubrir retrasos, bugs u otros imprevistos técnicos.
3. Este cálculo determinará su **Costo Planificado ($C_p$)**.

---

## 3. Formato de Registro de Estimación Inicial

El desarrollador del Tratamiento A registrará su estimación inicial utilizando el archivo `kit_experimental/Formulario_Registro_Estimacion_Inicial.json`.

En la sección de justificación, los desarrolladores de este grupo deberán completar obligatoriamente:
*   La lista de tareas desglosadas (WBS).
*   Las horas estimadas para cada tarea.
*   El cálculo aritmético simple de: `Total Horas × Tarifa + Margen de Contingencia`.

> [!WARNING]
> **Restricción del Protocolo:** Queda estrictamente prohibido que los desarrolladores de este grupo utilicen técnicas de priorización basadas en negocio (como MoSCoW por valor), cálculos de retorno de inversión (ROI), o matrices de impacto financiero de requisitos no funcionales. La estimación debe ceñirse estrictamente al esfuerzo y costo técnico de las horas de ingeniería de software.
