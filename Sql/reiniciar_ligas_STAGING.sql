-- Reiniciar las ligas de prueba vencidas (solo staging)
--
-- Para cada liga cuya fecha de fin ya paso:
--   1) Se crea una copia nueva, SIN participantes, con fechas desde hoy hasta 90 dias despues,
--      y con el nombre terminado en (Temp. 2).
--   2) La liga vieja pasa a estado FINALIZADA y su nombre termina en (Temp. 1).
--      No se borra nada: sus partidos, tabla y participantes quedan como historial.
--
-- Se puede ejecutar mas de una vez: no repite las ligas que ya se reiniciaron.

USE AvoSportsDB_Staging;

-- 1) Copias nuevas (las inscripciones y partidos empiezan de cero)
INSERT INTO liga (id_deporte, id_tipo_juego, id_estado_liga, id_auspiciador, nombre, descripcion,
                  nivel_min, nivel_max, fecha_inicio, fecha_fin, cupo_maximo, minimo_jugadores, num_sets,
                  cuota_inscripcion, moneda, premio, lugar, instrucciones_pago, max_diferencia_posiciones,
                  imagen_url, orden, estado)
SELECT l.id_deporte, l.id_tipo_juego,
       (SELECT id_maestro FROM maestro WHERE codigo = 'LIGA_EN_CURSO'),
       l.id_auspiciador, CONCAT(l.nombre, ' (Temp. 2)'), l.descripcion,
       l.nivel_min, l.nivel_max, CURDATE(), DATE_ADD(CURDATE(), INTERVAL 90 DAY),
       l.cupo_maximo, l.minimo_jugadores, l.num_sets,
       l.cuota_inscripcion, l.moneda, l.premio, l.lugar, l.instrucciones_pago, l.max_diferencia_posiciones,
       l.imagen_url, l.orden, 1
FROM liga l
WHERE l.estado = 1
  AND l.fecha_fin IS NOT NULL
  AND l.fecha_fin < CURDATE()
  AND l.nombre NOT LIKE '%(Temp.%'
  AND NOT EXISTS (SELECT 1 FROM liga n WHERE n.nombre = CONCAT(l.nombre, ' (Temp. 2)'));

-- 2) Las ligas vencidas pasan a FINALIZADA y se identifican como Temp. 1
UPDATE liga
SET id_estado_liga = (SELECT id_maestro FROM maestro WHERE codigo = 'LIGA_FINALIZADA'),
    nombre = CONCAT(nombre, ' (Temp. 1)')
WHERE estado = 1
  AND fecha_fin IS NOT NULL
  AND fecha_fin < CURDATE()
  AND nombre NOT LIKE '%(Temp.%';

-- Verificacion: las nuevas deben aparecer EN CURSO y sin inscritos; las viejas FINALIZADA
SELECT l.id_liga, l.nombre, l.fecha_inicio, l.fecha_fin, el.codigo AS estado_liga,
       (SELECT COUNT(*) FROM liga_inscripcion li WHERE li.id_liga = l.id_liga) AS inscripciones
FROM liga l INNER JOIN maestro el ON el.id_maestro = l.id_estado_liga
WHERE l.estado = 1
ORDER BY l.id_liga;
