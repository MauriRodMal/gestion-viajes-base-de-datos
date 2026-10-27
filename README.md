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
| **Transact-SQL (T-SQL)** | Lenguaje utilizado para definir y manipular datos, establecer restricciones y crear procedimientos almacenados. |
| **SQL Server Management Studio (SSMS)** | Herramienta para administrar la base de datos y ejecutar scripts SQL. |
| **draw.io** | Herramienta para elaborar y editar el diagrama de la base de datos. |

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

## 📊 Diagrama de la base de datos

El siguiente diagrama representa las entidades principales, sus atributos, las relaciones y las restricciones no estructurales consideradas en el modelo.

![Diagrama entidad-relación de la base de datos](./images/diagrama-bdd.PNG)

[Ver o descargar el diagrama editable](./DER%20Y%20RNE.drawio).

---

## ⚙️ Características principales

- **Modelado relacional:** definición de entidades y relaciones entre los datos.
- **Integridad de los datos:** uso de claves primarias y restricciones.
- **Validación de información:** aplicación de restricciones `CHECK` para controlar determinados valores y condiciones.
- **Gestión de viajes:** procedimientos almacenados para agregar y modificar viajes.
- **Gestión de terminales:** operaciones para administrar la información de las terminales.
- **Datos de prueba:** registros utilizados para comprobar la estructura y las operaciones de la base de datos.

---

## 🗄️ Implementación en SQL Server

La estructura del modelo se implementa mediante un script SQL que define las tablas, sus relaciones, las restricciones y las operaciones de gestión correspondientes.

La siguiente captura muestra la estructura de las tablas documentada para el proyecto.

![Estructura de las tablas de la base de datos](./images/tablas-sql-server.PNG)

---

## 📂 Estructura del repositorio

| Archivo o carpeta | Descripción |
|---|---|
| `ObligatorioDB v12.sql` | Script SQL de creación y carga de la base de datos. |
| `DER Y RNE.drawio` | Diagrama editable del modelo de datos. |
| `Obligatorio BDD - Tablas.docx` | Documentación de las tablas de la base de datos. |
| `images/` | Imágenes utilizadas en este README. |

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

---

## Autor

**Mauricio Rodriguez**

GitHub: [@MauriRodMal](https://github.com/MauriRodMal)

Repositorio: [gestion-viajes-base-de-datos](https://github.com/MauriRodMal/gestion-viajes-base-de-datos)
