-- Dobles en las listas: mis convocatorias de dobles y partidos mixtos
--
-- * sp_dobles_mis_convocatorias (nuevo): las convocatorias de dobles que yo cree (o donde soy el companero),
--   todavia abiertas. Mis solicitudes solo mostraba las de singles.
-- * sp_partido_mixtos (nuevo): de una lista de partidos, cuales son de dobles con jugadores de los dos
--   generos. Se usa para mostrar la etiqueta Mixto en Partidos y en Resultados.
--
-- Son 2 procedimientos nuevos: no reemplazan ninguno existente ni tocan datos.

USE AvoSportsDB_Staging;

DELIMITER $$

DROP PROCEDURE IF EXISTS `sp_dobles_mis_convocatorias`$$
CREATE PROCEDURE `sp_dobles_mis_convocatorias`(
    IN p_id_usuario INT UNSIGNED,
    IN p_id_deporte INT UNSIGNED       -- NULL = todos los deportes
)
BEGIN
    SELECT p.id_partido,
           p.fecha_partido AS fecha,
           p.hora_partido  AS hora,
           cm.nombre       AS nombre_cancha,
           cm.valor        AS foto_cancha_url,
           p.num_sets,
           1               AS es_dobles
    FROM partido p
    INNER JOIN maestro tj ON tj.id_maestro = p.id_tipo_juego AND tj.codigo = 'JUEGO_DOBLES'
    INNER JOIN maestro ep ON ep.id_maestro = p.id_estado AND ep.codigo IN ('ESTADO_BUSCANDO', 'ESTADO_PENDIENTE')
    INNER JOIN maestro cm ON cm.id_maestro = p.id_cancha
    WHERE p.estado = 1
      AND p.modalidad = 'CONVOCATORIA'
      AND (p_id_deporte IS NULL OR p.id_deporte = p_id_deporte)
      AND (p.id_creador = p_id_usuario
           OR EXISTS (SELECT 1
                      FROM partido_participante pp
                      INNER JOIN maestro mp ON mp.id_maestro = pp.id_estado_participante
                                           AND mp.codigo IN ('PART_CREADOR', 'PART_ACEPTADO')
                      WHERE pp.id_partido = p.id_partido AND pp.id_usuario = p_id_usuario
                        AND pp.equipo = 1 AND pp.estado = 1))
    ORDER BY p.fecha_partido DESC, p.id_partido DESC;
END$$

DROP PROCEDURE IF EXISTS `sp_partido_mixtos`$$
CREATE PROCEDURE `sp_partido_mixtos`(
    IN p_ids JSON                      -- ej. [1091, 1090]
)
BEGIN
    SELECT p.id_partido, 1 AS es_mixto
    FROM JSON_TABLE(p_ids, '$[*]' COLUMNS (id INT UNSIGNED PATH '$')) AS jt
    INNER JOIN partido p ON p.id_partido = jt.id
    INNER JOIN maestro tj ON tj.id_maestro = p.id_tipo_juego AND tj.codigo = 'JUEGO_DOBLES'
    WHERE (SELECT COUNT(DISTINCT uc.id_genero)
             FROM partido_participante pp
             INNER JOIN maestro mp ON mp.id_maestro = pp.id_estado_participante
                                  AND mp.codigo IN ('PART_CREADOR', 'PART_ACEPTADO', 'PART_INVITADO')
             INNER JOIN usuario_deporte ud ON ud.id_usuario = pp.id_usuario
             INNER JOIN usuario_cuestionario uc ON uc.id_usuario_deporte = ud.id_usuario_deporte
             WHERE pp.id_partido = p.id_partido AND pp.estado = 1) >= 2;
END$$

DELIMITER ;
