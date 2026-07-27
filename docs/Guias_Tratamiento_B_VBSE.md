# Guía metodológica: Tratamiento B - Estimación Basada en el Valor (VBSE)
## Grupo Experimental

Esta guía detalla el protocolo y las directrices metodológicas que los desarrolladores asignados al **Grupo Experimental (Tratamiento B)** deben seguir para estimar el costo de desarrollo del Objeto de Software. Este enfoque integra conceptos de la Ingeniería de Software Basada en el Valor (VBSE) de Barry Boehm, alineando el costo técnico con el valor de negocio generado para el cliente.

---

## 1. Fundamentos Teóricos de VBSE

A diferencia de la estimación tradicional, la estimación VBSE asume que el costo del software no es solo una función del tiempo de desarrollo, sino que debe equilibrarse con la entrega de valor de negocio y la gestión del riesgo de inversión del cliente.

### A. Valor Presente Neto (VPN / NPV)
El VPN proyecta el flujo de caja del cliente generado por el uso del software a lo largo del tiempo, menos los costos de desarrollo y soporte, traídos al valor actual mediante una tasa de descuento:

$$VPN = -C_p + \sum_{t=1}^{N} \frac{B_t - C_t}{(1 + r)^t}$$

Donde:
*   **$C_p$**: Costo total planificado de desarrollo (inversión inicial).
*   **$B_t$**: Beneficios financieros/ahorros tangibles obtenidos por el cliente en el período $t$.
*   **$C_t$**: Costos operativos y de mantenimiento del software en el período $t$.
*   **$r$**: Tasa de descuento anual (por ejemplo, 12% para proyectos de tecnología de mediano riesgo).
*   **$N$**: Horizonte de tiempo evaluado (ej. 3 años).

### B. Retorno de Inversión (ROI)
El ROI mide la rentabilidad del proyecto de software para el cliente:

$$ROI = \frac{VPN}{C_p} \times 100\%$$

### C. Coeficiente de Impacto de Requisitos No Funcionales (RNF)
Los requisitos no funcionales (seguridad, escalabilidad, facilidad de uso) incrementan el esfuerzo técnico pero a su vez mitigan riesgos de negocio críticos. En VBSE, se aplica una matriz de ponderación para ajustar la estimación en base al valor aportado por cada RNF:

$$\text{Esfuerzo Ajustado} = \text{Esfuerzo Base} \times \prod_{j=1}^{m} F_{RNF, j}$$

---

## 2. Matriz de Impacto de Requisitos No Funcionales (RNF)

El desarrollador debe evaluar el impacto de los siguientes RNF sobre el costo y el valor del negocio utilizando esta tabla de ponderación:

| RNF Evaluado | Nivel Requerido | Multiplicador de Esfuerzo ($F_{RNF}$) | Impacto en el Valor de Negocio / Mitigación de Riesgos |
| :--- | :--- | :---: | :--- |
| **Seguridad de Datos** | Alto (cifrado AES, validación robusta) | 1.15 | Evita multas legales por brechas de datos (SRI) y fraude en transacciones. |
| **Facilidad de Uso (UX)** | Alto (diseño autoguiado, < 3 clics) | 1.10 | Reduce el tiempo de capacitación del personal y el porcentaje de errores manuales en facturación. |
| **Rendimiento / Latencia**| Medio (tiempos de respuesta < 2s) | 1.05 | Mejora la productividad del operario en horas pico de facturación masiva. |

---

## 3. Proceso Paso a Paso para la Estimación

### Paso 1: Análisis de Stakeholders y Objetivos de Negocio
Identifique cómo el sistema contable [Especificacion_Objeto_O1_SistemaContable.md](Especificacion_Objeto_O1_SistemaContable.md) genera dinero o reduce costos para el cliente. En este caso:
*   Ahorro de tiempo en la preparación del anexo SRI ATS (reducción de multas por declaraciones erróneas).
*   Automatización del cuadre diario de compras y ventas.

### Paso 2: Estimación de Esfuerzo Base e Impacto de RNF
1. Realice una estimación de esfuerzo en horas base para los módulos principales del software.
2. Aplique los factores multiplicadores de la **Matriz de RNF** en función de la rigurosidad técnica necesaria para asegurar el valor.

### Paso 3: Análisis del Business Case y Justificación de $C_p$
1. Suponga un beneficio estimado para el cliente ($B_t$) de **$4,000 USD anuales** por reducción de multas y eficiencia administrativa.
2. Estime un costo operativo ($C_t$) de **$600 USD anuales** (alojamiento en la nube y soporte técnico).
3. Utilice una tasa de descuento ($r$) del **10%** en un horizonte ($N$) de **3 años**.
4. Ajuste su costo propuesto ($C_p$) de modo que el **VPN sea positivo** y el **ROI proyectado sea > 25%**. Esto garantiza que el precio asignado al software es financieramente viable para el cliente y cubre el valor real de su trabajo.

---

## 4. Formato de Registro de Estimación Inicial

Complete el archivo `kit_experimental/Formulario_Registro_Estimacion_Inicial.json`.

En la sección de justificación del Tratamiento B, es obligatorio detallar:
*   La matriz de requisitos no funcionales seleccionados y su multiplicador.
*   El cálculo del VPN y ROI del proyecto para el cliente a partir del costo planificado ($C_p$).
*   Cómo se alinean las características del software con los objetivos de negocio del cliente.
