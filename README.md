# Gestión de Viajes y Terminales | Base de Datos

Proyecto académico de diseño e implementación de una base de datos relacional utilizando Microsoft SQL Server y Transact-SQL (T-SQL).

El proyecto permite organizar la información relacionada con compañías de transporte, viajes y terminales nacionales e internacionales, aplicando relaciones entre entidades, restricciones de integridad y procedimientos almacenados para gestionar los datos.

## Funcionalidades

### Diseño y modelado de datos

- Diseño de un modelo de datos relacional.
- Definición de tablas, atributos y relaciones entre entidades.
- Establecimiento de claves primarias y restricciones de integridad.
- Modelado de terminales nacionales e internacionales.

### Gestión de la información

- Almacenamiento de información de compañías de transporte.
- Registro de teléfonos asociados a las compañías.
- Gestión de viajes con información de horarios, cantidad de pasajeros, precio y andén.
- Administración de terminales y sus datos específicos.
- Validación de datos mediante restricciones `CHECK`.
- Operaciones de gestión mediante procedimientos almacenados.
- Incorporación de datos de prueba para verificar el funcionamiento de la base de datos.

## Tecnologías utilizadas

- **Sistema de gestión de bases de datos:** Microsoft SQL Server.
- **Lenguaje:** Transact-SQL (T-SQL).
- **Entorno de administración:** SQL Server Management Studio (SSMS).
- **Herramienta de modelado:** draw.io.

## Estructura del proyecto

El repositorio contiene los siguientes archivos y recursos:

- `ObligatorioDB v12.sql`: script SQL para la creación y carga de la base de datos.
- `DER Y RNE.drawio`: diagrama editable del modelo de datos.
- `Obligatorio BDD - Tablas.docx`: documentación de las tablas de la base de datos.
- `images/`: imágenes utilizadas para documentar el proyecto.

## Ejecución del proyecto

1. Descargar el repositorio.
2. Abrir SQL Server Management Studio y conectarse a una instancia de SQL Server.
3. Abrir el archivo `ObligatorioDB v12.sql`.
4. Revisar el contenido del script antes de ejecutarlo.
5. Ejecutar el script para crear la estructura de la base de datos y cargar los datos definidos en él.

**Importante:** el script puede eliminar y recrear la base de datos `GestionViajes` si ya existe. No lo ejecutes sobre una base de datos con información que quieras conservar sin revisar previamente sus instrucciones.

## Estado del proyecto

Proyecto académico finalizado en su versión actual.

## Capturas de pantalla

### Diagrama entidad-relación

![Diagrama entidad-relación de la base de datos](./images/diagrama-bdd.PNG)

### Estructura de las tablas en SQL Server

![Estructura de las tablas de la base de datos](./images/tablas-sql-server.PNG)

## Autor

**Mauricio Rodriguez**

GitHub: [@MauriRodMal](https://github.com/MauriRodMal)

Repositorio: [gestion-viajes-base-de-datos](https://github.com/MauriRodMal/gestion-viajes-base-de-datos)
