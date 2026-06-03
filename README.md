# SUITE DE BUSINESS INTELLIGENCE: OPTIMIZACIÓN OPERATIVA, COMERCIAL Y DE PRODUCTOS 

Nota: Para una revisión rápida del impacto financiero, las matrices de impacto operativo y las recomendaciones estratégicas derivadas de este análisis, se recomienda la lectura directa del informe adjunto "Analisis_de_Datos _ Pizza_Restaurant_Sales _ Mayo-2026.pdf".

Este repositorio contiene una solución integral de Business Intelligence diseñada para optimizar las operaciones, la gestión comercial y la toma de decisiones estratégicas de una pizzería a partir de sus registros transaccionales históricos. El proyecto abarca la ingesta de datos en un entorno relacional, la fase de transformación de los datos mediante SQL, y la explotación analítica de la información en un paquete modular de tableros interactivos en Power BI.

## 📊 Vista General del Proyecto

El objetivo de este análisis es transformar datos planos de ventas en *insights* de negocio accionables, respondiendo a desafíos de optimización de capacidad instalada en salón, eficiencia operativa en cocina, comportamiento del consumidor y el aumento del volumen de ventas. 

A diferencia de los enfoques tradicionales, la solución se estructuró bajo un **modelo analítico desnormalizado de tabla única (Flat-File Model)**, optimizando el procesamiento mediante la creación de dimensiones calculadas directamente en la fase de preparación de datos.

**Stack Tecnológico Utilizado:**
* **Extracción e Ingesta:** Microsoft Excel & MySQL Workbench.
* **Motor de Base de Datos (Staging & Transformación):** MySQL Server.
* **Capa de Visualización y BI:** Microsoft Power BI.

---

## 📁 Estructura del Repositorio

* `/data`: Acceso al dataset transaccional original.
* `/sql`: Scripts secuenciales de creación de base de datos (`01_create_database.sql`), limpieza y casteo de datos (`02_data_cleansing.sql`), y definición de la vista virtual (`03_view_transformations.sql`).
* `/dashboards`: Archivo ejecutable de Power BI (`.pbix`) y documento en formato PDF que expone una visión estática de los tableros analíticos.

---

## 🚀 Guía de Despliegue e Instalación

Seguí estos pasos para replicar el entorno de base de datos y levantar la suite de dashboards en tu entorno local:

### 1. Prerrequisitos
Asegurate de tener instalados los siguientes entornos:
* MySQL Server (v8.0 o superior) y MySQL Workbench.
* Microsoft Power BI Desktop (Actualizado).

### 2. Configuración de la Base de Datos e Ingesta
1. Cloná este repositorio en tu máquina local o descargá los archivos de las carpetas `/data` y `/sql`.
2. Abrí MySQL Workbench y conectate a tu instancia local.
3. **Inicialización del entorno:** Abrí y ejecutá el script `01_create_database.sql` para estructurar el esquema lógico `db_platos_pizza`.
4. **Ingesta de datos crudos:** Clic derecho sobre la base de datos creada, seleccioná la herramienta nativa **Table Data Import Wizard** y cargá el archivo `.csv` de la carpeta `/data`. Nombrá la tabla de destino como `historico_ventas`.
5. **Limpieza y Saneamiento (ETL):** Abrí y ejecutá el script `02_data_cleansing.sql`. Este proceso normalizará los formatos de fecha, tiempo y sustituirá las comas decimales, aplicando un casteo explícito hacia tipos de datos nativos (`DATE`, `TIME`, `DECIMAL`).
6. **Compilación de la Capa Semántica:** Abrí y ejecutá el script `03_view_transformations.sql` para generar la vista virtual estructurada (`transformacion_datos_platos_pizza`) con las nuevas métricas e ingeniería de características requeridas por el negocio.

### 3. Conexión y Apertura de la Suite en Power BI
1. Descargá y abrí el archivo ubicado en `/dashboards/Platos_Pizza_Analytics.pbix`.
2. Al abrirlo por primera vez, redirigí la conexión local hacia tu entorno:
    * Andá a **Inicio** > **Transformar Datos** > **Configuración de origen de datos**.
    * Seleccioná la conexión de MySQL y hacé clic en **Cambiar origen**.
    * Introducí las credenciales de tu servidor local (`localhost` o IP) y apuntá a la base de datos `db_platos_pizza`, consumiendo la vista `transformacion_datos_platos_pizza`.
3. Hacé clic en **Cerrar y Aplicar** para refrescar el modelo en memoria.