-- Notificaciones de otro deporte (APP-AVO-078)
--
-- sp_notificacion_listar: cada notificacion con partido trae ahora el deporte de ese partido
-- (id_deporte_partido, deporte_codigo). La app lo usa para cambiar al entorno de ese deporte y abrir el partido.
--
-- Reemplaza 1 procedimiento. No toca tablas ni datos.

USE AvoSportsDB_Staging;

DELIMITER $$

DROP PROCEDURE IF EXISTS `sp_notificacion_listar`$$
CREATE PROCEDURE `sp_notificacion_listar`(
    IN p_id_usuario INT UNSIGNED,
    IN p_limite     INT
)
BEGIN
    SELECT n.id_notificacion,
           n.tipo,
           n.id_actor,
           CONCAT(a.nombre, ' ', a.apellidos) AS actor_nombre,
           a.foto_perfil_url                  AS actor_foto,
           n.id_partido,
           n.id_resultado,
           n.leida,
           n.fecha_creacion,
           ep.codigo                          AS estado_partido_codigo,
           IF(tj.codigo = 'JUEGO_DOBLES', 1, 0) AS es_dobles,
           p.id_deporte                       AS id_deporte_partido,
           dp.codigo                          AS deporte_codigo
    FROM notificacion n
    LEFT JOIN usuario a  ON a.id_usuario = n.id_actor
    LEFT JOIN partido p  ON p.id_partido = n.id_partido
    LEFT JOIN maestro ep ON ep.id_maestro = p.id_estado
    LEFT JOIN maestro tj ON tj.id_maestro = p.id_tipo_juego
    LEFT JOIN maestro dp ON dp.id_maestro = p.id_deporte
    WHERE n.id_usuario = p_id_usuario AND n.estado = 1
    ORDER BY n.id_notificacion DESC
    LIMIT p_limite;
END$$

DELIMITER ;
