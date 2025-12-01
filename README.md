# Validación de Modelo E-R: E-Commerce Artesanal 🛒

Este repositorio contiene los entregables correspondientes a la práctica de diseño, implementación y validación de una base de datos relacional en la nube. El proyecto simula un sistema transaccional para un mercado de productos artesanales, gestionando inventarios, pedidos, roles de usuarios y auditoría de datos.

## 👤 Información del Estudiante
* **Nombre:** Hernández Menéndez Axel Jhostin
* **Carrera:** Ingeniería en Software
* **Semestre:** Cuarto Semestre
* **Materia:** Base de datos en la nube

---

## 📂 Estructura del Proyecto
El entregable consta de los siguientes archivos:

1. **`artesanos_db.sql`**: Script SQL final que contiene la estructura DDL (tablas, relaciones, constraints) y la carga de datos de prueba DML. Compatible con MySQL 8.0 y Railway.
2. **`modelo_artesanos.mwb`**: Archivo fuente del diagrama Entidad-Relación (EER) diseñado en MySQL Workbench.
3. **`Informe_Validacion.pdf`**: Documento con las pruebas de ejecución, capturas de pantalla de las consultas y conclusiones finales.

---

## ☁️ Despliegue en la Nube (Railway)
La base de datos se encuentra **activa y desplegada** para su revisión en tiempo real a través de la plataforma Railway.

### Credenciales de Conexión:
* **Host:** `ballast.proxy.rlwy.net`
* **Puerto:** `10854`
* **Usuario:** `root`
* **Contraseña:** `lmTecWffZtVcAtkaaAfIfPqrQyMPwLua`
* **Base de Datos (Schema):** `railway`

> **Nota:** Estas credenciales corresponden a la `MYSQL_PUBLIC_URL` para conexiones remotas desde MySQL Workbench.

---

## 🚀 Instrucciones de Ejecución del Script

Para levantar la base de datos utilizando el archivo `artesanos_db.sql`, siga estos pasos dependiendo del entorno:

### Opción A: En Servidor Local (Localhost)
1. Abra MySQL Workbench y conéctese a su instancia local.
2. Abra el script `artesanos_db.sql`.
3. Asegúrese de que las primeras líneas incluyan la creación del esquema:
   ```sql
   DROP SCHEMA IF EXISTS artesanos_db;
   CREATE SCHEMA artesanos_db;
   USE artesanos_db;