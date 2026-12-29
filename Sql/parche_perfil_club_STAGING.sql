-- Club y deportes visibles en el perfil (APP-AVO-065 / 075)
--
-- sp_usuario_club_deportes (nuevo): devuelve el club, los deportes que practica y el genero de un usuario,
-- para mostrarlos en su perfil y en el de otros jugadores.
-- Es un procedimiento nuevo: no reemplaza ninguno existente ni toca datos.
--
-- Ejecutar DESPUES de parche_deportes y parche_clubes.

USE AvoSportsDB_Staging;

DELIMITER $$

DROP PROCEDURE IF EXISTS `sp_usuario_club_deportes`$$
CREATE PROCEDURE `sp_usuario_club_deportes`(
    IN p_id_usuario INT UNSIGNED
)
BEGIN
    SELECT
        (SELECT c.nombre
           FROM usuario u
           INNER JOIN club c ON c.id_club = u.id_club
           WHERE u.id_usuario = p_id_usuario AND u.estado = 1) AS club,
        (SELECT GROUP_CONCAT(d.codigo ORDER BY d.orden SEPARATOR ',')
           FROM usuario_deporte_elegido e
           INNER JOIN maestro d ON d.id_maestro = e.id_deporte
           WHERE e.id_usuario = p_id_usuario) AS deportes,
        (SELECT g.codigo
           FROM usuario_cuestionario uc
           INNER JOIN usuario_deporte udg ON udg.id_usuario_deporte = uc.id_usuario_deporte
           INNER JOIN maestro g ON g.id_maestro = uc.id_genero
           WHERE udg.id_usuario = p_id_usuario
           ORDER BY uc.id_cuestionario
           LIMIT 1) AS genero;
END$$

DELIMITER ;
