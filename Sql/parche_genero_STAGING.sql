-- Genero editable en "Editar perfil" (APP-AVO-063)
--
-- * sp_usuario_obtener_mis_datos: ahora devuelve tambien el genero (codigo GENERO_MASCULINO / GENERO_FEMENINO).
-- * sp_usuario_actualizar_genero (nuevo): cambia el genero del usuario en todos sus deportes.
--   El genero vive en usuario_cuestionario.id_genero (uno por deporte) y es lo que usa el ranking
--   para los filtros Masculino / Femenino.
--
-- Crea 1 procedimiento y reemplaza 1. No toca tablas ni datos.

USE AvoSportsDB_Staging;

DELIMITER $$

DROP PROCEDURE IF EXISTS `sp_usuario_obtener_mis_datos`$$
CREATE PROCEDURE `sp_usuario_obtener_mis_datos`(
    IN p_id_usuario INT UNSIGNED
)
BEGIN
    SELECT u.nombre,
           u.apellidos,
           u.correo,
           u.telefono,
           DATE_FORMAT(u.fecha_nacimiento, '%Y-%m-%d') AS fecha_nacimiento,
           u.sobre_mi,
           mm.codigo AS mano_dominante,
           (SELECT g.codigo
              FROM usuario_cuestionario uc
              INNER JOIN usuario_deporte ud ON ud.id_usuario_deporte = uc.id_usuario_deporte
              INNER JOIN maestro g ON g.id_maestro = uc.id_genero
              WHERE ud.id_usuario = u.id_usuario
              ORDER BY uc.id_cuestionario
              LIMIT 1) AS genero
    FROM usuario u
    LEFT JOIN maestro mm ON mm.id_maestro = u.id_mano_dominante
    WHERE u.id_usuario = p_id_usuario AND u.estado = 1;
END$$

DROP PROCEDURE IF EXISTS `sp_usuario_actualizar_genero`$$
CREATE PROCEDURE `sp_usuario_actualizar_genero`(
    IN  p_id_usuario INT UNSIGNED,
    IN  p_codigo     VARCHAR(40),     -- GENERO_MASCULINO | GENERO_FEMENINO
    OUT p_exito      TINYINT,
    OUT p_mensaje    VARCHAR(255)
)
BEGIN
    DECLARE v_id_genero INT UNSIGNED DEFAULT NULL;

    IF p_codigo IN ('GENERO_MASCULINO', 'GENERO_FEMENINO') THEN
        SELECT id_maestro INTO v_id_genero
        FROM maestro WHERE codigo = p_codigo AND estado = 1 LIMIT 1;
    END IF;

    IF v_id_genero IS NULL THEN
        SET p_exito = 0; SET p_mensaje = 'Selecciona Hombre o Mujer.';
    ELSE
        UPDATE usuario_cuestionario uc
        INNER JOIN usuario_deporte ud ON ud.id_usuario_deporte = uc.id_usuario_deporte
        SET uc.id_genero = v_id_genero,
            uc.fecha_modificacion = NOW(),
            uc.modificado_por_usuario = p_id_usuario
        WHERE ud.id_usuario = p_id_usuario;

        SET p_exito = 1; SET p_mensaje = 'Género actualizado.';
    END IF;
END$$

DELIMITER ;
