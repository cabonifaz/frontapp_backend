-- Tope del puntaje de un set (bug reportado por Denis: sets de 97-99 puntos)
--
-- Regla nueva: el set sigue ganandose a 15 (singles) o 21 (dobles) con 2 de diferencia,
-- pero ahora termina como maximo en 20 (singles) o 25 (dobles): 20-19 / 25-24 ya es set ganado.
-- El tope se calcula desde CFG_PUNTOS_SET_*: singles = meta + 5, dobles = meta + 4.
--
-- Ejecutar en staging y luego en produccion (Alt + X en DBeaver, conexion correcta).
-- Crea 2 funciones y reemplaza 5 procedimientos. No toca tablas ni datos.

USE AvoSportsDB_Staging;

DELIMITER $$

DROP FUNCTION IF EXISTS `fn_set_tope`$$
CREATE FUNCTION `fn_set_tope`(p_id_partido INT UNSIGNED) RETURNS INT
    READS SQL DATA
BEGIN
    DECLARE v_dobles INT DEFAULT 0;
    DECLARE v_meta   INT;

    SELECT IF(tj.codigo = 'JUEGO_DOBLES', 1, 0) INTO v_dobles
    FROM partido p INNER JOIN maestro tj ON tj.id_maestro = p.id_tipo_juego
    WHERE p.id_partido = p_id_partido;

    SELECT IFNULL(MAX(valor_numerico), IF(v_dobles = 1, 21, 15)) INTO v_meta
    FROM maestro WHERE codigo = IF(v_dobles = 1, 'CFG_PUNTOS_SET_DOBLES', 'CFG_PUNTOS_SET_SINGLES') AND estado = 1;

    -- Tope: singles meta + 5 (20 si se juega a 15), dobles meta + 4 (25 si se juega a 21)
    RETURN IF(v_dobles = 1, v_meta + 4, v_meta + 5);
END$$

DROP FUNCTION IF EXISTS `fn_set_valido`$$
CREATE FUNCTION `fn_set_valido`(p_id_partido INT UNSIGNED, p_a INT, p_b INT) RETURNS TINYINT
    READS SQL DATA
BEGIN
    DECLARE v_dobles INT DEFAULT 0;
    DECLARE v_meta   INT;
    DECLARE v_tope   INT;
    DECLARE v_gana   INT;
    DECLARE v_pierde INT;

    SELECT IF(tj.codigo = 'JUEGO_DOBLES', 1, 0) INTO v_dobles
    FROM partido p INNER JOIN maestro tj ON tj.id_maestro = p.id_tipo_juego
    WHERE p.id_partido = p_id_partido;

    SELECT IFNULL(MAX(valor_numerico), IF(v_dobles = 1, 21, 15)) INTO v_meta
    FROM maestro WHERE codigo = IF(v_dobles = 1, 'CFG_PUNTOS_SET_DOBLES', 'CFG_PUNTOS_SET_SINGLES') AND estado = 1;

    SET v_tope = IF(v_dobles = 1, v_meta + 4, v_meta + 5);
    SET v_gana = GREATEST(p_a, p_b);
    SET v_pierde = LEAST(p_a, p_b);

    IF v_gana = v_pierde THEN RETURN 0; END IF;
    -- Gana a la meta con 2 o mas de diferencia (15-13, 15-4)
    IF v_gana = v_meta AND v_pierde <= v_meta - 2 THEN RETURN 1; END IF;
    -- Pasada la meta: gana por 2 (16-14, 17-15...) y, como maximo, 20-19 / 25-24 (el tope cierra el set)
    IF v_gana > v_meta AND v_gana <= v_tope
       AND (v_gana - v_pierde = 2 OR (v_gana = v_tope AND v_pierde = v_tope - 1)) THEN RETURN 1; END IF;
    RETURN 0;
END$$

DROP PROCEDURE IF EXISTS `sp_resultado_validar_sets`$$
CREATE PROCEDURE `sp_resultado_validar_sets`(
    IN  p_id_partido INT UNSIGNED,
    IN  p_sets       JSON,
    OUT p_valido     TINYINT,
    OUT p_mensaje    VARCHAR(255)
)
proc: BEGIN
    DECLARE v_meta     INT DEFAULT 15;
    DECLARE v_dobles   INT DEFAULT 0;
    DECLARE v_total    INT DEFAULT 0;
    DECLARE v_i        INT DEFAULT 0;
    DECLARE v_a        INT;
    DECLARE v_b        INT;
    DECLARE v_gana     INT;
    DECLARE v_pierde   INT;

    SET p_valido = 0;

    SELECT IF(tj.codigo = 'JUEGO_DOBLES', 1, 0) INTO v_dobles
    FROM partido p INNER JOIN maestro tj ON tj.id_maestro = p.id_tipo_juego
    WHERE p.id_partido = p_id_partido;

    SELECT IFNULL(MAX(valor_numerico), IF(v_dobles = 1, 21, 15)) INTO v_meta
    FROM maestro WHERE codigo = IF(v_dobles = 1, 'CFG_PUNTOS_SET_DOBLES', 'CFG_PUNTOS_SET_SINGLES') AND estado = 1;

    IF p_sets IS NULL OR JSON_LENGTH(p_sets) = 0 THEN
        SET p_mensaje = 'Ingresa el marcador de al menos un set.';
        LEAVE proc;
    END IF;

    SET v_total = JSON_LENGTH(p_sets);
    WHILE v_i < v_total DO
        SET v_a = CAST(JSON_EXTRACT(p_sets, CONCAT('$[', v_i, '].mi_puntaje'))    AS SIGNED);
        SET v_b = CAST(JSON_EXTRACT(p_sets, CONCAT('$[', v_i, '].puntaje_rival')) AS SIGNED);

        IF v_a IS NULL OR v_b IS NULL OR v_a < 0 OR v_b < 0 THEN
            SET p_mensaje = CONCAT('Set ', v_i + 1, ': marcador inválido.');
            LEAVE proc;
        END IF;
        IF v_a = v_b THEN
            SET p_mensaje = CONCAT('Set ', v_i + 1, ': no puede haber empate.');
            LEAVE proc;
        END IF;

        SET v_gana = GREATEST(v_a, v_b);
        SET v_pierde = LEAST(v_a, v_b);

        IF fn_set_valido(p_id_partido, v_a, v_b) = 0 THEN
            SET p_mensaje = CONCAT('Set ', v_i + 1, ': se juega a ', v_meta,
                                   '. Desde ', v_meta - 1, '-', v_meta - 1,
                                   ' se gana por 2 puntos (', v_meta + 1, '-', v_meta - 1, ') y el set termina, como maximo, en ', fn_set_tope(p_id_partido), '.');
            LEAVE proc;
        END IF;

        SET v_i = v_i + 1;
    END WHILE;

    SET p_valido = 1;
    SET p_mensaje = 'OK';
END$$

DROP PROCEDURE IF EXISTS `sp_vivo_confirmar_set`$$
CREATE PROCEDURE `sp_vivo_confirmar_set`(
    IN  p_id_partido INT UNSIGNED,
    IN  p_id_usuario INT UNSIGNED,
    IN  p_numero_set TINYINT,
    OUT p_exito      TINYINT,
    OUT p_mensaje    VARCHAR(255)
)
proc: BEGIN
    DECLARE v_puede  TINYINT DEFAULT 0;
    DECLARE v_estado VARCHAR(15);
    DECLARE v_actual INT;
    DECLARE v_a      INT DEFAULT 0;
    DECLARE v_b      INT DEFAULT 0;
    DECLARE v_meta   INT DEFAULT 15;

    SET p_exito = 0;

    CALL sp_vivo_permiso(p_id_partido, p_id_usuario, v_puede);
    IF v_puede = 0 THEN
        SET p_mensaje = 'Solo los jugadores del partido o un administrador pueden anotar el marcador.';
        LEAVE proc;
    END IF;

    SELECT estado_vivo, set_actual INTO v_estado, v_actual
    FROM partido_en_vivo WHERE id_partido = p_id_partido FOR UPDATE;
    IF v_estado IS NULL OR v_estado <> 'EN_JUEGO' THEN
        SET p_mensaje = 'El partido no está en juego.'; LEAVE proc;
    END IF;
    -- Evita confirmar dos veces (dos personas anotando a la vez)
    IF p_numero_set IS NOT NULL AND p_numero_set <> v_actual THEN
        SET p_exito = 1; SET p_mensaje = 'Ese set ya estaba confirmado.'; LEAVE proc;
    END IF;

    SELECT puntos_lado1, puntos_lado2 INTO v_a, v_b
    FROM partido_en_vivo_set WHERE id_partido = p_id_partido AND numero_set = v_actual;
    SELECT IFNULL((SELECT MAX(valor_numerico) FROM maestro
                   WHERE codigo = IF(tj.codigo = 'JUEGO_DOBLES', 'CFG_PUNTOS_SET_DOBLES', 'CFG_PUNTOS_SET_SINGLES') AND estado = 1),
                  IF(tj.codigo = 'JUEGO_DOBLES', 21, 15))
      INTO v_meta
    FROM partido p INNER JOIN maestro tj ON tj.id_maestro = p.id_tipo_juego
    WHERE p.id_partido = p_id_partido;

    IF fn_set_valido(p_id_partido, v_a, v_b) = 0 THEN
        SET p_mensaje = 'El set todavía no termina: revisa el marcador.'; LEAVE proc;
    END IF;

    UPDATE partido_en_vivo_set
    SET confirmado = 1, id_editor = p_id_usuario, fecha_actualizacion = NOW()
    WHERE id_partido = p_id_partido AND numero_set = v_actual;

    CALL sp_vivo_recalcular(p_id_partido);
    UPDATE partido_en_vivo SET id_ultimo_editor = p_id_usuario WHERE id_partido = p_id_partido;

    SET p_exito = 1;
    SET p_mensaje = CONCAT('Set ', v_actual, ' confirmado: ', v_a, '-', v_b, '.');
END$$

DROP PROCEDURE IF EXISTS `sp_vivo_recalcular`$$
CREATE PROCEDURE `sp_vivo_recalcular`(
    IN p_id_partido INT UNSIGNED
)
BEGIN
    DECLARE v_meta      INT DEFAULT 15;
    DECLARE v_num_sets  INT DEFAULT 5;
    DECLARE v_necesarios INT;
    DECLARE v_s1        INT DEFAULT 0;
    DECLARE v_s2        INT DEFAULT 0;
    DECLARE v_n         INT;
    DECLARE v_a         INT;
    DECLARE v_b         INT;
    DECLARE v_c         INT;   -- NUEVO (11): set confirmado
    DECLARE v_fin       INT DEFAULT 0;
    DECLARE v_decidido  INT DEFAULT 0;
    DECLARE v_ultimo    INT DEFAULT 0;
    DECLARE cur CURSOR FOR
        SELECT numero_set, puntos_lado1, puntos_lado2, confirmado
        FROM partido_en_vivo_set WHERE id_partido = p_id_partido ORDER BY numero_set;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = 1;

    SELECT p.num_sets,
           IFNULL((SELECT MAX(valor_numerico) FROM maestro
                   WHERE codigo = IF(tj.codigo = 'JUEGO_DOBLES', 'CFG_PUNTOS_SET_DOBLES', 'CFG_PUNTOS_SET_SINGLES') AND estado = 1),
                  IF(tj.codigo = 'JUEGO_DOBLES', 21, 15))
      INTO v_num_sets, v_meta
    FROM partido p INNER JOIN maestro tj ON tj.id_maestro = p.id_tipo_juego
    WHERE p.id_partido = p_id_partido;

    SET v_necesarios = CEIL(v_num_sets / 2);

    OPEN cur;
    lectura: LOOP
        FETCH cur INTO v_n, v_a, v_b, v_c;
        IF v_fin = 1 THEN LEAVE lectura; END IF;

        IF v_decidido = 0 THEN
            SET v_ultimo = v_n;
            -- CORREGIDO (11): el set se cierra recién cuando quien anota lo confirma
            IF v_c = 1 AND fn_set_valido(p_id_partido, v_a, v_b) = 1 THEN
                UPDATE partido_en_vivo_set SET terminado = 1 WHERE id_partido = p_id_partido AND numero_set = v_n;
                IF v_a > v_b THEN SET v_s1 = v_s1 + 1; ELSE SET v_s2 = v_s2 + 1; END IF;
                IF v_s1 >= v_necesarios OR v_s2 >= v_necesarios THEN SET v_decidido = 1; END IF;
            ELSE
                UPDATE partido_en_vivo_set SET terminado = 0 WHERE id_partido = p_id_partido AND numero_set = v_n;
            END IF;
        END IF;
    END LOOP;
    CLOSE cur;

    
    IF v_decidido = 1 THEN
        DELETE FROM partido_en_vivo_set WHERE id_partido = p_id_partido AND numero_set > v_ultimo;
    END IF;

    
    IF v_decidido = 0 AND v_ultimo < v_num_sets
       AND EXISTS (SELECT 1 FROM partido_en_vivo_set WHERE id_partido = p_id_partido AND numero_set = v_ultimo AND terminado = 1) THEN
        INSERT IGNORE INTO partido_en_vivo_set (id_partido, numero_set, fecha_actualizacion)
        VALUES (p_id_partido, v_ultimo + 1, NOW());
        SET v_ultimo = v_ultimo + 1;
    END IF;

    UPDATE partido_en_vivo
    SET sets_lado1          = v_s1,
        sets_lado2          = v_s2,
        set_actual          = GREATEST(v_ultimo, 1),
        
        estado_vivo         = IF(v_decidido = 1 OR estado_vivo = 'FINALIZADO', 'FINALIZADO', 'EN_JUEGO'),
        fecha_fin           = IF(v_decidido = 1 OR estado_vivo = 'FINALIZADO', IFNULL(fecha_fin, NOW()), NULL),
        fecha_actualizacion = NOW()
    WHERE id_partido = p_id_partido;
END$$

DROP PROCEDURE IF EXISTS `sp_vivo_marcar`$$
CREATE PROCEDURE `sp_vivo_marcar`(
    IN  p_id_partido INT UNSIGNED,
    IN  p_id_usuario INT UNSIGNED,
    IN  p_numero_set TINYINT,
    IN  p_puntos1    INT,
    IN  p_puntos2    INT,
    OUT p_exito      TINYINT,
    OUT p_mensaje    VARCHAR(255)
)
proc: BEGIN
    DECLARE v_puede    TINYINT DEFAULT 0;
    DECLARE v_estado   VARCHAR(15);
    DECLARE v_fin      DATETIME;
    DECLARE v_actual   INT;
    DECLARE v_num_sets INT;

    SET p_exito = 0;

    CALL sp_vivo_permiso(p_id_partido, p_id_usuario, v_puede);
    IF v_puede = 0 THEN
        SET p_mensaje = 'Solo los jugadores del partido o un administrador pueden anotar el marcador.';
        LEAVE proc;
    END IF;

    SELECT v.estado_vivo, v.fecha_fin, v.set_actual, p.num_sets
      INTO v_estado, v_fin, v_actual, v_num_sets
    FROM partido_en_vivo v INNER JOIN partido p ON p.id_partido = v.id_partido
    WHERE v.id_partido = p_id_partido;

    IF v_estado IS NULL THEN
        SET p_mensaje = 'El partido no está en vivo.';
        LEAVE proc;
    END IF;
    IF v_estado = 'FINALIZADO' AND v_fin < NOW() - INTERVAL 3 HOUR THEN
        SET p_mensaje = 'El partido en vivo ya terminó.';
        LEAVE proc;
    END IF;
    IF p_numero_set < 1 OR p_numero_set > v_num_sets OR p_numero_set > v_actual THEN
        SET p_mensaje = 'Set no válido.';
        LEAVE proc;
    END IF;
    IF p_puntos1 < 0 OR p_puntos2 < 0 OR p_puntos1 > fn_set_tope(p_id_partido) OR p_puntos2 > fn_set_tope(p_id_partido) THEN
        SET p_mensaje = 'Puntaje no válido.';
        LEAVE proc;
    END IF;

    INSERT INTO partido_en_vivo_set (id_partido, numero_set, puntos_lado1, puntos_lado2, id_editor, fecha_actualizacion)
    VALUES (p_id_partido, p_numero_set, p_puntos1, p_puntos2, p_id_usuario, NOW())
    ON DUPLICATE KEY UPDATE puntos_lado1 = VALUES(puntos_lado1), puntos_lado2 = VALUES(puntos_lado2),
                            id_editor = VALUES(id_editor), fecha_actualizacion = NOW();

    -- Si corrigen un set anterior y deja de estar terminado, se borran los sets posteriores vacíos
    DELETE FROM partido_en_vivo_set
    WHERE id_partido = p_id_partido AND numero_set > p_numero_set AND puntos_lado1 = 0 AND puntos_lado2 = 0;

    CALL sp_vivo_recalcular(p_id_partido);
    UPDATE partido_en_vivo SET id_ultimo_editor = p_id_usuario WHERE id_partido = p_id_partido;

    SET p_exito = 1;
    SET p_mensaje = 'Marcador actualizado.';
END$$

DROP PROCEDURE IF EXISTS `sp_vivo_sumar`$$
CREATE PROCEDURE `sp_vivo_sumar`(
    IN  p_id_partido INT UNSIGNED,
    IN  p_id_usuario INT UNSIGNED,
    IN  p_lado       TINYINT,
    IN  p_delta      INT,
    OUT p_exito      TINYINT,
    OUT p_mensaje    VARCHAR(255)
)
proc: BEGIN
    DECLARE v_puede  TINYINT DEFAULT 0;
    DECLARE v_estado VARCHAR(15);
    DECLARE v_actual INT;
    DECLARE v_a      INT DEFAULT 0;
    DECLARE v_b      INT DEFAULT 0;
    DECLARE v_meta   INT DEFAULT 15;

    SET p_exito = 0;

    CALL sp_vivo_permiso(p_id_partido, p_id_usuario, v_puede);
    IF v_puede = 0 THEN
        SET p_mensaje = 'Solo los jugadores del partido o un administrador pueden anotar el marcador.';
        LEAVE proc;
    END IF;
    IF p_lado NOT IN (1, 2) OR p_delta NOT IN (-1, 1) THEN
        SET p_mensaje = 'Cambio no válido.';
        LEAVE proc;
    END IF;

    SELECT estado_vivo, set_actual INTO v_estado, v_actual
    FROM partido_en_vivo WHERE id_partido = p_id_partido FOR UPDATE;

    IF v_estado IS NULL OR v_estado <> 'EN_JUEGO' THEN
        SET p_mensaje = 'El partido no está en juego.';
        LEAVE proc;
    END IF;

    INSERT IGNORE INTO partido_en_vivo_set (id_partido, numero_set, fecha_actualizacion)
    VALUES (p_id_partido, v_actual, NOW());

    -- NUEVO (11): si el set ya tiene un marcador ganador, falta confirmarlo; no se suman más puntos
    IF p_delta > 0 THEN
        SELECT puntos_lado1, puntos_lado2 INTO v_a, v_b
        FROM partido_en_vivo_set WHERE id_partido = p_id_partido AND numero_set = v_actual;
        SELECT IFNULL((SELECT MAX(valor_numerico) FROM maestro
                       WHERE codigo = IF(tj.codigo = 'JUEGO_DOBLES', 'CFG_PUNTOS_SET_DOBLES', 'CFG_PUNTOS_SET_SINGLES') AND estado = 1),
                      IF(tj.codigo = 'JUEGO_DOBLES', 21, 15))
          INTO v_meta
        FROM partido p INNER JOIN maestro tj ON tj.id_maestro = p.id_tipo_juego
        WHERE p.id_partido = p_id_partido;
        IF fn_set_valido(p_id_partido, v_a, v_b) = 1 THEN
            SET p_mensaje = 'El set ya terminó: confírmalo o corrige el marcador con el botón −.';
            LEAVE proc;
        END IF;
    END IF;

    UPDATE partido_en_vivo_set
    SET puntos_lado1 = IF(p_lado = 1, LEAST(fn_set_tope(p_id_partido), GREATEST(0, CAST(puntos_lado1 AS SIGNED) + p_delta)), puntos_lado1),
        puntos_lado2 = IF(p_lado = 2, LEAST(fn_set_tope(p_id_partido), GREATEST(0, CAST(puntos_lado2 AS SIGNED) + p_delta)), puntos_lado2),
        id_editor = p_id_usuario,
        fecha_actualizacion = NOW()
    WHERE id_partido = p_id_partido AND numero_set = v_actual;

    CALL sp_vivo_recalcular(p_id_partido);
    UPDATE partido_en_vivo SET id_ultimo_editor = p_id_usuario WHERE id_partido = p_id_partido;

    SET p_exito = 1;
    SET p_mensaje = 'Marcador actualizado.';
END$$

DELIMITER ;
