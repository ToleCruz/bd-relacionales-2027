-- ============================================================
-- indices_semana9.sql · Experimento de índices de la Semana 9
-- 4AV · Módulo III · Submódulo 1 - Implementa Base de Datos
-- Relacionales en un sistema de información · CBTis No. 187
-- M.T.I. Félix Tolentino Cruz
-- Crea la base indices_s9 con 300,000 registros ficticios.
-- No toca biblioteca_4av, biblioteca_s8 ni el proyecto del PAEC.
-- Tarda unos segundos, según el equipo.
-- ============================================================
SET NAMES utf8mb4;
DROP DATABASE IF EXISTS indices_s9;
CREATE DATABASE indices_s9
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE indices_s9;

CREATE TABLE visita (
  id_visita INT UNSIGNED NOT NULL AUTO_INCREMENT,
  folio     VARCHAR(12)  NOT NULL,
  fecha     DATE         NOT NULL,
  area      VARCHAR(30)  NOT NULL,
  PRIMARY KEY (id_visita)
) ENGINE=InnoDB;

-- seq_1_to_300000 es una tabla virtual de MariaDB con los números del 1 al 300000
INSERT INTO visita (folio, fecha, area)
SELECT CONCAT('V', LPAD(seq, 7, '0')),
       DATE_ADD('2024-01-01', INTERVAL seq MOD 1000 DAY),
       ELT(1 + seq MOD 4, 'Biblioteca', 'Laboratorio', 'Dirección', 'Cafetería')
FROM seq_1_to_300000;

SELECT COUNT(*) AS registros FROM visita;
