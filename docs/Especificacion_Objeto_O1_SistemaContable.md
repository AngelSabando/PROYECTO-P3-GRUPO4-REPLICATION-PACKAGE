# Especificación del Objeto de Software (O1): Módulo de Anexo Transaccional Simplificado (ATS)

Este documento contiene la especificación de visión, alcance y requisitos del objeto de software de referencia utilizado para el experimento de estimación de costos. Todos los desarrolladores participantes deben realizar su estimación inicial ($C_p$) y posterior desarrollo basándose en este documento.

---

## 1. Visión y Alcance del Sistema
El objeto de software es un **Módulo Web de Anexo Transaccional Simplificado (ATS)** integrado en un sistema contable. Su finalidad principal es permitir a pequeños negocios y contadores independientes registrar compras, ventas y retenciones, y generar automáticamente el archivo XML estructurado requerido por el Servicio de Rentas Internas (SRI) de Ecuador para la declaración tributaria.

*   **Público Objetivo:** Microempresas y contadores independientes.
*   **Tiempo Estimado de Desarrollo Referencial:** ~120 horas de desarrollo efectivo.
*   **Arquitectura Tecnológica Sugerida:** Frontend SPA (Single Page Application: Vue.js/React/HTML5/Vanilla JS) y Backend RESTful (PHP/Node.js/Python) con base de datos relacional (MySQL/PostgreSQL) para el almacenamiento local de comprobantes.

---

## 2. Requisitos Funcionales (RF)

El sistema debe incluir obligatoriamente las siguientes características funcionales:

### Módulo 1: CRUD y Validación de Entidades (RF-01)
*   **Gestión de Proveedores y Clientes:** Creación, lectura, actualización y eliminación (CRUD).
*   **Validación de Identificación:** Algoritmo de validación de cédulas y Registro Único de Contribuyentes (RUC) de Ecuador. No se debe permitir almacenar registros con identificaciones inválidas.

### Módulo 2: Registro de Compras y Ventas (RF-02 / RF-03)
*   **Registro de Compras (Facturas Recibidas):** Formulario para ingresar: fecha, RUC del proveedor, número de factura (formato 999-999-999999999), número de autorización SRI (10 o 49 dígitos), base imponible tarifa 0%, base imponible tarifa IVA, código de sustento tributario, y retenciones asociadas.
*   **Registro de Ventas:** Formulario para registrar las ventas consolidadas o por cliente del mes, capturando: tipo de identificación del comprador, número de identificación, monto neto, IVA, y retenciones que le fueron aplicadas al negocio.

### Módulo 3: Emisión de Retenciones (RF-04)
*   **Generador de Retenciones en Compras:** Módulo para calcular y registrar retenciones de IVA (10%, 20%, 30%, 70%, 100%) y retenciones de Impuesto a la Renta (códigos de retención vigentes como 312, 332, 343, etc.).

### Módulo 4: Generación XML y Validación SRI (RF-05 / RF-06)
*   **Exportador XML ATS:** Botón de descarga de un archivo estructurado en formato XML que cumpla exactamente con la estructura definida en el esquema XSD oficial del SRI para el Anexo Transaccional Simplificado (con sus cabeceras de identificación, compras, ventas, exportaciones y retenciones).
*   **Validador de Estructura Previa:** Alerta en pantalla que detecte de forma automática campos vacíos u obligatorios ausentes antes de la exportación XML para prevenir errores de rechazo en el DIMm (validador oficial del SRI).

---

## 3. Requisitos No Funcionales (RNF)

Para que el desarrollo sea aceptado, debe cumplir con las siguientes especificaciones técnicas y de calidad:

### RNF-01: Rendimiento en Procesamiento de Datos
*   La generación y descarga del archivo XML conteniendo hasta 500 registros de compras/ventas no debe exceder los **2 segundos** de procesamiento en el servidor local.

### RNF-02: Usabilidad de Ingreso Rápido
*   El formulario de ingreso de facturas debe estar optimizado para uso exclusivo con teclado (soporte de navegación ágil con la tecla `Tab` o atajos de teclado rápidos), minimizando el uso del mouse.

### RNF-03: Seguridad e Integridad de Datos Fiscales
*   Los datos de RUC y cuentas de usuario deben almacenarse con cifrado en la base de datos para prevenir fugas de información financiera sensible. El acceso al módulo debe requerir autenticación básica mediante JWT (JSON Web Token) o sesiones seguras.
