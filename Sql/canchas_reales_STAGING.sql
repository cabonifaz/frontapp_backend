-- Canchas reales (reemplazan a las de prueba Miraflores, San Isidro y Surco)
--
-- * Cada fila es UNA cancha de un club: "Club · Sede · Cancha N" (la sede se omite si es "Central"
--   o igual a la ubicacion, y "Cancha N" se omite si el club tiene una sola).
-- * La ubicacion (departamento) va en 'descripcion'; la app la usa para filtrar.
-- * 'valor' (foto) y 'valor_numerico' (costo por invitado) quedan vacios, para llenarlos despues.
-- * Las 3 canchas de prueba se DESACTIVAN (no se borran): los partidos que ya las usan siguen
--   mostrando su nombre.
-- * Se puede ejecutar mas de una vez: no repite canchas que ya existen.
--
-- Ejecutar con Alt + X en DBeaver, comprobando la conexion. 125 canchas.

USE AvoSportsDB_Staging;
SET NAMES utf8mb4;

UPDATE maestro SET estado = 0, fecha_modificacion = NOW()
WHERE codigo IN ('CANCHA_MIRAFLORES', 'CANCHA_SAN_ISIDRO', 'CANCHA_SURCO');

INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_1', 'Club de Regatas Lima · Chorrillos · Cancha 1', 'Lima y Callao', 1, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_2', 'Club de Regatas Lima · Chorrillos · Cancha 2', 'Lima y Callao', 2, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_3', 'Club de Regatas Lima · Chorrillos · Cancha 3', 'Lima y Callao', 3, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_3');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_4', 'Club de Regatas Lima · Chorrillos · Cancha 4', 'Lima y Callao', 4, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_4');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_5', 'Club de Regatas Lima · Chorrillos · Cancha 5', 'Lima y Callao', 5, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_5');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_6', 'Club de Regatas Lima · Chorrillos · Cancha 6', 'Lima y Callao', 6, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_6');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_7', 'Club de Regatas Lima · Chorrillos · Cancha 7', 'Lima y Callao', 7, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_7');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_8', 'Club de Regatas Lima · Chorrillos · Cancha 8', 'Lima y Callao', 8, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_8');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_9', 'Club de Regatas Lima · Chorrillos · Cancha 9', 'Lima y Callao', 9, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_9');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_10', 'Club de Regatas Lima · Chorrillos · Cancha 10', 'Lima y Callao', 10, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_10');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_11', 'Club de Regatas Lima · Chorrillos · Cancha 11', 'Lima y Callao', 11, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_11');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_12', 'Club de Regatas Lima · Chorrillos · Cancha 12', 'Lima y Callao', 12, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_REGATAS_LIMA_CHORRILLOS_LIMA_Y_CALLAO_12');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_1', 'Rinconada Country Club · Cancha 1', 'Lima y Callao', 13, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_2', 'Rinconada Country Club · Cancha 2', 'Lima y Callao', 14, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_3', 'Rinconada Country Club · Cancha 3', 'Lima y Callao', 15, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_3');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_4', 'Rinconada Country Club · Cancha 4', 'Lima y Callao', 16, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_4');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_5', 'Rinconada Country Club · Cancha 5', 'Lima y Callao', 17, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_5');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_6', 'Rinconada Country Club · Cancha 6', 'Lima y Callao', 18, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_6');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_7', 'Rinconada Country Club · Cancha 7', 'Lima y Callao', 19, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_7');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_8', 'Rinconada Country Club · Cancha 8', 'Lima y Callao', 20, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_RINCONADA_COUNTRY_CLUB_CENTRAL_LIMA_Y_CALLAO_8');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_1', 'Country Club de Villa · Villa Chorrillos · Cancha 1', 'Lima y Callao', 21, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_2', 'Country Club de Villa · Villa Chorrillos · Cancha 2', 'Lima y Callao', 22, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_3', 'Country Club de Villa · Villa Chorrillos · Cancha 3', 'Lima y Callao', 23, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_3');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_4', 'Country Club de Villa · Villa Chorrillos · Cancha 4', 'Lima y Callao', 24, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_4');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_5', 'Country Club de Villa · Villa Chorrillos · Cancha 5', 'Lima y Callao', 25, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_5');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_6', 'Country Club de Villa · Villa Chorrillos · Cancha 6', 'Lima y Callao', 26, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_6');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_7', 'Country Club de Villa · Villa Chorrillos · Cancha 7', 'Lima y Callao', 27, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHORRILLOS_LIMA_Y_CALLAO_7');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHOSICA_LIMA_Y_CALLAO_1', 'Country Club de Villa · Villa Chosica · Cancha 1', 'Lima y Callao', 28, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHOSICA_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHOSICA_LIMA_Y_CALLAO_2', 'Country Club de Villa · Villa Chosica · Cancha 2', 'Lima y Callao', 29, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHOSICA_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHOSICA_LIMA_Y_CALLAO_3', 'Country Club de Villa · Villa Chosica · Cancha 3', 'Lima y Callao', 30, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHOSICA_LIMA_Y_CALLAO_3');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHOSICA_LIMA_Y_CALLAO_4', 'Country Club de Villa · Villa Chosica · Cancha 4', 'Lima y Callao', 31, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_DE_VILLA_VILLA_CHOSICA_LIMA_Y_CALLAO_4');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_LA_PLANICIE_CENTRAL_LIMA_Y_CALLAO_1', 'Country Club La Planicie · Cancha 1', 'Lima y Callao', 32, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_LA_PLANICIE_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_LA_PLANICIE_CENTRAL_LIMA_Y_CALLAO_2', 'Country Club La Planicie · Cancha 2', 'Lima y Callao', 33, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_LA_PLANICIE_CENTRAL_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_LA_PLANICIE_CENTRAL_LIMA_Y_CALLAO_3', 'Country Club La Planicie · Cancha 3', 'Lima y Callao', 34, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_LA_PLANICIE_CENTRAL_LIMA_Y_CALLAO_3');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_TENNIS_LAS_TERRAZAS_MIRAFLORES_CENTRAL_LIMA_Y_CALLAO_1', 'Club Tennis Las Terrazas Miraflores · Cancha 1', 'Lima y Callao', 35, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_TENNIS_LAS_TERRAZAS_MIRAFLORES_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_TENNIS_LAS_TERRAZAS_MIRAFLORES_CENTRAL_LIMA_Y_CALLAO_2', 'Club Tennis Las Terrazas Miraflores · Cancha 2', 'Lima y Callao', 36, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_TENNIS_LAS_TERRAZAS_MIRAFLORES_CENTRAL_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_TENNIS_LAS_TERRAZAS_MIRAFLORES_PLAYA_LIMA_Y_CALLAO_1', 'Club Tennis Las Terrazas Miraflores · Playa · Cancha 1', 'Lima y Callao', 37, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_TENNIS_LAS_TERRAZAS_MIRAFLORES_PLAYA_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_TENNIS_LAS_TERRAZAS_MIRAFLORES_PLAYA_LIMA_Y_CALLAO_2', 'Club Tennis Las Terrazas Miraflores · Playa · Cancha 2', 'Lima y Callao', 38, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_TENNIS_LAS_TERRAZAS_MIRAFLORES_PLAYA_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_1', 'Asociación Civil Centro Cultural Deportivo Lima · Cancha 1', 'Lima y Callao', 39, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_2', 'Asociación Civil Centro Cultural Deportivo Lima · Cancha 2', 'Lima y Callao', 40, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_3', 'Asociación Civil Centro Cultural Deportivo Lima · Cancha 3', 'Lima y Callao', 41, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_3');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_4', 'Asociación Civil Centro Cultural Deportivo Lima · Cancha 4', 'Lima y Callao', 42, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_4');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_5', 'Asociación Civil Centro Cultural Deportivo Lima · Cancha 5', 'Lima y Callao', 43, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_5');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_6', 'Asociación Civil Centro Cultural Deportivo Lima · Cancha 6', 'Lima y Callao', 44, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_6');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_7', 'Asociación Civil Centro Cultural Deportivo Lima · Cancha 7', 'Lima y Callao', 45, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_7');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_8', 'Asociación Civil Centro Cultural Deportivo Lima · Cancha 8', 'Lima y Callao', 46, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_CIVIL_CENTRO_CULTURAL_DEPORTIVO_LIMA_CENTRAL_LIMA_Y_CALLAO_8');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_CLUB_AVIACION_DE_PALETA_FRONTON_CENTRAL_LIMA_Y_CALLAO_1', 'Asociación Club Aviación de Paleta Frontón', 'Lima y Callao', 47, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_CLUB_AVIACION_DE_PALETA_FRONTON_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_CLUB_LA_ARBOLEDA_CENTRAL_LIMA_Y_CALLAO_1', 'Asociación Club La Arboleda', 'Lima y Callao', 48, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_CLUB_LA_ARBOLEDA_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_COUNTRY_CLUB_EL_BOSQUE_CENTRAL_LIMA_Y_CALLAO_1', 'Asociación Country Club El Bosque', 'Lima y Callao', 49, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_COUNTRY_CLUB_EL_BOSQUE_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_CULTURAL_Y_DEPORTE_DE_ALFONSO_COBIAN_CHACLACAYO_LIMA_Y_CALLAO_1', 'Asociación Cultural y Deporte de Alfonso Cobian · Chaclacayo', 'Lima y Callao', 50, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_CULTURAL_Y_DEPORTE_DE_ALFONSO_COBIAN_CHACLACAYO_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_DEPORTIVA_CULTURAL_KUSI_CENTRAL_LIMA_Y_CALLAO_1', 'Asociación Deportiva Cultural Kusi', 'Lima y Callao', 51, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_DEPORTIVA_CULTURAL_KUSI_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_DEPORTIVA_MILITAR_DEL_PERU_ADEMIL_PERU_CENTRAL_LIMA_Y_CALLAO_1', 'Asociación Deportiva Militar del Perú (ADEMIL Perú)', 'Lima y Callao', 52, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_DEPORTIVA_MILITAR_DEL_PERU_ADEMIL_PERU_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_PALETA_FRONTON_GUARDIA_CIVIL_CENTRAL_LIMA_Y_CALLAO_1', 'Asociación Paleta Frontón Guardia Civil', 'Lima y Callao', 53, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_PALETA_FRONTON_GUARDIA_CIVIL_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_SAN_ISIDRO_LIMA_Y_CALLAO_1', 'Asociación Real Club de Lima · San Isidro · Cancha 1', 'Lima y Callao', 54, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_SAN_ISIDRO_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_SAN_ISIDRO_LIMA_Y_CALLAO_2', 'Asociación Real Club de Lima · San Isidro · Cancha 2', 'Lima y Callao', 55, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_SAN_ISIDRO_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_SAN_ISIDRO_LIMA_Y_CALLAO_3', 'Asociación Real Club de Lima · San Isidro · Cancha 3', 'Lima y Callao', 56, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_SAN_ISIDRO_LIMA_Y_CALLAO_3');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_SAN_ISIDRO_LIMA_Y_CALLAO_4', 'Asociación Real Club de Lima · San Isidro · Cancha 4', 'Lima y Callao', 57, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_SAN_ISIDRO_LIMA_Y_CALLAO_4');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_PLAYA_LIMA_Y_CALLAO_1', 'Asociación Real Club de Lima · Playa · Cancha 1', 'Lima y Callao', 58, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_PLAYA_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_PLAYA_LIMA_Y_CALLAO_2', 'Asociación Real Club de Lima · Playa · Cancha 2', 'Lima y Callao', 59, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_REAL_CLUB_DE_LIMA_PLAYA_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_BARRANCO_TENNIS_CLUB_CENTRAL_LIMA_Y_CALLAO_1', 'Barranco Tennis Club', 'Lima y Callao', 60, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_BARRANCO_TENNIS_CLUB_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_1', 'Centro Naval del Perú · San Borja · Cancha 1', 'Lima y Callao', 61, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_2', 'Centro Naval del Perú · San Borja · Cancha 2', 'Lima y Callao', 62, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_3', 'Centro Naval del Perú · San Borja · Cancha 3', 'Lima y Callao', 63, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_3');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_4', 'Centro Naval del Perú · San Borja · Cancha 4', 'Lima y Callao', 64, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_4');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_5', 'Centro Naval del Perú · San Borja · Cancha 5', 'Lima y Callao', 65, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_5');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_6', 'Centro Naval del Perú · San Borja · Cancha 6', 'Lima y Callao', 66, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CENTRO_NAVAL_DEL_PERU_SAN_BORJA_LIMA_Y_CALLAO_6');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CIRCOLO_SPORTIVO_ITALIANO_PUEBLO_LIBRE_LIMA_Y_CALLAO_1', 'Circolo Sportivo Italiano · Pueblo Libre · Cancha 1', 'Lima y Callao', 67, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CIRCOLO_SPORTIVO_ITALIANO_PUEBLO_LIBRE_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CIRCOLO_SPORTIVO_ITALIANO_PUEBLO_LIBRE_LIMA_Y_CALLAO_2', 'Circolo Sportivo Italiano · Pueblo Libre · Cancha 2', 'Lima y Callao', 68, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CIRCOLO_SPORTIVO_ITALIANO_PUEBLO_LIBRE_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_PALETA_FRONTON_CHORRILLOS_CENTRAL_LIMA_Y_CALLAO_1', 'Club de Paleta Frontón Chorrillos', 'Lima y Callao', 69, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_PALETA_FRONTON_CHORRILLOS_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_PALETA_FRONTON_LA_HEROICA_CENTRAL_LIMA_Y_CALLAO_1', 'Club de Paleta Frontón La Heroica', 'Lima y Callao', 70, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_PALETA_FRONTON_LA_HEROICA_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_PALETA_FRONTON_PUERTA_VERDE_CENTRAL_LIMA_Y_CALLAO_1', 'Club de Paleta Frontón Puerta Verde', 'Lima y Callao', 71, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_PALETA_FRONTON_PUERTA_VERDE_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DE_PALETA_FRONTON_ROSA_TORO_CENTRAL_LIMA_Y_CALLAO_1', 'Club de Paleta Frontón Rosa Toro', 'Lima y Callao', 72, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DE_PALETA_FRONTON_ROSA_TORO_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DEPORTIVO_REAL_COVIMA_CENTRAL_LIMA_Y_CALLAO_1', 'Club Deportivo Real Covima', 'Lima y Callao', 73, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DEPORTIVO_REAL_COVIMA_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_FRONTON_ADEPA_CENTRAL_LIMA_Y_CALLAO_1', 'Club Frontón ADEPA', 'Lima y Callao', 74, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_FRONTON_ADEPA_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_FRONTON_VILLA_MARIA_CENTRAL_LIMA_Y_CALLAO_1', 'Club Frontón Villa María', 'Lima y Callao', 75, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_FRONTON_VILLA_MARIA_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_GERMANIA_CENTRAL_LIMA_Y_CALLAO_1', 'Club Germania · Cancha 1', 'Lima y Callao', 76, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_GERMANIA_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_GERMANIA_CENTRAL_LIMA_Y_CALLAO_2', 'Club Germania · Cancha 2', 'Lima y Callao', 77, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_GERMANIA_CENTRAL_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_GERMANIA_CENTRAL_LIMA_Y_CALLAO_3', 'Club Germania · Cancha 3', 'Lima y Callao', 78, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_GERMANIA_CENTRAL_LIMA_Y_CALLAO_3');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_GERMANIA_CENTRAL_LIMA_Y_CALLAO_4', 'Club Germania · Cancha 4', 'Lima y Callao', 79, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_GERMANIA_CENTRAL_LIMA_Y_CALLAO_4');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_LOBO_DE_MAR_CENTRAL_LIMA_Y_CALLAO_1', 'Club Lobo de Mar', 'Lima y Callao', 80, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_LOBO_DE_MAR_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_PETROPERU_CENTRAL_LIMA_Y_CALLAO_1', 'Club Petroperú', 'Lima y Callao', 81, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_PETROPERU_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_REGATAS_UNION_CENTRAL_LIMA_Y_CALLAO_1', 'Club Regatas Unión', 'Lima y Callao', 82, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_REGATAS_UNION_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_SOCIAL_Y_DEPORTES_PUNTA_NEGRA_CENTRAL_LIMA_Y_CALLAO_1', 'Club Social y Deportes Punta Negra · Cancha 1', 'Lima y Callao', 83, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_SOCIAL_Y_DEPORTES_PUNTA_NEGRA_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_SOCIAL_Y_DEPORTES_PUNTA_NEGRA_CENTRAL_LIMA_Y_CALLAO_2', 'Club Social y Deportes Punta Negra · Cancha 2', 'Lima y Callao', 84, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_SOCIAL_Y_DEPORTES_PUNTA_NEGRA_CENTRAL_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_WAIKIKI_CENTRAL_LIMA_Y_CALLAO_1', 'Club Waikiki', 'Lima y Callao', 85, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_WAIKIKI_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COOPERATIVA_DE_SERVICIOS_ESPECIALES_TAMBO_DE_MONTERRICO_CENTRAL_LIMA_Y_CALLAO_1', 'Cooperativa de Servicios Especiales Tambo de Monterrico', 'Lima y Callao', 86, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COOPERATIVA_DE_SERVICIOS_ESPECIALES_TAMBO_DE_MONTERRICO_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_FRONTON_COUNTRY_CLUB_BALNEARIO_SANTA_ROSA_CENTRAL_LIMA_Y_CALLAO_1', 'Frontón Country Club Balneario Santa Rosa', 'Lima y Callao', 87, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_FRONTON_COUNTRY_CLUB_BALNEARIO_SANTA_ROSA_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_1', 'Jockey Club del Perú · Surco · Cancha 1', 'Lima y Callao', 88, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_2', 'Jockey Club del Perú · Surco · Cancha 2', 'Lima y Callao', 89, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_3', 'Jockey Club del Perú · Surco · Cancha 3', 'Lima y Callao', 90, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_3');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_4', 'Jockey Club del Perú · Surco · Cancha 4', 'Lima y Callao', 91, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_4');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_5', 'Jockey Club del Perú · Surco · Cancha 5', 'Lima y Callao', 92, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_5');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_6', 'Jockey Club del Perú · Surco · Cancha 6', 'Lima y Callao', 93, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_6');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_7', 'Jockey Club del Perú · Surco · Cancha 7', 'Lima y Callao', 94, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_7');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_8', 'Jockey Club del Perú · Surco · Cancha 8', 'Lima y Callao', 95, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_JOCKEY_CLUB_DEL_PERU_SURCO_LIMA_Y_CALLAO_8');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_LIMA_CRICKET_FOOTBALL_CLUB_CENTRAL_LIMA_Y_CALLAO_1', 'Lima Cricket & Football Club · Cancha 1', 'Lima y Callao', 96, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_LIMA_CRICKET_FOOTBALL_CLUB_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_LIMA_CRICKET_FOOTBALL_CLUB_CENTRAL_LIMA_Y_CALLAO_2', 'Lima Cricket & Football Club · Cancha 2', 'Lima y Callao', 97, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_LIMA_CRICKET_FOOTBALL_CLUB_CENTRAL_LIMA_Y_CALLAO_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_SOCIEDAD_DE_TIRO_ALMIRANTE_MIGUEL_GRAU_BELLAVISTA_N_2_CENTRAL_LIMA_Y_CALLAO_1', 'Sociedad de Tiro Almirante Miguel Grau Bellavista N° 2', 'Lima y Callao', 98, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_SOCIEDAD_DE_TIRO_ALMIRANTE_MIGUEL_GRAU_BELLAVISTA_N_2_CENTRAL_LIMA_Y_CALLAO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_INTERNACIONAL_AREQUIPA_AREQUIPA_AREQUIPA_1', 'Club Internacional Arequipa · Cancha 1', 'Arequipa', 99, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_INTERNACIONAL_AREQUIPA_AREQUIPA_AREQUIPA_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_INTERNACIONAL_AREQUIPA_AREQUIPA_AREQUIPA_2', 'Club Internacional Arequipa · Cancha 2', 'Arequipa', 100, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_INTERNACIONAL_AREQUIPA_AREQUIPA_AREQUIPA_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_INTERNACIONAL_AREQUIPA_AREQUIPA_AREQUIPA_3', 'Club Internacional Arequipa · Cancha 3', 'Arequipa', 101, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_INTERNACIONAL_AREQUIPA_AREQUIPA_AREQUIPA_3');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_SILLAR_AREQUIPA_AREQUIPA_AREQUIPA_1', 'Club Sillar Arequipa', 'Arequipa', 102, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_SILLAR_AREQUIPA_AREQUIPA_AREQUIPA_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_CLUB_HUNTER_FRONTON_AREQUIPA_AREQUIPA_1', 'Asociación Club Hunter Frontón', 'Arequipa', 103, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_CLUB_HUNTER_FRONTON_AREQUIPA_AREQUIPA_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_CAYMA_CLUB_QUINTA_TRISTAN_AREQUIPA_AREQUIPA_1', 'Club Cayma, Club Quinta Tristán', 'Arequipa', 104, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_CAYMA_CLUB_QUINTA_TRISTAN_AREQUIPA_AREQUIPA_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_QUINTA_TRISTAN_AREQUIPA_AREQUIPA_1', 'Club Quinta Tristán', 'Arequipa', 105, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_QUINTA_TRISTAN_AREQUIPA_AREQUIPA_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_GOLF_Y_COUNTRY_CLUB_DE_TRUJILLO_TRUJILLO_LA_LIBERTAD_1', 'Golf y Country Club de Trujillo · Trujillo', 'La Libertad', 106, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_GOLF_Y_COUNTRY_CLUB_DE_TRUJILLO_TRUJILLO_LA_LIBERTAD_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DEPORTIVO_DE_PALETA_FRONTON_VIRU_TRUJILLO_LA_LIBERTAD_1', 'Club Deportivo de Paleta Frontón Virú · Trujillo', 'La Libertad', 107, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DEPORTIVO_DE_PALETA_FRONTON_VIRU_TRUJILLO_LA_LIBERTAD_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_COUNTRY_CLUB_DE_PIURA_PIURA_PIURA_1', 'Asociación Country Club de Piura', 'Piura', 108, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_COUNTRY_CLUB_DE_PIURA_PIURA_PIURA_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_GRAU_PIURA_PIURA_1', 'Club Grau · Cancha 1', 'Piura', 109, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_GRAU_PIURA_PIURA_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_GRAU_PIURA_PIURA_2', 'Club Grau · Cancha 2', 'Piura', 110, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_GRAU_PIURA_PIURA_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_JOCKEY_CLUB_DE_CHICLAYO_CHICLAYO_LAMBAYEQUE_1', 'Jockey Club de Chiclayo · Chiclayo · Cancha 1', 'Lambayeque', 111, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_JOCKEY_CLUB_DE_CHICLAYO_CHICLAYO_LAMBAYEQUE_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_JOCKEY_CLUB_DE_CHICLAYO_CHICLAYO_LAMBAYEQUE_2', 'Jockey Club de Chiclayo · Chiclayo · Cancha 2', 'Lambayeque', 112, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_JOCKEY_CLUB_DE_CHICLAYO_CHICLAYO_LAMBAYEQUE_2');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_INTERNACIONAL_CUSCO_CUSCO_CUSCO_1', 'Club Internacional Cusco', 'Cusco', 113, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_INTERNACIONAL_CUSCO_CUSCO_CUSCO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DEPORTIVO_IMPERIAL_CUSCO_CUSCO_1', 'Club Deportivo Imperial', 'Cusco', 114, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DEPORTIVO_IMPERIAL_CUSCO_CUSCO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CARDINALS_CLUB_QUILLABAMBA_CUSCO_CUSCO_1', 'Cardinals Club Quillabamba', 'Cusco', 115, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CARDINALS_CLUB_QUILLABAMBA_CUSCO_CUSCO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_CIUDAD_DEL_LAGO_PUNO_PUNO_1', 'Club Ciudad del Lago', 'Puno', 116, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_CIUDAD_DEL_LAGO_PUNO_PUNO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DEPORTIVO_PALETA_FRONTON_JULIACA_PUNO_PUNO_1', 'Club Deportivo Paleta Frontón Juliaca', 'Puno', 117, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DEPORTIVO_PALETA_FRONTON_JULIACA_PUNO_PUNO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_HUACHO_PALETA_FRONTON_HUACHO_HUACHO_1', 'Club Huacho Paleta Frontón', 'Huacho', 118, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_HUACHO_PALETA_FRONTON_HUACHO_HUACHO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_DEPORTIVO_SAGITARIO_CHINCHA_CHINCHA_CHINCHA_1', 'Club Deportivo Sagitario Chincha', 'Chincha', 119, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_DEPORTIVO_SAGITARIO_CHINCHA_CHINCHA_CHINCHA_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_CLUB_PALETA_FRONTON_ILO_ILO_ILO_1', 'Asociación Club Paleta Frontón Ilo', 'Ilo', 120, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_CLUB_PALETA_FRONTON_ILO_ILO_ILO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_DEPORTIVA_DE_PALETA_FRONTON_MOQUEGUA_MOQUEGUA_MOQUEGUA_1', 'Asociación Deportiva de Paleta Frontón Moquegua', 'Moquegua', 121, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_DEPORTIVA_DE_PALETA_FRONTON_MOQUEGUA_MOQUEGUA_MOQUEGUA_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_PALETA_FRONTON_TUMBES_TUMBES_TUMBES_1', 'Paleta Frontón Tumbes', 'Tumbes', 122, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_PALETA_FRONTON_TUMBES_TUMBES_TUMBES_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_COUNTRY_CLUB_LOS_HUANCAS_CENTRO_CENTRO_1', 'Country Club Los Huancas', 'Centro', 123, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_COUNTRY_CLUB_LOS_HUANCAS_CENTRO_CENTRO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_CLUB_LAWN_TENNIS_Y_AJEDREZ_HUANUCO_HUANUCO_1', 'Club Lawn Tennis y Ajedrez', 'Huanuco', 124, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_CLUB_LAWN_TENNIS_Y_AJEDREZ_HUANUCO_HUANUCO_1');
INSERT INTO maestro (id_maestro_padre, codigo, nombre, descripcion, orden, estado, fecha_creacion)
SELECT (SELECT id_maestro FROM maestro WHERE codigo = 'CAT_CANCHA'), 'CANCHA_ASOCIACION_DEPORTIVA_DE_PALETA_FRONTON_UCAYALI_UCAYALI_1', 'Asociación Deportiva de Paleta Frontón', 'Ucayali', 125, 1, NOW()
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM maestro WHERE codigo = 'CANCHA_ASOCIACION_DEPORTIVA_DE_PALETA_FRONTON_UCAYALI_UCAYALI_1');

-- Verificacion: debe dar 125 canchas activas (y 0 de las de prueba)
SELECT COUNT(*) AS canchas_activas
FROM maestro m INNER JOIN maestro cat ON cat.id_maestro = m.id_maestro_padre AND cat.codigo = 'CAT_CANCHA'
WHERE m.estado = 1;
