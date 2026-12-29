-- Clubes con sus canchas y detalle (selector de canchas)
--
-- * club: nuevas columnas foto_url, direccion, precio_hora_desde, costo_invitado y datos_referenciales.
-- * cancha_info (tabla nueva): une cada cancha (fila de maestro) con su club, sede, numero y deporte.
-- * sp_club_listar_con_canchas (nuevo): clubes con su cantidad de canchas; el club del usuario va primero.
-- * sp_club_canchas (nuevo): las canchas de un club.
--
-- ATENCION: incluye DATOS DE EJEMPLO (fotos, precios) marcados como referenciales. Solo para staging.
--
-- Ejecutar DESPUES de canchas_reales, parche_clubes y parche_deportes. Se puede ejecutar mas de una vez.

USE AvoSportsDB_Staging;

SET @existe = (SELECT COUNT(*) FROM information_schema.columns
               WHERE table_schema = DATABASE() AND table_name = 'club' AND column_name = 'foto_url');
SET @ddl = IF(@existe = 0, 'ALTER TABLE club ADD COLUMN foto_url varchar(1500) NULL', 'SELECT 1');
PREPARE ddl_stmt FROM @ddl;
EXECUTE ddl_stmt;
DEALLOCATE PREPARE ddl_stmt;

SET @existe = (SELECT COUNT(*) FROM information_schema.columns
               WHERE table_schema = DATABASE() AND table_name = 'club' AND column_name = 'direccion');
SET @ddl = IF(@existe = 0, 'ALTER TABLE club ADD COLUMN direccion varchar(300) NULL', 'SELECT 1');
PREPARE ddl_stmt FROM @ddl;
EXECUTE ddl_stmt;
DEALLOCATE PREPARE ddl_stmt;

SET @existe = (SELECT COUNT(*) FROM information_schema.columns
               WHERE table_schema = DATABASE() AND table_name = 'club' AND column_name = 'precio_hora_desde');
SET @ddl = IF(@existe = 0, 'ALTER TABLE club ADD COLUMN precio_hora_desde decimal(8,2) NULL', 'SELECT 1');
PREPARE ddl_stmt FROM @ddl;
EXECUTE ddl_stmt;
DEALLOCATE PREPARE ddl_stmt;

SET @existe = (SELECT COUNT(*) FROM information_schema.columns
               WHERE table_schema = DATABASE() AND table_name = 'club' AND column_name = 'costo_invitado');
SET @ddl = IF(@existe = 0, 'ALTER TABLE club ADD COLUMN costo_invitado decimal(8,2) NULL', 'SELECT 1');
PREPARE ddl_stmt FROM @ddl;
EXECUTE ddl_stmt;
DEALLOCATE PREPARE ddl_stmt;

SET @existe = (SELECT COUNT(*) FROM information_schema.columns
               WHERE table_schema = DATABASE() AND table_name = 'club' AND column_name = 'datos_referenciales');
SET @ddl = IF(@existe = 0, 'ALTER TABLE club ADD COLUMN datos_referenciales tinyint(1) NOT NULL DEFAULT 0', 'SELECT 1');
PREPARE ddl_stmt FROM @ddl;
EXECUTE ddl_stmt;
DEALLOCATE PREPARE ddl_stmt;

CREATE TABLE IF NOT EXISTS `cancha_info` (
  `id_maestro` int unsigned NOT NULL,
  `id_club` int unsigned NOT NULL,
  `sede` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `numero` int NOT NULL DEFAULT '1',
  `id_deporte` int unsigned NOT NULL,
  `superficie` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `techada` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`id_maestro`),
  KEY `idx_ci_club` (`id_club`,`id_deporte`),
  KEY `fk_ci_deporte` (`id_deporte`),
  CONSTRAINT `fk_ci_maestro` FOREIGN KEY (`id_maestro`) REFERENCES `maestro` (`id_maestro`),
  CONSTRAINT `fk_ci_club` FOREIGN KEY (`id_club`) REFERENCES `club` (`id_club`),
  CONSTRAINT `fk_ci_deporte` FOREIGN KEY (`id_deporte`) REFERENCES `maestro` (`id_maestro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Cada cancha con su club, sede, numero y deporte (Fronton)
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chorrillos', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Regatas Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chorrillos', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Regatas Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chorrillos', 3, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Regatas Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_3';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chorrillos', 4, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Regatas Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_4';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chorrillos', 5, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Regatas Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_5';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chorrillos', 6, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Regatas Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_6';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chorrillos', 7, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Regatas Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_7';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chorrillos', 8, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Regatas Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_8';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chorrillos', 9, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Regatas Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_9';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chorrillos', 10, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Regatas Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_10';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chorrillos', 11, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Regatas Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_11';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chorrillos', 12, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Regatas Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_12';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Rinconada Country Club' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Rinconada Country Club' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 3, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Rinconada Country Club' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_3';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 4, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Rinconada Country Club' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_4';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 5, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Rinconada Country Club' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_5';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 6, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Rinconada Country Club' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_6';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 7, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Rinconada Country Club' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_7';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 8, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Rinconada Country Club' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_8';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Villa Chorrillos', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club de Villa' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Villa Chorrillos', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club de Villa' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Villa Chorrillos', 3, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club de Villa' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_3';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Villa Chorrillos', 4, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club de Villa' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_4';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Villa Chorrillos', 5, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club de Villa' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_5';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Villa Chorrillos', 6, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club de Villa' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_6';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Villa Chorrillos', 7, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club de Villa' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_7';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Villa Chosica', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club de Villa' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHOSICA_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Villa Chosica', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club de Villa' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHOSICA_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Villa Chosica', 3, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club de Villa' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHOSICA_LIMA_Y_CALLAO_3';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Villa Chosica', 4, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club de Villa' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHOSICA_LIMA_Y_CALLAO_4';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club La Planicie' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_LA_PLANICIE_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club La Planicie' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_LA_PLANICIE_CENTRAL_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 3, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club La Planicie' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_LA_PLANICIE_CENTRAL_LIMA_Y_CALLAO_3';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Tennis Las Terrazas Miraflores' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_TENNIS_LAS_TERRAZAS_MIRAFLORES_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Tennis Las Terrazas Miraflores' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_TENNIS_LAS_TERRAZAS_MIRAFLORES_CENTRAL_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Playa', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Tennis Las Terrazas Miraflores' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_TENNIS_LAS_TERRAZAS_MIRAFLORES_PLAYA_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Playa', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Tennis Las Terrazas Miraflores' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_TENNIS_LAS_TERRAZAS_MIRAFLORES_PLAYA_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Civil Centro Cultural Deportivo Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Civil Centro Cultural Deportivo Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 3, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Civil Centro Cultural Deportivo Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_3';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 4, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Civil Centro Cultural Deportivo Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_4';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 5, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Civil Centro Cultural Deportivo Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_5';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 6, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Civil Centro Cultural Deportivo Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_6';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 7, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Civil Centro Cultural Deportivo Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_7';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 8, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Civil Centro Cultural Deportivo Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_8';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Club Aviación de Paleta Frontón' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_CLUB_AVIACION_DE_PALETA_FRONTON_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Club La Arboleda' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_CLUB_LA_ARBOLEDA_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Country Club El Bosque' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_COUNTRY_CLUB_EL_BOSQUE_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chaclacayo', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Cultural y Deporte de Alfonso Cobian' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_CULTURAL_Y_DEPORTE_DE_ALFONSO_COBIAN_CHACLACAYO_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Deportiva Cultural Kusi' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_DEPORTIVA_CULTURAL_KUSI_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Deportiva Militar del Perú (ADEMIL Perú)' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_DEPORTIVA_MILITAR_DEL_PERU_ADEMIL_PERU_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Paleta Frontón Guardia Civil' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_PALETA_FRONTON_GUARDIA_CIVIL_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'San Isidro', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Real Club de Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_SAN_ISIDRO_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'San Isidro', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Real Club de Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_SAN_ISIDRO_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'San Isidro', 3, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Real Club de Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_SAN_ISIDRO_LIMA_Y_CALLAO_3';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'San Isidro', 4, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Real Club de Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_SAN_ISIDRO_LIMA_Y_CALLAO_4';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Playa', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Real Club de Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_PLAYA_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Playa', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Real Club de Lima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_PLAYA_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Barranco Tennis Club' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_BARRANCO_TENNIS_CLUB_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'San Borja', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Centro Naval del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'San Borja', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Centro Naval del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'San Borja', 3, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Centro Naval del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_3';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'San Borja', 4, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Centro Naval del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_4';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'San Borja', 5, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Centro Naval del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_5';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'San Borja', 6, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Centro Naval del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_6';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Pueblo Libre', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Circolo Sportivo Italiano' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CIRCOLO_SPORTIVO_ITALIANO_PUEBLO_LIBRE_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Pueblo Libre', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Circolo Sportivo Italiano' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CIRCOLO_SPORTIVO_ITALIANO_PUEBLO_LIBRE_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Paleta Frontón Chorrillos' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_PALETA_FRONTON_CHORRILLOS_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Paleta Frontón La Heroica' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_PALETA_FRONTON_LA_HEROICA_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Paleta Frontón Puerta Verde' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_PALETA_FRONTON_PUERTA_VERDE_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club de Paleta Frontón Rosa Toro' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DE_PALETA_FRONTON_ROSA_TORO_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Deportivo Real Covima' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_DEPORTIVO_REAL_COVIMA_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Frontón ADEPA' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_FRONTON_ADEPA_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Frontón Villa María' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_FRONTON_VILLA_MARIA_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Germania' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_GERMANIA_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Germania' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_GERMANIA_CENTRAL_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 3, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Germania' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_GERMANIA_CENTRAL_LIMA_Y_CALLAO_3';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 4, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Germania' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_GERMANIA_CENTRAL_LIMA_Y_CALLAO_4';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Lobo de Mar' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_LOBO_DE_MAR_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Petroperú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_PETROPERU_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Regatas Unión' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_REGATAS_UNION_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Social y Deportes Punta Negra' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_SOCIAL_Y_DEPORTES_PUNTA_NEGRA_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Social y Deportes Punta Negra' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_SOCIAL_Y_DEPORTES_PUNTA_NEGRA_CENTRAL_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Waikiki' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_CLUB_WAIKIKI_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Cooperativa de Servicios Especiales Tambo de Monterrico' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_COOPERATIVA_DE_SERVICIOS_ESPECIALES_TAMBO_DE_MONTERRICO_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Frontón Country Club Balneario Santa Rosa' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_FRONTON_COUNTRY_CLUB_BALNEARIO_SANTA_ROSA_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Surco', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Jockey Club del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Surco', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Jockey Club del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Surco', 3, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Jockey Club del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_3';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Surco', 4, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Jockey Club del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_4';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Surco', 5, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Jockey Club del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_5';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Surco', 6, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Jockey Club del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_6';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Surco', 7, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Jockey Club del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_7';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Surco', 8, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Jockey Club del Perú' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_8';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Lima Cricket & Football Club' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_LIMA_CRICKET_FOOTBALL_CLUB_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Lima Cricket & Football Club' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_LIMA_CRICKET_FOOTBALL_CLUB_CENTRAL_LIMA_Y_CALLAO_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Central', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Sociedad de Tiro Almirante Miguel Grau Bellavista N° 2' AND c.departamento = 'Lima y Callao'
WHERE m.codigo = 'CANCHA_SOCIEDAD_DE_TIRO_ALMIRANTE_MIGUEL_GRAU_BELLAVISTA_N_2_CENTRAL_LIMA_Y_CALLAO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Arequipa', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Internacional Arequipa' AND c.departamento = 'Arequipa'
WHERE m.codigo = 'CANCHA_CLUB_INTERNACIONAL_AREQUIPA_AREQUIPA_AREQUIPA_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Arequipa', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Internacional Arequipa' AND c.departamento = 'Arequipa'
WHERE m.codigo = 'CANCHA_CLUB_INTERNACIONAL_AREQUIPA_AREQUIPA_AREQUIPA_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Arequipa', 3, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Internacional Arequipa' AND c.departamento = 'Arequipa'
WHERE m.codigo = 'CANCHA_CLUB_INTERNACIONAL_AREQUIPA_AREQUIPA_AREQUIPA_3';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Arequipa', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Sillar Arequipa' AND c.departamento = 'Arequipa'
WHERE m.codigo = 'CANCHA_CLUB_SILLAR_AREQUIPA_AREQUIPA_AREQUIPA_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Arequipa', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Club Hunter Frontón' AND c.departamento = 'Arequipa'
WHERE m.codigo = 'CANCHA_ASOCIACION_CLUB_HUNTER_FRONTON_AREQUIPA_AREQUIPA_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Arequipa', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Cayma' AND c.departamento = 'Arequipa'
WHERE m.codigo = 'CANCHA_CLUB_CAYMA_CLUB_QUINTA_TRISTAN_AREQUIPA_AREQUIPA_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Arequipa', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Quinta Tristán' AND c.departamento = 'Arequipa'
WHERE m.codigo = 'CANCHA_CLUB_QUINTA_TRISTAN_AREQUIPA_AREQUIPA_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Trujillo', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Golf y Country Club de Trujillo' AND c.departamento = 'La Libertad'
WHERE m.codigo = 'CANCHA_GOLF_Y_COUNTRY_CLUB_DE_TRUJILLO_TRUJILLO_LA_LIBERTAD_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Trujillo', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Deportivo de Paleta Frontón Virú' AND c.departamento = 'La Libertad'
WHERE m.codigo = 'CANCHA_CLUB_DEPORTIVO_DE_PALETA_FRONTON_VIRU_TRUJILLO_LA_LIBERTAD_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Piura', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Country Club de Piura' AND c.departamento = 'Piura'
WHERE m.codigo = 'CANCHA_ASOCIACION_COUNTRY_CLUB_DE_PIURA_PIURA_PIURA_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Piura', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Grau' AND c.departamento = 'Piura'
WHERE m.codigo = 'CANCHA_CLUB_GRAU_PIURA_PIURA_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Piura', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Grau' AND c.departamento = 'Piura'
WHERE m.codigo = 'CANCHA_CLUB_GRAU_PIURA_PIURA_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chiclayo', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Jockey Club de Chiclayo' AND c.departamento = 'Lambayeque'
WHERE m.codigo = 'CANCHA_JOCKEY_CLUB_DE_CHICLAYO_CHICLAYO_LAMBAYEQUE_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chiclayo', 2, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Jockey Club de Chiclayo' AND c.departamento = 'Lambayeque'
WHERE m.codigo = 'CANCHA_JOCKEY_CLUB_DE_CHICLAYO_CHICLAYO_LAMBAYEQUE_2';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Cusco', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Internacional Cusco' AND c.departamento = 'Cusco'
WHERE m.codigo = 'CANCHA_CLUB_INTERNACIONAL_CUSCO_CUSCO_CUSCO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Cusco', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Deportivo Imperial' AND c.departamento = 'Cusco'
WHERE m.codigo = 'CANCHA_CLUB_DEPORTIVO_IMPERIAL_CUSCO_CUSCO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Cusco', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Cardinals Club Quillabamba' AND c.departamento = 'Cusco'
WHERE m.codigo = 'CANCHA_CARDINALS_CLUB_QUILLABAMBA_CUSCO_CUSCO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Puno', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Ciudad del Lago' AND c.departamento = 'Puno'
WHERE m.codigo = 'CANCHA_CLUB_CIUDAD_DEL_LAGO_PUNO_PUNO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Puno', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Deportivo Paleta Frontón Juliaca' AND c.departamento = 'Puno'
WHERE m.codigo = 'CANCHA_CLUB_DEPORTIVO_PALETA_FRONTON_JULIACA_PUNO_PUNO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Huacho', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Huacho Paleta Frontón' AND c.departamento = 'Huacho'
WHERE m.codigo = 'CANCHA_CLUB_HUACHO_PALETA_FRONTON_HUACHO_HUACHO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Chincha', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Deportivo Sagitario Chincha' AND c.departamento = 'Chincha'
WHERE m.codigo = 'CANCHA_CLUB_DEPORTIVO_SAGITARIO_CHINCHA_CHINCHA_CHINCHA_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Ilo', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Club Paleta Frontón Ilo' AND c.departamento = 'Ilo'
WHERE m.codigo = 'CANCHA_ASOCIACION_CLUB_PALETA_FRONTON_ILO_ILO_ILO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Moquegua', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Deportiva de Paleta Frontón Moquegua' AND c.departamento = 'Moquegua'
WHERE m.codigo = 'CANCHA_ASOCIACION_DEPORTIVA_DE_PALETA_FRONTON_MOQUEGUA_MOQUEGUA_MOQUEGUA_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Tumbes', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Paleta Frontón Tumbes' AND c.departamento = 'Tumbes'
WHERE m.codigo = 'CANCHA_PALETA_FRONTON_TUMBES_TUMBES_TUMBES_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Centro', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Country Club Los Huancas' AND c.departamento = 'Centro'
WHERE m.codigo = 'CANCHA_COUNTRY_CLUB_LOS_HUANCAS_CENTRO_CENTRO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Huanuco', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Club Lawn Tennis y Ajedrez' AND c.departamento = 'Huanuco'
WHERE m.codigo = 'CANCHA_CLUB_LAWN_TENNIS_Y_AJEDREZ_HUANUCO_HUANUCO_1';
INSERT IGNORE INTO cancha_info (id_maestro, id_club, sede, numero, id_deporte)
SELECT m.id_maestro, c.id_club, 'Ucayali', 1, (SELECT id_maestro FROM maestro WHERE codigo = 'DEPORTE_FRONTON')
FROM maestro m INNER JOIN club c ON c.nombre = 'Asociación Deportiva de Paleta Frontón' AND c.departamento = 'Ucayali'
WHERE m.codigo = 'CANCHA_ASOCIACION_DEPORTIVA_DE_PALETA_FRONTON_UCAYALI_UCAYALI_1';

-- DATOS DE EJEMPLO (referenciales): precios y fotos estimados, no son datos reales
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_1.jpg', precio_hora_desde = 40, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Club de Regatas Lima' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_2.jpg', precio_hora_desde = 50, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Rinconada Country Club' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_3.jpg', precio_hora_desde = 60, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Country Club de Villa' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?w=600&q=80', precio_hora_desde = 70, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Country Club La Planicie' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1554068865-24cecd4e34b8?w=600&q=80', precio_hora_desde = 80, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Club Tennis Las Terrazas Miraflores' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1595435934249-5df7ed86e1c0?w=600&q=80', precio_hora_desde = 40, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Asociación Civil Centro Cultural Deportivo Lima' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1531315630201-bb15abeb1653?w=600&q=80', precio_hora_desde = 50, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Asociación Club Aviación de Paleta Frontón' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1576610616656-d3aa5d1f4534?w=600&q=80', precio_hora_desde = 60, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Asociación Club La Arboleda' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1622163642998-1ea32b0bbc67?w=600&q=80', precio_hora_desde = 70, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Asociación Country Club El Bosque' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_1.jpg', precio_hora_desde = 80, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Asociación Cultural y Deporte de Alfonso Cobian' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_2.jpg', precio_hora_desde = 40, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Asociación Deportiva Cultural Kusi' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_3.jpg', precio_hora_desde = 50, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Asociación Deportiva Militar del Perú (ADEMIL Perú)' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?w=600&q=80', precio_hora_desde = 60, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Asociación Paleta Frontón Guardia Civil' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1554068865-24cecd4e34b8?w=600&q=80', precio_hora_desde = 70, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Asociación Real Club de Lima' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1595435934249-5df7ed86e1c0?w=600&q=80', precio_hora_desde = 80, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Barranco Tennis Club' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1531315630201-bb15abeb1653?w=600&q=80', precio_hora_desde = 40, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Centro Naval del Perú' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1576610616656-d3aa5d1f4534?w=600&q=80', precio_hora_desde = 50, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Circolo Sportivo Italiano' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1622163642998-1ea32b0bbc67?w=600&q=80', precio_hora_desde = 60, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Club de Paleta Frontón Chorrillos' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_1.jpg', precio_hora_desde = 70, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Club de Paleta Frontón La Heroica' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_2.jpg', precio_hora_desde = 80, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Club de Paleta Frontón Puerta Verde' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_3.jpg', precio_hora_desde = 40, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Club de Paleta Frontón Rosa Toro' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?w=600&q=80', precio_hora_desde = 50, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Club Deportivo Real Covima' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1554068865-24cecd4e34b8?w=600&q=80', precio_hora_desde = 60, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Club Frontón ADEPA' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1595435934249-5df7ed86e1c0?w=600&q=80', precio_hora_desde = 70, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Club Frontón Villa María' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1531315630201-bb15abeb1653?w=600&q=80', precio_hora_desde = 80, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Club Germania' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1576610616656-d3aa5d1f4534?w=600&q=80', precio_hora_desde = 40, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Club Lobo de Mar' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1622163642998-1ea32b0bbc67?w=600&q=80', precio_hora_desde = 50, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Club Petroperú' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_1.jpg', precio_hora_desde = 60, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Club Regatas Unión' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_2.jpg', precio_hora_desde = 70, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Club Social y Deportes Punta Negra' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_3.jpg', precio_hora_desde = 80, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Club Waikiki' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?w=600&q=80', precio_hora_desde = 40, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Cooperativa de Servicios Especiales Tambo de Monterrico' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1554068865-24cecd4e34b8?w=600&q=80', precio_hora_desde = 50, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Frontón Country Club Balneario Santa Rosa' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1595435934249-5df7ed86e1c0?w=600&q=80', precio_hora_desde = 60, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Jockey Club del Perú' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1531315630201-bb15abeb1653?w=600&q=80', precio_hora_desde = 70, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Lima Cricket & Football Club' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1576610616656-d3aa5d1f4534?w=600&q=80', precio_hora_desde = 80, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Sociedad de Tiro Almirante Miguel Grau Bellavista N° 2' AND departamento = 'Lima y Callao';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1622163642998-1ea32b0bbc67?w=600&q=80', precio_hora_desde = 40, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Club Internacional Arequipa' AND departamento = 'Arequipa';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_1.jpg', precio_hora_desde = 25, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Club Sillar Arequipa' AND departamento = 'Arequipa';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_2.jpg', precio_hora_desde = 30, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Asociación Club Hunter Frontón' AND departamento = 'Arequipa';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_3.jpg', precio_hora_desde = 35, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Club Cayma' AND departamento = 'Arequipa';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?w=600&q=80', precio_hora_desde = 40, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Club Quinta Tristán' AND departamento = 'Arequipa';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1554068865-24cecd4e34b8?w=600&q=80', precio_hora_desde = 25, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Golf y Country Club de Trujillo' AND departamento = 'La Libertad';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1595435934249-5df7ed86e1c0?w=600&q=80', precio_hora_desde = 30, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Club Deportivo de Paleta Frontón Virú' AND departamento = 'La Libertad';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1531315630201-bb15abeb1653?w=600&q=80', precio_hora_desde = 35, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Asociación Country Club de Piura' AND departamento = 'Piura';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1576610616656-d3aa5d1f4534?w=600&q=80', precio_hora_desde = 40, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Club Grau' AND departamento = 'Piura';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1622163642998-1ea32b0bbc67?w=600&q=80', precio_hora_desde = 25, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Jockey Club de Chiclayo' AND departamento = 'Lambayeque';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_1.jpg', precio_hora_desde = 30, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Club Internacional Cusco' AND departamento = 'Cusco';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_2.jpg', precio_hora_desde = 35, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Club Deportivo Imperial' AND departamento = 'Cusco';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_3.jpg', precio_hora_desde = 40, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Cardinals Club Quillabamba' AND departamento = 'Cusco';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?w=600&q=80', precio_hora_desde = 25, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Club Ciudad del Lago' AND departamento = 'Puno';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1554068865-24cecd4e34b8?w=600&q=80', precio_hora_desde = 30, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Club Deportivo Paleta Frontón Juliaca' AND departamento = 'Puno';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1595435934249-5df7ed86e1c0?w=600&q=80', precio_hora_desde = 35, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Club Huacho Paleta Frontón' AND departamento = 'Huacho';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1531315630201-bb15abeb1653?w=600&q=80', precio_hora_desde = 40, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Club Deportivo Sagitario Chincha' AND departamento = 'Chincha';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1576610616656-d3aa5d1f4534?w=600&q=80', precio_hora_desde = 25, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Asociación Club Paleta Frontón Ilo' AND departamento = 'Ilo';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1622163642998-1ea32b0bbc67?w=600&q=80', precio_hora_desde = 30, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Asociación Deportiva de Paleta Frontón Moquegua' AND departamento = 'Moquegua';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_1.jpg', precio_hora_desde = 35, costo_invitado = 30, datos_referenciales = 1 WHERE nombre = 'Paleta Frontón Tumbes' AND departamento = 'Tumbes';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_2.jpg', precio_hora_desde = 40, costo_invitado = 35, datos_referenciales = 1 WHERE nombre = 'Country Club Los Huancas' AND departamento = 'Centro';
UPDATE club SET foto_url = 'https://res.cloudinary.com/tf4oxaty/image/upload/v1788295103/Cancha_3.jpg', precio_hora_desde = 25, costo_invitado = 20, datos_referenciales = 1 WHERE nombre = 'Club Lawn Tennis y Ajedrez' AND departamento = 'Huanuco';
UPDATE club SET foto_url = 'https://images.unsplash.com/photo-1622279457486-62dcc4a431d6?w=600&q=80', precio_hora_desde = 30, costo_invitado = 25, datos_referenciales = 1 WHERE nombre = 'Asociación Deportiva de Paleta Frontón' AND departamento = 'Ucayali';

-- La foto de cada cancha es la de su club
UPDATE maestro m INNER JOIN cancha_info ci ON ci.id_maestro = m.id_maestro
INNER JOIN club c ON c.id_club = ci.id_club
SET m.valor = c.foto_url WHERE c.datos_referenciales = 1;
UPDATE cancha_info SET superficie = 'Cemento', techada = (numero MOD 2);

DELIMITER $$

DROP PROCEDURE IF EXISTS `sp_club_listar_con_canchas`$$
CREATE PROCEDURE `sp_club_listar_con_canchas`(
    IN p_id_usuario INT UNSIGNED,
    IN p_id_deporte INT UNSIGNED       -- NULL = todos los deportes
)
BEGIN
    DECLARE v_mi_club INT UNSIGNED DEFAULT NULL;
    SELECT id_club INTO v_mi_club FROM usuario WHERE id_usuario = p_id_usuario;

    -- 'descripcion' repite el departamento para reutilizar el filtro de la app
    SELECT c.id_club, c.nombre, c.departamento, c.departamento AS descripcion,
           c.foto_url, c.direccion, c.precio_hora_desde, c.costo_invitado, c.datos_referenciales,
           COUNT(ci.id_maestro) AS total_canchas,
           GROUP_CONCAT(DISTINCT ci.sede ORDER BY ci.sede SEPARATOR ' | ') AS sedes,
           IF(c.id_club = v_mi_club, 1, 0) AS es_mi_club
    FROM club c
    INNER JOIN cancha_info ci ON ci.id_club = c.id_club
                              AND (p_id_deporte IS NULL OR ci.id_deporte = p_id_deporte)
    INNER JOIN maestro m ON m.id_maestro = ci.id_maestro AND m.estado = 1
    WHERE c.estado = 1
    GROUP BY c.id_club, c.nombre, c.departamento, c.foto_url, c.direccion,
             c.precio_hora_desde, c.costo_invitado, c.datos_referenciales
    ORDER BY es_mi_club DESC, c.departamento <> 'Lima y Callao', c.departamento, c.nombre;
END$$

DROP PROCEDURE IF EXISTS `sp_club_canchas`$$
CREATE PROCEDURE `sp_club_canchas`(
    IN p_id_club    INT UNSIGNED,
    IN p_id_deporte INT UNSIGNED       -- NULL = todos los deportes
)
BEGIN
    SELECT m.id_maestro AS id_cancha, m.id_maestro, m.nombre, m.valor AS foto_url,
           ci.sede, ci.numero, ci.superficie, ci.techada
    FROM cancha_info ci
    INNER JOIN maestro m ON m.id_maestro = ci.id_maestro AND m.estado = 1
    WHERE ci.id_club = p_id_club
      AND (p_id_deporte IS NULL OR ci.id_deporte = p_id_deporte)
    ORDER BY ci.sede, ci.numero;
END$$

DELIMITER ;

-- Verificacion: debe dar 125 canchas enlazadas a 58 clubes
SELECT COUNT(*) AS canchas_enlazadas, COUNT(DISTINCT id_club) AS clubes_con_canchas FROM cancha_info;
