-- Un partido no puede tener a la vez un resultado publicado y el marcador en vivo (bug de Denis)
--
-- Cambios:
--  * No se puede INICIAR el marcador en vivo si el partido ya tiene un resultado
--    (antes solo se bloqueaba con resultado confirmado o vencido).
--  * Con un resultado publicado no se puede sumar, marcar ni confirmar sets en vivo.
--    (Terminar la transmision sigue permitido, para cerrar vivos que quedaron abiertos.)
--  * No se puede publicar un resultado manual mientras el marcador en vivo esta EN JUEGO:
--    primero se termina la transmision.
--
-- Requiere haber ejecutado antes parche_tope_set (usa fn_set_tope y fn_set_valido).
-- Crea 1 funcion y reemplaza 5 procedimientos. No toca tablas ni datos.

USE AvoSportsDB_Staging;

DELIMITER $$

DROP FUNCTION IF EXISTS `fn_partido_tiene_resultado`$$
CREATE FUNCTION `fn_partido_tiene_resultado`(p_id_partido INT UNSIGNED) RETURNS TINYINT
    READS SQL DATA
BEGIN
    -- Cualquier resultado activo (publicado, en revision, confirmado o vencido)
    RETURN IF(EXISTS (SELECT 1 FROM resultado WHERE id_partido = p_id_partido AND estado = 1), 1, 0);
END$$

DROP PROCEDURE IF EXISTS `sp_vivo_iniciar`$$
CREATE PROCEDURE `sp_vivo_iniciar`(
    IN  p_id_partido INT UNSIGNED,
    IN  p_id_usuario INT UNSIGNED,
    OUT p_exito      TINYINT,
    OUT p_mensaje    VARCHAR(255)
)
proc: BEGIN
    DECLARE v_puede      TINYINT DEFAULT 0;
    DECLARE v_confirmado INT DEFAULT 0;
    DECLARE v_resultado  INT DEFAULT 0;

    SET p_exito = 0;

    CALL sp_vivo_permiso(p_id_partido, p_id_usuario, v_puede);
    IF v_puede = 0 THEN
        SET p_mensaje = 'Solo los jugadores del partido o un administrador pueden marcar el partido en vivo.';
        LEAVE proc;
    END IF;

    SELECT COUNT(*) INTO v_confirmado
    FROM partido p INNER JOIN maestro ep ON ep.id_maestro = p.id_estado AND ep.codigo = 'ESTADO_CONFIRMADO'
    WHERE p.id_partido = p_id_partido AND p.estado = 1;
    IF v_confirmado = 0 THEN
        SET p_mensaje = 'Solo se puede transmitir en vivo un partido confirmado.';
        LEAVE proc;
    END IF;

    SET v_resultado = fn_partido_tiene_resultado(p_id_partido);
    IF v_resultado > 0 THEN
        SET p_mensaje = 'Este partido ya tiene un resultado publicado.';
        LEAVE proc;
    END IF;

    -- NUEVO (08): con un jugador retirado y sin sustituto no se puede transmitir
    IF EXISTS (
        SELECT 1
        FROM (SELECT COALESCE(pp.equipo, IF(pp.id_usuario = p.id_creador, 1, 2)) AS lado, COUNT(*) AS activos
              FROM partido p
              INNER JOIN partido_participante pp ON pp.id_partido = p.id_partido AND pp.estado = 1
              INNER JOIN maestro mp ON mp.id_maestro = pp.id_estado_participante AND mp.codigo IN ('PART_CREADOR', 'PART_ACEPTADO')
              WHERE p.id_partido = p_id_partido
              GROUP BY lado) x
        INNER JOIN partido p2 ON p2.id_partido = p_id_partido
        INNER JOIN maestro tj ON tj.id_maestro = p2.id_tipo_juego
        WHERE x.activos < IF(tj.codigo = 'JUEGO_DOBLES', 2, 1))
       OR (SELECT COUNT(DISTINCT COALESCE(pp.equipo, IF(pp.id_usuario = p.id_creador, 1, 2)))
           FROM partido p
           INNER JOIN partido_participante pp ON pp.id_partido = p.id_partido AND pp.estado = 1
           INNER JOIN maestro mp ON mp.id_maestro = pp.id_estado_participante AND mp.codigo IN ('PART_CREADOR', 'PART_ACEPTADO')
           WHERE p.id_partido = p_id_partido) < 2 THEN
        SET p_mensaje = 'Falta un jugador: alguien se retiró y aún no hay sustituto. Si no se presenta, coloquen el resultado como walkover.';
        LEAVE proc;
    END IF;

    IF NOT EXISTS (SELECT 1 FROM partido_en_vivo WHERE id_partido = p_id_partido) THEN
        CALL sp_partido_evento_registrar(p_id_partido, 'VIVO_INICIO', p_id_usuario, NULL, NULL, NULL);
        INSERT INTO partido_en_vivo (id_partido, id_iniciado_por, id_ultimo_editor, fecha_inicio, fecha_actualizacion)
        VALUES (p_id_partido, p_id_usuario, p_id_usuario, NOW(), NOW());
        INSERT INTO partido_en_vivo_set (id_partido, numero_set, id_editor, fecha_actualizacion)
        VALUES (p_id_partido, 1, p_id_usuario, NOW());

        -- Aviso a amigos y seguidores de los jugadores
        INSERT INTO notificacion (id_usuario, id_actor, tipo, id_partido, fecha_creacion)
        WITH jugadores AS (
            SELECT pp.id_usuario
            FROM partido_participante pp
            INNER JOIN maestro mp ON mp.id_maestro = pp.id_estado_participante AND mp.codigo IN ('PART_CREADOR', 'PART_ACEPTADO')
            WHERE pp.id_partido = p_id_partido AND pp.estado = 1
        ),
        relacionados AS (
            SELECT IF(a.id_usuario_solicitante = j.id_usuario, a.id_usuario_receptor, a.id_usuario_solicitante) AS id_destino,
                   j.id_usuario AS id_jugador
            FROM jugadores j
            INNER JOIN amistad a ON (a.id_usuario_solicitante = j.id_usuario OR a.id_usuario_receptor = j.id_usuario) AND a.estado = 1
            INNER JOIN maestro ea ON ea.id_maestro = a.id_estado_amistad AND ea.codigo = 'AMISTAD_ACEPTADA'
            UNION
            SELECT s.id_seguidor, j.id_usuario
            FROM jugadores j
            INNER JOIN seguimiento s ON s.id_seguido = j.id_usuario AND s.estado = 1
        )
        SELECT rel.id_destino, MIN(rel.id_jugador), 'PARTIDO_EN_VIVO', p_id_partido, NOW()
        FROM relacionados rel
        INNER JOIN usuario u ON u.id_usuario = rel.id_destino AND u.estado = 1
        WHERE rel.id_destino NOT IN (SELECT id_usuario FROM jugadores)
        GROUP BY rel.id_destino;
    ELSE
        -- Reanudar: si se terminó por error, vuelve a estar en juego (el marcador decide si sigue terminado)
        UPDATE partido_en_vivo
        SET estado_vivo = 'EN_JUEGO', fecha_fin = NULL, fecha_actualizacion = NOW(), id_ultimo_editor = p_id_usuario
        WHERE id_partido = p_id_partido;
        CALL sp_vivo_recalcular(p_id_partido);
    END IF;

    SET p_exito = 1;
    SET p_mensaje = 'Partido en vivo.';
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

    -- NUEVO: con un resultado publicado el marcador en vivo ya no se toca
    IF fn_partido_tiene_resultado(p_id_partido) = 1 THEN
        SET p_mensaje = 'Este partido ya tiene un resultado publicado: el marcador en vivo ya no se puede modificar.';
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

    -- NUEVO: con un resultado publicado el marcador en vivo ya no se toca
    IF fn_partido_tiene_resultado(p_id_partido) = 1 THEN
        SET p_mensaje = 'Este partido ya tiene un resultado publicado: el marcador en vivo ya no se puede modificar.';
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

    -- NUEVO: con un resultado publicado el marcador en vivo ya no se toca
    IF fn_partido_tiene_resultado(p_id_partido) = 1 THEN
        SET p_mensaje = 'Este partido ya tiene un resultado publicado: el marcador en vivo ya no se puede modificar.';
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

DROP PROCEDURE IF EXISTS `sp_resultado_publicar`$$
CREATE PROCEDURE `sp_resultado_publicar`(
    IN  p_id_partido         INT UNSIGNED,
    IN  p_id_jugador_local   INT UNSIGNED,
    IN  p_id_rival           INT UNSIGNED,
    IN  p_calificacion_rival DECIMAL(3,1),
    IN  p_comentario         VARCHAR(1000),
    IN  p_sets               JSON,
    OUT p_id_resultado       INT UNSIGNED,
    OUT p_exito              TINYINT,
    OUT p_mensaje            VARCHAR(255),
    OUT p_estado             VARCHAR(60)
)
proc: BEGIN
    DECLARE v_id_publicado INT UNSIGNED;
    DECLARE v_horas_limite DECIMAL(20,8);
    DECLARE v_fecha_limite DATETIME;
    DECLARE v_id_liga      INT UNSIGNED DEFAULT NULL;
    DECLARE v_sets_mios    INT DEFAULT 0;
    DECLARE v_sets_rival   INT DEFAULT 0;
    DECLARE v_sets_empate  INT DEFAULT 0;
    DECLARE v_existente    INT DEFAULT 0;
    DECLARE v_necesarios   INT DEFAULT 3;
    DECLARE v_estado_partido VARCHAR(120) DEFAULT NULL;
    DECLARE v_inicio_partido DATETIME DEFAULT NULL;
    DECLARE v_horas_juego    DECIMAL(20,8) DEFAULT 6;   

    SET p_exito = 0; SET p_estado = NULL; SET p_id_resultado = NULL;

    
    -- NUEVO (10): solo se publica en partidos confirmados y hasta X horas después del inicio
    SELECT ep.codigo, TIMESTAMP(p.fecha_partido, IFNULL(p.hora_partido, '00:00:00'))
      INTO v_estado_partido, v_inicio_partido
    FROM partido p INNER JOIN maestro ep ON ep.id_maestro = p.id_estado
    WHERE p.id_partido = p_id_partido AND p.estado = 1;
    SELECT IFNULL(MAX(valor_numerico), 6) INTO v_horas_juego FROM maestro WHERE codigo = 'CFG_HORAS_LIMITE_SIN_JUGAR' AND estado = 1;
    IF v_estado_partido IS NULL OR v_estado_partido <> 'ESTADO_CONFIRMADO' THEN
        SET p_mensaje = IF(v_estado_partido = 'ESTADO_NO_JUGADO',
            'Este partido quedó como No jugado: nadie colocó el resultado a tiempo.',
            'Este partido ya no admite resultados.');
        LEAVE proc;
    END IF;
    -- Si se jugó en vivo, el plazo cuenta desde que terminó el marcador en vivo
    IF v_inicio_partido IS NOT NULL
       AND (UTC_TIMESTAMP() - INTERVAL 5 HOUR) > v_inicio_partido + INTERVAL v_horas_juego HOUR
       AND NOT EXISTS (SELECT 1 FROM partido_en_vivo v WHERE v.id_partido = p_id_partido
                         AND (v.estado_vivo = 'EN_JUEGO'
                              OR (v.estado_vivo = 'FINALIZADO' AND v.fecha_fin > NOW() - INTERVAL v_horas_juego HOUR))) THEN
        SET p_mensaje = CONCAT('El plazo para colocar el resultado venció (', FLOOR(v_horas_juego), ' horas después del inicio).');
        LEAVE proc;
    END IF;

    -- NUEVO: con el marcador en vivo en juego no se coloca un resultado manual (se termina el vivo primero)
    IF EXISTS (SELECT 1 FROM partido_en_vivo WHERE id_partido = p_id_partido AND estado_vivo = 'EN_JUEGO') THEN
        SET p_mensaje = 'El partido esta en vivo. Termina la transmision en vivo para poder colocar el resultado.';
        LEAVE proc;
    END IF;

    SELECT COUNT(*) INTO v_existente FROM resultado WHERE id_partido = p_id_partido AND estado = 1;
    IF v_existente > 0 THEN
        SET p_mensaje = 'Este partido ya tiene un resultado publicado. Revísalo o confírmalo desde el partido.';
        LEAVE proc;
    END IF;

    
    SELECT id_liga, CEIL(num_sets / 2) INTO v_id_liga, v_necesarios FROM partido WHERE id_partido = p_id_partido;
    IF v_id_liga IS NOT NULL THEN
        IF p_sets IS NOT NULL THEN
            SELECT COALESCE(SUM(jt.mi > jt.ri), 0),
                   COALESCE(SUM(jt.ri > jt.mi), 0),
                   COALESCE(SUM(jt.mi = jt.ri AND jt.mi > 0), 0)
              INTO v_sets_mios, v_sets_rival, v_sets_empate
            FROM JSON_TABLE(p_sets, '$[*]' COLUMNS (
                    mi INT PATH '$.mi_puntaje',
                    ri INT PATH '$.puntaje_rival')) AS jt;
        END IF;
        IF v_sets_empate > 0
           OR NOT ((v_sets_mios = v_necesarios AND v_sets_rival < v_necesarios)
                OR (v_sets_rival = v_necesarios AND v_sets_mios < v_necesarios)) THEN
            SET p_mensaje = CONCAT('Partido de liga: el ganador debe tener exactamente ', v_necesarios, ' sets.');
            LEAVE proc;
        END IF;
    END IF;

    SELECT id_maestro     INTO v_id_publicado FROM maestro WHERE codigo = 'RES_PUBLICADO'             AND estado = 1 LIMIT 1;
    SELECT valor_numerico INTO v_horas_limite  FROM maestro WHERE codigo = 'CFG_HORAS_LIMITE_REVISION' AND estado = 1 LIMIT 1;
    SET v_fecha_limite = DATE_ADD(NOW(), INTERVAL v_horas_limite HOUR);

    INSERT INTO resultado (id_partido, id_jugador_local, id_jugador_visitante, id_estado_confirmacion,
                           viajes_revision, id_ultimo_editor, calificacion_rival, comentario_rival,
                           fecha_publicacion, fecha_limite_confirmacion, estado,
                           fecha_creacion, creado_por_usuario)
    VALUES (p_id_partido, p_id_jugador_local, p_id_rival, v_id_publicado,
            0, p_id_jugador_local, NULLIF(p_calificacion_rival, 0), p_comentario,
            NOW(), v_fecha_limite, 1, NOW(), p_id_jugador_local);

    SET p_id_resultado = LAST_INSERT_ID();

    IF p_sets IS NOT NULL THEN
        INSERT INTO resultado_set (id_resultado, numero_set, puntos_local, puntos_visitante,
                                   estado, fecha_creacion, creado_por_usuario)
        SELECT p_id_resultado, jt.numero_set, jt.puntos_local, jt.puntos_visitante, 1, NOW(), p_id_jugador_local
        FROM JSON_TABLE(p_sets, '$[*]' COLUMNS (
                numero_set       FOR ORDINALITY,
                puntos_local     TINYINT PATH '$.mi_puntaje',
                puntos_visitante TINYINT PATH '$.puntaje_rival')) AS jt;
    END IF;

    CALL sp_notificacion_resultado_publicado(p_id_resultado, p_id_jugador_local);   

    SET p_exito   = 1;
    SET p_mensaje = 'Resultado publicado.';
    SET p_estado  = 'RES_PUBLICADO';
END$$

DELIMITER ;
