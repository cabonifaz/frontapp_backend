-- Partido mixto (APP-AVO-069)
--
-- sp_dobles_participantes: cada jugador trae ahora su genero (GENERO_MASCULINO / GENERO_FEMENINO).
-- La app muestra "Partido mixto" cuando un partido de dobles tiene jugadores de los dos generos.
--
-- Reemplaza 1 procedimiento. No toca tablas ni datos.

USE AvoSportsDB_Staging;

DELIMITER $$

DROP PROCEDURE IF EXISTS `sp_dobles_participantes`$$
CREATE PROCEDURE `sp_dobles_participantes`(
    IN p_id_partido INT UNSIGNED,
    IN p_id_usuario INT UNSIGNED
)
BEGIN
    SELECT
        pp.id_usuario,
        CONCAT(u.nombre, ' ', u.apellidos)   AS nombre_completo,
        u.nombre                             AS nombre,
        u.foto_perfil_url,
        pp.equipo,
        m.codigo                             AS estado_codigo,
        pp.id_lider,
        IF(pp.id_usuario = p.id_creador, 1, 0) AS es_creador,
        IF(pp.id_usuario = p_id_usuario, 1, 0) AS es_yo,
        ud.posicion_ranking,
        COALESCE(ud.puntaje_total, 0)        AS puntaje_total,
        IF(m.codigo = 'PART_RETIRADO', 1, 0) AS retirado,
        IF(m.codigo = 'PART_INVITADO' AND ep.codigo = 'ESTADO_CONFIRMADO', 1, 0) AS es_sustituto_pendiente,
        (SELECT g.codigo
           FROM usuario_cuestionario uc
           INNER JOIN usuario_deporte udg ON udg.id_usuario_deporte = uc.id_usuario_deporte
           INNER JOIN maestro g ON g.id_maestro = uc.id_genero
           WHERE udg.id_usuario = pp.id_usuario
           ORDER BY uc.id_cuestionario
           LIMIT 1)                          AS genero
    FROM partido_participante pp
    INNER JOIN partido p ON p.id_partido = pp.id_partido
    INNER JOIN maestro ep ON ep.id_maestro = p.id_estado
    INNER JOIN usuario u ON u.id_usuario = pp.id_usuario
    INNER JOIN maestro m ON m.id_maestro = pp.id_estado_participante
                        AND m.codigo IN ('PART_CREADOR', 'PART_ACEPTADO', 'PART_INVITADO', 'PART_RETIRADO')
    LEFT  JOIN usuario_deporte ud ON ud.id_usuario = pp.id_usuario AND ud.id_deporte = p.id_deporte
    WHERE pp.id_partido = p_id_partido
      AND pp.estado = 1
      AND pp.equipo IS NOT NULL
      AND (pp.equipo = 1 OR p.modalidad IN ('DIRECTO', 'LIGA')
           OR m.codigo IN ('PART_CREADOR', 'PART_ACEPTADO', 'PART_RETIRADO')
           OR ep.codigo = 'ESTADO_CONFIRMADO')
    ORDER BY pp.equipo, es_creador DESC, retirado, pp.id_usuario;
END$$

DELIMITER ;
