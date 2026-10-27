# Gestión de Viajes y Terminales | Base de Datos

**Diseño e implementación de una base de datos relacional para la gestión de viajes y terminales de transporte.**

---

## 📌 Descripción del proyecto

El proyecto consiste en el diseño e implementación de una base de datos relacional para organizar la información relacionada con compañías de transporte, viajes y terminales nacionales e internacionales.

La solución utiliza **Microsoft SQL Server** y **Transact-SQL (T-SQL)** para definir la estructura de los datos, establecer relaciones entre entidades, aplicar restricciones de integridad y desarrollar procedimientos almacenados para la gestión de la información.

---

## 🎯 Objetivos

- Diseñar un modelo de datos relacional que represente las entidades del sistema.
- Definir tablas, claves primarias y relaciones entre entidades.
- Implementar restricciones para validar la información almacenada.
- Desarrollar procedimientos almacenados para realizar operaciones sobre los datos.
- Aplicar conceptos de diseño y gestión de bases de datos relacionales.

---

## 🛠️ Tecnologías y herramientas

| Tecnología | Descripción |
|---|---|
| **Microsoft SQL Server** | Sistema de gestión de bases de datos relacionales. |
| **Transact-SQL (T-SQL)** | Lenguaje utilizado para definir y manipular los datos, establecer restricciones y crear procedimientos almacenados. |
| **SQL Server Management Studio (SSMS)** | Herramienta para administrar la base de datos y ejecutar scripts SQL. |
| **draw.io** | Herramienta para la elaboración y edición del diagrama de la base de datos. |

---

## 🗃️ Modelo de datos

La base de datos `GestionViajes` contempla las siguientes entidades principales:

| Entidad | Descripción |
|---|---|
| **Compañías** | Almacena la información de las compañías de transporte. |
| **Teléfonos** | Registra los números telefónicos asociados a las compañías. |
| **Viajes** | Contiene información de los viajes, incluyendo horarios, cantidad de pasajeros, precio y andén. |
| **Terminales** | Representa las terminales y las ciudades correspondientes. |
| **Terminales nacionales** | Contempla información específica de las terminales nacionales. |
| **Terminales internacionales** | Contempla información específica de las terminales internacionales. |

El modelo establece relaciones entre las compañías, los viajes y las terminales, y contempla la especialización de las terminales en nacionales e internacionales.

---

## ⚙️ Características principales

- **Modelado relacional:** definición de entidades y relaciones entre los datos.
- **Integridad de los datos:** uso de claves primarias y restricciones.
- **Validación de información:** aplicación de restricciones `CHECK` para controlar determinados valores y condiciones.
- **Gestión de viajes:** procedimientos almacenados para agregar y modificar viajes.
- **Gestión de terminales:** operaciones para administrar la información de las terminales.
- **Datos de prueba:** registros utilizados para comprobar la estructura y las operaciones de la base de datos.

---

## 📊 Diagrama de la base de datos

El repositorio incluye el diagrama editable del modelo de datos, que permite visualizar las entidades y sus relaciones.

**Archivo:** [`DER Y RNE.drawio`](./DER%20Y%20RNE.drawio)

---

## 📂 Estructura del repositorio

| Archivo | Descripción |
|---|---|
| `ObligatorioDB v12.sql` | Script SQL para crear y cargar la base de datos, incluyendo las definiciones de tablas y operaciones asociadas. |
| `DER Y RNE.drawio` | Diagrama editable de la base de datos. |
| `Obligatorio BDD - Tablas.docx` | Documentación de las tablas de la base de datos. |

> **Nota:** el script SQL elimina y recrea la base de datos `GestionViajes` si ya existe. Revisá su contenido antes de ejecutarlo, ya que podría eliminar datos previos.

---

## 📚 Conceptos aplicados

- Diseño de bases de datos relacionales.
- Definición de tablas y relaciones entre entidades.
- Claves primarias e integridad de los datos.
- Restricciones de validación.
- Consultas y manipulación de datos mediante SQL.
- Creación y utilización de procedimientos almacenados.

---

**Categoría:** Proyecto académico de bases de datos  
**Área:** Diseño y gestión de bases de datos relacionales  
**Motor de base de datos:** Microsoft SQL Server
