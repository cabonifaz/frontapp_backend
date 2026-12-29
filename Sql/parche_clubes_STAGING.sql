-- Clubes (APP-AVO-064 / 065): catalogo de clubes y club al que pertenezco (socio, opcional)
--
-- * Tabla nueva club (58 clubes, tomados de las canchas reales: un club con varias sedes cuenta una vez).
-- * usuario.id_club (opcional): el club del que es socio.
-- * sp_club_listar (nuevo), sp_usuario_actualizar_club (nuevo).
-- * sp_usuario_obtener_mis_datos: devuelve tambien el club (incluye el genero del parche anterior).
-- * sp_usuario_eliminar_cuenta: al eliminar la cuenta tambien quita el club y los deportes elegidos.
--
-- Ejecutar DESPUES de parche_genero y parche_deportes. Se puede ejecutar mas de una vez.
-- Los clubes quedan sin foto ni datos extra: se llenan despues.

USE AvoSportsDB_Staging;

CREATE TABLE IF NOT EXISTS `club` (
  `id_club` int unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `departamento` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` tinyint(1) NOT NULL DEFAULT '1',
  `fecha_creacion` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_club`),
  UNIQUE KEY `uq_club_nombre` (`nombre`,`departamento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- usuario.id_club (solo si todavia no existe)
SET @existe = (SELECT COUNT(*) FROM information_schema.columns
               WHERE table_schema = DATABASE() AND table_name = 'usuario' AND column_name = 'id_club');
SET @ddl = IF(@existe = 0,
  'ALTER TABLE usuario ADD COLUMN id_club int unsigned NULL AFTER id_mano_dominante, ADD KEY fk_usuario_club (id_club), ADD CONSTRAINT fk_usuario_club FOREIGN KEY (id_club) REFERENCES club (id_club)',
  'SELECT 1');
PREPARE ddl_stmt FROM @ddl;
EXECUTE ddl_stmt;
DEALLOCATE PREPARE ddl_stmt;

INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club de Regatas Lima', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Rinconada Country Club', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Country Club de Villa', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Country Club La Planicie', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Tennis Las Terrazas Miraflores', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Civil Centro Cultural Deportivo Lima', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Club Aviación de Paleta Frontón', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Club La Arboleda', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Country Club El Bosque', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Cultural y Deporte de Alfonso Cobian', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Deportiva Cultural Kusi', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Deportiva Militar del Perú (ADEMIL Perú)', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Paleta Frontón Guardia Civil', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Real Club de Lima', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Barranco Tennis Club', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Centro Naval del Perú', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Circolo Sportivo Italiano', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club de Paleta Frontón Chorrillos', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club de Paleta Frontón La Heroica', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club de Paleta Frontón Puerta Verde', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club de Paleta Frontón Rosa Toro', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Deportivo Real Covima', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Frontón ADEPA', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Frontón Villa María', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Germania', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Lobo de Mar', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Petroperú', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Regatas Unión', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Social y Deportes Punta Negra', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Waikiki', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Cooperativa de Servicios Especiales Tambo de Monterrico', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Frontón Country Club Balneario Santa Rosa', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Jockey Club del Perú', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Lima Cricket & Football Club', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Sociedad de Tiro Almirante Miguel Grau Bellavista N° 2', 'Lima y Callao');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Internacional Arequipa', 'Arequipa');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Sillar Arequipa', 'Arequipa');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Club Hunter Frontón', 'Arequipa');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Cayma', 'Arequipa');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Quinta Tristán', 'Arequipa');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Golf y Country Club de Trujillo', 'La Libertad');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Deportivo de Paleta Frontón Virú', 'La Libertad');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Country Club de Piura', 'Piura');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Grau', 'Piura');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Jockey Club de Chiclayo', 'Lambayeque');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Internacional Cusco', 'Cusco');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Deportivo Imperial', 'Cusco');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Cardinals Club Quillabamba', 'Cusco');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Ciudad del Lago', 'Puno');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Deportivo Paleta Frontón Juliaca', 'Puno');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Huacho Paleta Frontón', 'Huacho');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Deportivo Sagitario Chincha', 'Chincha');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Club Paleta Frontón Ilo', 'Ilo');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Deportiva de Paleta Frontón Moquegua', 'Moquegua');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Paleta Frontón Tumbes', 'Tumbes');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Country Club Los Huancas', 'Centro');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Club Lawn Tennis y Ajedrez', 'Huanuco');
INSERT IGNORE INTO club (nombre, departamento) VALUES ('Asociación Deportiva de Paleta Frontón', 'Ucayali');

DELIMITER $$

DROP PROCEDURE IF EXISTS `sp_club_listar`$$
CREATE PROCEDURE `sp_club_listar`()
BEGIN
    -- 'descripcion' repite el departamento para reutilizar el filtro de la app
    SELECT id_club, nombre, departamento, departamento AS descripcion
    FROM club
    WHERE estado = 1
    ORDER BY departamento <> 'Lima y Callao', departamento, nombre;
END$$

DROP PROCEDURE IF EXISTS `sp_usuario_actualizar_club`$$
CREATE PROCEDURE `sp_usuario_actualizar_club`(
    IN  p_id_usuario INT UNSIGNED,
    IN  p_id_club    INT UNSIGNED,      -- NULL = no pertenezco a ningun club
    OUT p_exito      TINYINT,
    OUT p_mensaje    VARCHAR(255)
)
BEGIN
    IF p_id_club IS NOT NULL AND NOT EXISTS (SELECT 1 FROM club WHERE id_club = p_id_club AND estado = 1) THEN
        SET p_exito = 0; SET p_mensaje = 'Club no válido.';
    ELSE
        UPDATE usuario
        SET id_club = p_id_club,
            fecha_modificacion = NOW(),
            modificado_por_usuario = p_id_usuario
        WHERE id_usuario = p_id_usuario AND estado = 1;
        SET p_exito = 1; SET p_mensaje = 'Club actualizado.';
    END IF;
END$$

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
              LIMIT 1) AS genero,
           u.id_club,
           cl.nombre AS club
    FROM usuario u
    LEFT JOIN maestro mm ON mm.id_maestro = u.id_mano_dominante
    LEFT JOIN club cl ON cl.id_club = u.id_club
    WHERE u.id_usuario = p_id_usuario AND u.estado = 1;
END$$

DROP PROCEDURE IF EXISTS `sp_usuario_eliminar_cuenta`$$
CREATE PROCEDURE sp_usuario_eliminar_cuenta(
    IN  p_id_usuario INT UNSIGNED,
    OUT p_exito      TINYINT,
    OUT p_mensaje    VARCHAR(255)
)
proc: BEGIN
    DECLARE v_existe     INT DEFAULT 0;
    DECLARE v_admin      TINYINT DEFAULT 0;
    DECLARE v_cancelado  INT UNSIGNED;
    DECLARE v_retirado   INT UNSIGNED;
    DECLARE v_rechazado  INT UNSIGNED;
    DECLARE v_clase_canc INT UNSIGNED;
    DECLARE v_insc_ret   INT UNSIGNED;
    DECLARE v_deporte    INT UNSIGNED;
    DECLARE v_fin        TINYINT DEFAULT 0;
    DECLARE v_reg        INT DEFAULT 0;
    DECLARE cur_dep CURSOR FOR
        SELECT DISTINCT id_deporte FROM usuario_deporte WHERE id_usuario = p_id_usuario;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = 1;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SET p_exito = 0;
        SET p_mensaje = 'No se pudo eliminar la cuenta. Intenta nuevamente.';
    END;

    SET p_exito = 0;

    SELECT COUNT(*), IFNULL(MAX(es_admin), 0) INTO v_existe, v_admin
    FROM usuario WHERE id_usuario = p_id_usuario AND estado = 1;

    IF v_existe = 0 THEN
        SET p_mensaje = 'La cuenta no existe o ya fue eliminada.'; LEAVE proc;
    END IF;
    IF v_admin = 1 THEN
        SET p_mensaje = 'Las cuentas de administrador no se pueden eliminar desde la app.'; LEAVE proc;
    END IF;

    SELECT id_maestro INTO v_cancelado  FROM maestro WHERE codigo = 'ESTADO_CANCELADO' AND estado = 1 LIMIT 1;
    SELECT id_maestro INTO v_retirado   FROM maestro WHERE codigo = 'PART_RETIRADO'    AND estado = 1 LIMIT 1;
    SELECT id_maestro INTO v_rechazado  FROM maestro WHERE codigo = 'PART_RECHAZADO'   AND estado = 1 LIMIT 1;
    SELECT id_maestro INTO v_clase_canc FROM maestro WHERE codigo = 'CLASE_CANCELADA'  AND estado = 1 LIMIT 1;
    SELECT id_maestro INTO v_insc_ret   FROM maestro WHERE codigo = 'INSC_RETIRADA'    AND estado = 1 LIMIT 1;

    START TRANSACTION;

    -- 1) Partidos abiertos: se cancelan los suyos (y los singles donde juega); en dobles ajenos se retira
    UPDATE partido p
    INNER JOIN partido_participante pp ON pp.id_partido = p.id_partido AND pp.id_usuario = p_id_usuario AND pp.estado = 1
    INNER JOIN maestro mp ON mp.id_maestro = pp.id_estado_participante
    INNER JOIN maestro ep ON ep.id_maestro = p.id_estado
                         AND ep.codigo IN ('ESTADO_BUSCANDO', 'ESTADO_PENDIENTE', 'ESTADO_CONFIRMADO')
    INNER JOIN maestro tj ON tj.id_maestro = p.id_tipo_juego
    SET p.id_estado = v_cancelado, p.fecha_modificacion = NOW()
    WHERE p.id_creador = p_id_usuario
       OR (tj.codigo = 'JUEGO_1VS1' AND mp.codigo IN ('PART_CREADOR', 'PART_ACEPTADO'));

    UPDATE partido_participante pp
    INNER JOIN maestro mp ON mp.id_maestro = pp.id_estado_participante
                         AND mp.codigo IN ('PART_CREADOR', 'PART_ACEPTADO', 'PART_INVITADO', 'PART_POSTULANTE')
    INNER JOIN partido p  ON p.id_partido = pp.id_partido
    INNER JOIN maestro ep ON ep.id_maestro = p.id_estado
                         AND ep.codigo IN ('ESTADO_BUSCANDO', 'ESTADO_PENDIENTE', 'ESTADO_CONFIRMADO')
    SET pp.id_estado_participante = IF(mp.codigo IN ('PART_CREADOR', 'PART_ACEPTADO'), v_retirado, v_rechazado),
        pp.fecha_modificacion = NOW()
    WHERE pp.id_usuario = p_id_usuario AND pp.estado = 1;

    UPDATE partido_foto SET estado = 0, fecha_modificacion = NOW() WHERE id_usuario = p_id_usuario;
    DELETE FROM partido_en_vivo_delegado WHERE id_usuario = p_id_usuario OR id_otorgado_por = p_id_usuario;

    -- 2) Clases pendientes
    UPDATE clase c
    INNER JOIN maestro ec ON ec.id_maestro = c.id_estado AND ec.codigo IN ('CLASE_SOLICITADA', 'CLASE_ACEPTADA')
    SET c.id_estado = v_clase_canc, c.fecha_modificacion = NOW()
    WHERE c.id_alumno = p_id_usuario OR c.id_profesor = p_id_usuario;
    UPDATE clase SET comentario = NULL WHERE id_alumno = p_id_usuario;
    UPDATE resultado SET comentario_rival = NULL WHERE creado_por_usuario = p_id_usuario;

    -- 3) Ligas: se retira (el historial de partidos queda anónimo)
    UPDATE liga_inscripcion
    SET id_estado_inscripcion = v_insc_ret, fecha_modificacion = NOW()
    WHERE id_usuario = p_id_usuario OR id_companero = p_id_usuario;

    -- 4) Datos personales y relaciones
    DELETE FROM usuario_cuestionario
    WHERE id_usuario_deporte IN (SELECT id_usuario_deporte FROM usuario_deporte WHERE id_usuario = p_id_usuario);
    DELETE FROM usuario_profesor_info WHERE id_usuario = p_id_usuario;
    DELETE FROM usuario_push_token    WHERE id_usuario = p_id_usuario;
    DELETE FROM usuario_deporte_elegido WHERE id_usuario = p_id_usuario;
    DELETE FROM amistad               WHERE id_usuario_solicitante = p_id_usuario OR id_usuario_receptor = p_id_usuario;
    DELETE FROM seguimiento           WHERE id_seguidor = p_id_usuario OR id_seguido = p_id_usuario;
    DELETE FROM notificacion          WHERE id_usuario = p_id_usuario;
    UPDATE notificacion SET id_actor = NULL WHERE id_actor = p_id_usuario;

    -- 5) Perfil deportivo fuera del ranking
    UPDATE usuario_deporte SET estado = 0, fecha_modificacion = NOW() WHERE id_usuario = p_id_usuario;

    -- 6) Cuenta anonimizada y desactivada
    UPDATE usuario
    SET nombre = 'Usuario', apellidos = 'eliminado',
        correo = CONCAT('eliminado_', id_usuario, '@eliminado.invalid'),
        contrasena_hash = NULL, telefono = NULL, fecha_nacimiento = NULL, sobre_mi = NULL,
        direccion = NULL, foto_perfil_url = NULL, id_mano_dominante = NULL,
        es_profesor = 0, id_club = NULL, estado = 0, fecha_modificacion = NOW()
    WHERE id_usuario = p_id_usuario;

    COMMIT;

    -- 7) Recalcular posiciones del ranking en sus deportes
    OPEN cur_dep;
    dep: LOOP
        FETCH cur_dep INTO v_deporte;
        IF v_fin = 1 THEN LEAVE dep; END IF;
        CALL sp_ranking_recalcular(v_deporte, v_reg);
    END LOOP;
    CLOSE cur_dep;

    SET p_exito = 1;
    SET p_mensaje = 'Tu cuenta fue eliminada.';
END$$

DELIMITER ;

-- Verificacion: debe dar 58 clubes
SELECT COUNT(*) AS clubes FROM club WHERE estado = 1;
