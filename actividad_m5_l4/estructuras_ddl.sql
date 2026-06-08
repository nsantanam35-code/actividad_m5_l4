-- ============================================================
-- ACTIVIDAD M5 L4 - DDL
-- Definición y Gestión de Tablas con SQL
-- ============================================================


DROP TABLE IF EXISTS empleados;
DROP TABLE IF EXISTS departamentos;

CREATE TABLE departamentos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE empleados (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100),
    departamento_id INTEGER,
    FOREIGN KEY (departamento_id) REFERENCES departamentos(id)
);

-- Explica con comentarios:
-- ¿Qué es una clave primaria y porqué se usa en id?
-- Es un campo que identifica de manera única cada registro en la tabla.
-- Se usa en "id" porque asegura que no haya duplicados y permite relacionar tablas.

-- ¿Qué significa NOT NULL?
-- Significa que es campo no puede quedar vacío (no acepta valores nulos).

-- ¿Qué relación existe entre empleados y departamentos?
-- Existe una relación uno a muchos un departamento puede tener muchos empleados,
-- pero cada empleado pertenece a un departamento.


-- ============================================================
-- DATOS DE PRUEBA
-- ============================================================

INSERT INTO departamentos (nombre)
VALUES
('TI'),
('Recursos Humanos'),
('Finanzas');

INSERT INTO empleados (nombre, correo, departamento_id)
VALUES
('Ana Torres', 'ana@mail.com', 1),
('Luis Perez', 'luis@mail.com', 1),
('Carla Soto', 'carla@mail.com', 2);


-- ============================================================
-- ALTER TABLE
-- ============================================================

ALTER TABLE empleados
ADD COLUMN fecha_ingreso DATE;

ALTER TABLE departamentos
ADD COLUMN ubicacion VARCHAR(100);


-- Diferencia entre DELETE y TRUNCATE.
-- -- DELETE:
-- Elimina registros uno por uno.
-- Se puede usar con WHERE.
-- Es más lento pero más controlado.

-- TRUNCATE:
-- Elimina todos los registros de una vez.
-- Es mucho más rápido.
-- No se puede usar WHERE.
-- Reinicia el contador (como SERIAL).