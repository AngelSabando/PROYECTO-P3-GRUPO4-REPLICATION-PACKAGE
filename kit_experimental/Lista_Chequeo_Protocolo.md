# Lista de Chequeo y Rúbrica de Adherencia al Protocolo Experimental

Este documento sirve como instrumento de control de calidad para garantizar la **validez interna y externa** del experimento. Debe ser completado por los investigadores para cada uno de los 30 sujetos del experimento al finalizar el proceso.

---

## 👨‍💻 1. Fase de Reclutamiento y Perfilamiento (Sujeto y Entorno)
- [ ] **Acreditación del Desarrollador:** Se ha verificado que el desarrollador posee un perfil independiente (freelance) o trabaja de manera autónoma con al menos 1 año de experiencia demostrable.
- [ ] **Firma de Consentimiento Informado:** El sujeto ha firmado digitalmente el formulario de consentimiento para participar en el estudio y autorizar el uso anónimo de sus métricas de desarrollo.
- [ ] **Asignación Aleatoria (Ciego Simple):** El sujeto fue asignado al azar al Tratamiento A o B sin revelarle cuál es el grupo experimental y cuál es el de control.

---

## 📖 2. Fase de Capacitación y Preparación
- [ ] **Asistencia Completa a la Inducción:** El desarrollador completó la sesión de capacitación asignada a su tratamiento (~1.5 horas).
- [ ] **Evaluación Post-Capacitación:** El desarrollador respondió correctamente a la prueba corta de asimilación metodológica (calificación $\ge 80\%$).
- [ ] **Comprensión del Objeto de Software:** El sujeto confirmó no haber participado previamente en el diseño del módulo contable y haber comprendido en su totalidad el documento de especificación.

---

## 📊 3. Fase de Estimación (Registro de $C_p$)
- [ ] **Independencia en la Estimación:** Se confirmó que el desarrollador no interactuó con otros participantes durante la fase de análisis y estimación.
- [ ] **Uso del Formulario Correcto:** El desarrollador completó y entregó el archivo `Formulario_Registro_Estimacion_Inicial.json` con todos los campos obligatorios.
- [ ] **Verificación de Adherencia por Tratamiento:**
  *   **Si es Grupo A:** El desarrollador NO utilizó criterios de valor, matrices RNF, ni análisis de retorno de inversión (ROI/VPN). La justificación se limita estrictamente a horas técnicos-operativas.
  *   **Si es Grupo B:** El desarrollador justificó su estimación utilizando la matriz RNF y demostró la rentabilidad del proyecto mediante las fórmulas de VPN y ROI para el cliente.

---

## ⏱️ 4. Fase de Desarrollo y Bitácora (Registro de $C_r$)
- [ ] **Registro Diario:** Se ha verificado que la bitácora (`Bitacora_Costos_Reales.csv`) fue actualizada de forma diaria y no reconstruida retrospectivamente al final del desarrollo.
- [ ] **Correspondencia de Horas:** Las horas reportadas en la bitácora coinciden lógicamente con los commits del repositorio de control de versiones del desarrollador.
- [ ] **Funcionalidad del Entregable:** El código final entregado por el desarrollador compila, ejecuta localmente y cumple con los requisitos mínimos descritos en la especificación.

---

## 📋 5. Rúbrica de Aceptación del Sujeto para Análisis
Un sujeto es considerado **"Apto para Análisis"** únicamente si obtiene una puntuación perfecta (100% de adherencia) en los siguientes criterios críticos:

| Criterio Crítico | Impacto de Incumplimiento | Decisión |
| :--- | :--- | :--- |
| El sujeto usó técnicas de VBSE estando asignado al Grupo A. | Contaminación del Grupo de Control (Sesgo de tratamiento). | **EXCLUIR SUJETO** |
| El sujeto del Grupo B no completó el análisis de VPN/ROI. | Ausencia de aplicación del Tratamiento Experimental. | **EXCLUIR SUJETO** |
| La bitácora tiene registros vacíos o inconsistencias de fechas. | Datos corruptos para el cálculo de Desviación Financiera. | **EXCLUIR SUJETO** |
| El código no cumple con la especificación mínima. | El costo real ($C_r$) está incompleto porque la solución no funciona. | **EXCLUIR SUJETO** |
