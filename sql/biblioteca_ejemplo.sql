-- ============================================================
-- biblioteca_ejemplo.sql · Base de ejemplo del curso (Semana 2)
-- 4AV · Módulo III · Submódulo 1 - Implementa Base de Datos
-- Relacionales en un sistema de información · CBTis No. 187
-- M.T.I. Félix Tolentino Cruz · Datos ficticios
--
-- Cómo se usa: en phpMyAdmin da clic en tu base biblioteca_4av
-- (la creaste vacía en la Semana 1) y después en Importar.
-- ============================================================
SET NAMES utf8mb4;
DROP TABLE IF EXISTS prestamo;
DROP TABLE IF EXISTS libro;
DROP TABLE IF EXISTS alumno;

CREATE TABLE alumno (
  no_control VARCHAR(14) NOT NULL,
  nombre     VARCHAR(50) NOT NULL,
  apellidos  VARCHAR(80) NOT NULL,
  grupo      VARCHAR(5)  NOT NULL,
  PRIMARY KEY (no_control)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE libro (
  id_libro   INT UNSIGNED NOT NULL AUTO_INCREMENT,
  titulo     VARCHAR(150) NOT NULL,
  autor      VARCHAR(100) NOT NULL,
  anio       SMALLINT     NOT NULL,
  ejemplares TINYINT UNSIGNED NOT NULL DEFAULT 1,
  PRIMARY KEY (id_libro)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE prestamo (
  id_prestamo      INT UNSIGNED NOT NULL AUTO_INCREMENT,
  no_control       VARCHAR(14)  NOT NULL,
  id_libro         INT UNSIGNED NOT NULL,
  fecha_prestamo   DATE NOT NULL,
  fecha_devolucion DATE NULL,
  PRIMARY KEY (id_prestamo),
  CONSTRAINT fk_prestamo_alumno FOREIGN KEY (no_control)
    REFERENCES alumno (no_control),
  CONSTRAINT fk_prestamo_libro FOREIGN KEY (id_libro)
    REFERENCES libro (id_libro)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO alumno (no_control, nombre, apellidos, grupo) VALUES
  ('23324087000101', 'Ana',    'Hernández Cruz',    '4AV'),
  ('23324087000102', 'Luis',   'Martínez Reyes',    '4AV'),
  ('23324087000103', 'Sofía',  'Ramírez Santos',    '4AV'),
  ('23324087000104', 'Jorge',  'Bautista Ramírez',  '4BV'),
  ('23324087000105', 'Karla',  'Morales Peña',      '6AV'),
  ('23324087000106', 'Iván',   'Reyes Castillo',    '6AV'),
  ('23324087000107', 'Daniela','Cruz Ibáñez',       '2AV'),
  ('23324087000108', 'Mario',  'Aguilar Medina',    '2AV');

INSERT INTO libro (titulo, autor, anio, ejemplares) VALUES
  ('Pedro Páramo', 'Juan Rulfo', 1955, 4),
  ('El principito', 'Antoine de Saint-Exupéry', 1943, 5),
  ('Cien años de soledad', 'Gabriel García Márquez', 1967, 3),
  ('Aura', 'Carlos Fuentes', 1962, 2),
  ('Balún Canán', 'Rosario Castellanos', 1957, 2),
  ('Como agua para chocolate', 'Laura Esquivel', 1989, 3),
  ('Las batallas en el desierto', 'José Emilio Pacheco', 1981, 4),
  ('El llano en llamas', 'Juan Rulfo', 1953, 3);

INSERT INTO prestamo (no_control, id_libro, fecha_prestamo, fecha_devolucion) VALUES
  ('23324087000101', 1, '2027-02-01', '2027-02-08'),
  ('23324087000101', 2, '2027-02-02', NULL),
  ('23324087000102', 3, '2027-02-02', '2027-02-10'),
  ('23324087000104', 4, '2027-02-03', NULL),
  ('23324087000105', 7, '2027-02-03', '2027-02-09'),
  ('23324087000106', 8, '2027-02-04', NULL),
  ('23324087000103', 1, '2027-02-08', '2027-02-12'),
  ('23324087000107', 5, '2027-02-09', NULL),
  ('23324087000101', 6, '2027-02-10', NULL),
  ('23324087000108', 2, '2027-02-11', '2027-02-15');
