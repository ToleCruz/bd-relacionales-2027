-- ============================================================
-- biblioteca_semana8.sql · Base de práctica de la Semana 8
-- 4AV · Módulo III · Submódulo 1 - Implementa Base de Datos
-- Relacionales en un sistema de información · CBTis No. 187
-- M.T.I. Félix Tolentino Cruz
-- Se crea en una base aparte (biblioteca_s8) para no tocar
-- biblioteca_4av ni el proyecto del PAEC.
-- Los alumnos, correos y números de control son ficticios.
-- ============================================================
SET NAMES utf8mb4;
DROP DATABASE IF EXISTS biblioteca_s8;
CREATE DATABASE biblioteca_s8
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE biblioteca_s8;

CREATE TABLE categoria (
  id_categoria INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre       VARCHAR(50)  NOT NULL UNIQUE,
  PRIMARY KEY (id_categoria)
) ENGINE=InnoDB;

CREATE TABLE libro (
  id_libro     INT UNSIGNED NOT NULL AUTO_INCREMENT,
  titulo       VARCHAR(150) NOT NULL,
  autor        VARCHAR(100) NOT NULL,
  anio         SMALLINT     NOT NULL,
  ejemplares   TINYINT UNSIGNED NOT NULL DEFAULT 1,
  id_categoria INT UNSIGNED NULL,
  PRIMARY KEY (id_libro),
  CONSTRAINT fk_libro_categoria FOREIGN KEY (id_categoria)
    REFERENCES categoria (id_categoria)
) ENGINE=InnoDB;

CREATE TABLE alumno (
  no_control VARCHAR(14)  NOT NULL,
  nombre     VARCHAR(100) NOT NULL,
  grupo      VARCHAR(5)   NOT NULL,
  correo     VARCHAR(100) NULL,
  PRIMARY KEY (no_control)
) ENGINE=InnoDB;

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
) ENGINE=InnoDB;

INSERT INTO categoria (nombre) VALUES
  ('Novela'), ('Cuento'), ('Poesía'), ('Ensayo'), ('Crónica');

INSERT INTO libro (titulo, autor, anio, ejemplares, id_categoria) VALUES
  ('Pedro Páramo', 'Juan Rulfo', 1955, 4, 1),
  ('Aura', 'Carlos Fuentes', 1962, 3, 1),
  ('Balún Canán', 'Rosario Castellanos', 1957, 2, 1),
  ('Como agua para chocolate', 'Laura Esquivel', 1989, 3, 1),
  ('Las batallas en el desierto', 'José Emilio Pacheco', 1981, 5, 1),
  ('El llano en llamas', 'Juan Rulfo', 1953, 4, 2),
  ('Confabulario', 'Juan José Arreola', 1952, 1, 2),
  ('Piedra de sol', 'Octavio Paz', 1957, 1, 3),
  ('Muerte sin fin', 'José Gorostiza', 1939, 1, 3),
  ('El laberinto de la soledad', 'Octavio Paz', 1950, 3, 4),
  ('Visión de Anáhuac', 'Alfonso Reyes', 1917, 1, 4),
  ('La noche de Tlatelolco', 'Elena Poniatowska', 1971, 2, 5),
  ('Entrada libre', 'Carlos Monsiváis', 1987, 1, 5),
  ('El luto humano', 'José Revueltas', 1943, 2, NULL);

INSERT INTO alumno (no_control, nombre, grupo, correo) VALUES
  ('25000000000001', 'Ana Hernández',  '4AV', 'ana@ejemplo.mx'),
  ('25000000000002', 'Luis Martínez',  '4AV', 'luis@ejemplo.mx'),
  ('25000000000003', 'Sofía Ramírez',  '4AV', NULL),
  ('25000000000004', 'Diego Santos',   '4AV', 'diego@ejemplo.mx'),
  ('24000000000005', 'Karla Morales',  '6AV', 'karla@ejemplo.mx'),
  ('24000000000006', 'Iván Reyes',     '6AV', NULL),
  ('24000000000007', 'Daniela Cruz',   '6AV', 'daniela@ejemplo.mx'),
  ('26000000000008', 'Mario Aguilar',  '2AV', 'mario@ejemplo.mx');

INSERT INTO prestamo (no_control, id_libro, fecha_prestamo, fecha_devolucion) VALUES
  ('25000000000001', 1,  '2027-02-08', '2027-02-15'),
  ('25000000000002', 5,  '2027-02-09', '2027-02-12'),
  ('24000000000005', 1,  '2027-02-10', '2027-02-24'),
  ('25000000000001', 6,  '2027-02-16', '2027-02-22'),
  ('26000000000008', 4,  '2027-02-17', NULL),
  ('24000000000007', 10, '2027-02-18', '2027-03-01'),
  ('25000000000003', 5,  '2027-02-23', '2027-03-02'),
  ('25000000000004', 2,  '2027-02-24', NULL),
  ('24000000000006', 12, '2027-03-01', '2027-03-08'),
  ('25000000000001', 2,  '2027-03-02', '2027-03-09'),
  ('25000000000002', 1,  '2027-03-03', NULL),
  ('24000000000005', 5,  '2027-03-04', '2027-03-10'),
  ('25000000000001', 3,  '2027-03-10', NULL),
  ('24000000000007', 6,  '2027-03-11', '2027-03-18'),
  ('25000000000003', 1,  '2027-03-12', '2027-03-19'),
  ('26000000000008', 5,  '2027-03-16', NULL);
