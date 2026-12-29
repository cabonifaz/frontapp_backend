-- Deportes que practica el usuario (APP-AVO-075, 076, 077)
--
-- * Tabla nueva usuario_deporte_elegido: los deportes (maximo 3) que el usuario eligio y la fecha en
--   que entro por ultima vez a cada uno. No toca usuario_deporte (nivel, puntaje, ranking).
-- * Los usuarios que ya existen quedan con los deportes donde ya tienen perfil.
-- * sp_deporte_listar_disponibles: ahora devuelve 'elegido' y 'fecha_ultimo_uso', y ordena con el
--   ultimo deporte usado primero.
-- * sp_usuario_guardar_deportes (nuevo): guarda la eleccion (entre 1 y 3, al menos uno habilitado).
-- * sp_usuario_deporte_marcar_uso (nuevo): registra la entrada a un deporte.
--
-- Se puede ejecutar mas de una vez. No borra datos.

USE AvoSportsDB_Staging;

CREATE TABLE IF NOT EXISTS `usuario_deporte_elegido` (
  `id_usuario` int unsigned NOT NULL,
  `id_deporte` int unsigned NOT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_ultimo_uso` datetime DEFAULT NULL,
  PRIMARY KEY (`id_usuario`,`id_deporte`),
  KEY `fk_ude_deporte` (`id_deporte`),
  CONSTRAINT `fk_ude_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`),
  CONSTRAINT `fk_ude_deporte` FOREIGN KEY (`id_deporte`) REFERENCES `maestro` (`id_maestro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Usuarios existentes: sus deportes elegidos son aquellos donde ya tienen perfil
INSERT IGNORE INTO usuario_deporte_elegido (id_usuario, id_deporte, fecha_creacion)
SELECT ud.id_usuario, ud.id_deporte, NOW()
FROM usuario_deporte ud
WHERE ud.estado = 1;

DELIMITER $$

DROP PROCEDURE IF EXISTS `sp_deporte_listar_disponibles`$$
CREATE PROCEDURE `sp_deporte_listar_disponibles`(
    IN p_id_usuario INT UNSIGNED
)
BEGIN
    SELECT d.id_maestro                          AS id_deporte,
           d.codigo,
           d.nombre,
           IF(IFNULL(d.valor_numerico, 0) = 1, 1, 0) AS habilitado,
           IF(ud.id_usuario_deporte IS NULL, 0, 1)   AS tengo_perfil,
           ud.nivel_calculado,
           ud.puntaje_total,
           ud.posicion_ranking,
           IF(e.id_usuario IS NULL, 0, 1)            AS elegido,
           e.fecha_ultimo_uso
    FROM maestro d
    INNER JOIN maestro c ON c.id_maestro = d.id_maestro_padre AND c.codigo = 'CAT_DEPORTE'
    LEFT  JOIN usuario_deporte ud ON ud.id_deporte = d.id_maestro AND ud.id_usuario = p_id_usuario AND ud.estado = 1
    LEFT  JOIN usuario_deporte_elegido e ON e.id_deporte = d.id_maestro AND e.id_usuario = p_id_usuario
    WHERE d.estado = 1
    ORDER BY elegido DESC, (e.fecha_ultimo_uso IS NULL), e.fecha_ultimo_uso DESC, habilitado DESC, d.orden, d.nombre;
END$$

DROP PROCEDURE IF EXISTS `sp_usuario_guardar_deportes`$$
CREATE PROCEDURE `sp_usuario_guardar_deportes`(
    IN  p_id_usuario INT UNSIGNED,
    IN  p_ids        JSON,            -- ej. [17, 19]
    OUT p_exito      TINYINT,
    OUT p_mensaje    VARCHAR(255)
)
proc: BEGIN
    DECLARE v_total     INT DEFAULT 0;
    DECLARE v_validos   INT DEFAULT 0;
    DECLARE v_habil     INT DEFAULT 0;
    DECLARE v_lista     VARCHAR(255) DEFAULT '';

    SET p_exito = 0;

    IF p_ids IS NULL OR JSON_TYPE(p_ids) <> 'ARRAY' THEN
        SET p_mensaje = 'Elige entre 1 y 3 deportes.'; LEAVE proc;
    END IF;

    SELECT COUNT(DISTINCT jt.id) INTO v_total
    FROM JSON_TABLE(p_ids, '$[*]' COLUMNS (id INT UNSIGNED PATH '$')) AS jt;

    IF v_total < 1 OR v_total > 3 THEN
        SET p_mensaje = 'Elige entre 1 y 3 deportes.'; LEAVE proc;
    END IF;

    SELECT COUNT(DISTINCT d.id_maestro),
           COUNT(DISTINCT IF(IFNULL(d.valor_numerico, 0) = 1, d.id_maestro, NULL)),
           GROUP_CONCAT(DISTINCT d.id_maestro)
      INTO v_validos, v_habil, v_lista
    FROM JSON_TABLE(p_ids, '$[*]' COLUMNS (id INT UNSIGNED PATH '$')) AS jt
    INNER JOIN maestro d ON d.id_maestro = jt.id AND d.estado = 1
    INNER JOIN maestro c ON c.id_maestro = d.id_maestro_padre AND c.codigo = 'CAT_DEPORTE';

    IF v_validos <> v_total THEN
        SET p_mensaje = 'Deporte no válido.'; LEAVE proc;
    END IF;
    IF v_habil = 0 THEN
        SET p_mensaje = 'Elige al menos un deporte que ya esté disponible.'; LEAVE proc;
    END IF;

    DELETE FROM usuario_deporte_elegido
    WHERE id_usuario = p_id_usuario AND NOT FIND_IN_SET(id_deporte, v_lista);

    INSERT IGNORE INTO usuario_deporte_elegido (id_usuario, id_deporte, fecha_creacion)
    SELECT DISTINCT p_id_usuario, jt.id, NOW()
    FROM JSON_TABLE(p_ids, '$[*]' COLUMNS (id INT UNSIGNED PATH '$')) AS jt;

    SET p_exito = 1;
    SET p_mensaje = 'Deportes actualizados.';
END$$

DROP PROCEDURE IF EXISTS `sp_usuario_deporte_marcar_uso`$$
CREATE PROCEDURE `sp_usuario_deporte_marcar_uso`(
    IN  p_id_usuario INT UNSIGNED,
    IN  p_id_deporte INT UNSIGNED,
    OUT p_exito      TINYINT,
    OUT p_mensaje    VARCHAR(255)
)
BEGIN
    UPDATE usuario_deporte_elegido
    SET fecha_ultimo_uso = NOW()
    WHERE id_usuario = p_id_usuario AND id_deporte = p_id_deporte;

    SET p_exito = 1;
    SET p_mensaje = 'Listo.';
END$$

DELIMITER ;

-- Verificacion: cada usuario con perfil debe tener sus deportes elegidos
SELECT COUNT(*) AS filas_en_usuario_deporte_elegido FROM usuario_deporte_elegido;
