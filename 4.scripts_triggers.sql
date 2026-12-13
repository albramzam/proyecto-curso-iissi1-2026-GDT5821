DELIMITER //

CREATE OR REPLACE TRIGGER t_rn01_limite_carga
BEFORE INSERT ON Encargos
FOR EACH ROW
BEGIN
    DECLARE v_activos INT;

    IF NEW.estado IN ('Diseño', 'Fabricación') THEN
        SELECT COUNT(*)
        INTO v_activos
        FROM Encargos
        WHERE especialistaId = NEW.especialistaId
          AND estado IN ('Diseño', 'Fabricación');

        IF v_activos >= 3 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'RN-01: El especialista ya tiene 3 encargos activos en Diseño o Fabricación.';
        END IF;
    END IF;
END //

DELIMITER ;


DELIMITER //

CREATE OR REPLACE TRIGGER t_rn02a_material_critico_homologado
BEFORE INSERT ON LineasPedidoMaterial
FOR EACH ROW
BEGIN
    DECLARE v_esCritico BOOLEAN;
    DECLARE v_esHomologado BOOLEAN;

    SELECT esCritico
    INTO v_esCritico
    FROM Materiales
    WHERE id = NEW.materialId;

    SELECT p.esHomologado
    INTO v_esHomologado
    FROM PedidosMaterial pm
    JOIN Proveedores p ON pm.proveedorId = p.id
    WHERE pm.id = NEW.pedidoMaterialId;

    IF v_esCritico = TRUE AND v_esHomologado = FALSE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'RN-02a: Un material crítico solo puede pedirse a un proveedor homologado.';
    END IF;
END //

DELIMITER ;


DELIMITER //

CREATE OR REPLACE TRIGGER t_rn02b_certificado_conforme
BEFORE INSERT ON ConsumosMaterial
FOR EACH ROW
BEGIN
    DECLARE v_esCritico BOOLEAN;
    DECLARE v_certificadoConforme BOOLEAN;

    SELECT esCritico, certificadoConforme
    INTO v_esCritico, v_certificadoConforme
    FROM Materiales
    WHERE id = NEW.materialId;

    IF v_esCritico = TRUE AND v_certificadoConforme = FALSE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'RN-02b: No se puede consumir un material crítico sin certificado conforme.';
    END IF;
END //

DELIMITER ;


DELIMITER //

CREATE OR REPLACE TRIGGER t_rn03_checklist
AFTER INSERT ON ChecklistsCalidad
FOR EACH ROW
BEGIN
    DECLARE v_encargoId INT;

    SELECT encargoId
    INTO v_encargoId
    FROM LineasEncargo
    WHERE id = NEW.lineaEncargoId;

    IF NEW.alineacionLaserMm < 0.2
       AND NEW.paresAprieteValidados = TRUE
       AND NEW.sinDefectosSuperficiales = TRUE THEN
        UPDATE LineasEncargo
        SET controlCalidadSuperado = TRUE
        WHERE id = NEW.lineaEncargoId;
    ELSE
        UPDATE LineasEncargo
        SET controlCalidadSuperado = FALSE
        WHERE id = NEW.lineaEncargoId;

        UPDATE Encargos
        SET estado = 'En Revisión de Banco'
        WHERE id = v_encargoId;
    END IF;
END //

DELIMITER ;


DELIMITER //

CREATE OR REPLACE TRIGGER t_rn03_calidad_encargo
BEFORE UPDATE ON Encargos
FOR EACH ROW
BEGIN
    DECLARE v_totalLineas INT;
    DECLARE v_sinSuperar INT;

    IF NEW.estado IN ('Listo para Entrega', 'Completado') THEN
        SELECT COUNT(*)
        INTO v_totalLineas
        FROM LineasEncargo
        WHERE encargoId = NEW.id;

        SELECT COUNT(*)
        INTO v_sinSuperar
        FROM LineasEncargo
        WHERE encargoId = NEW.id
          AND controlCalidadSuperado = FALSE;

        IF v_totalLineas = 0 OR v_sinSuperar > 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'RN-03: Todas las bicicletas del encargo deben superar el control de calidad.';
        END IF;
    END IF;
END //

DELIMITER ;


DELIMITER //

CREATE OR REPLACE TRIGGER t_rn06_libro_geometria
BEFORE INSERT ON LineasEncargo
FOR EACH ROW
BEGIN
    DECLARE v_libroId INT;
    DECLARE v_activo BOOLEAN;

    IF NEW.esPersonalizado = FALSE THEN
        SELECT m.libroGeometriaId, lg.activo
        INTO v_libroId, v_activo
        FROM Modelos m
        LEFT JOIN LibrosGeometria lg ON m.libroGeometriaId = lg.id
        WHERE m.id = NEW.modeloId;

        IF v_libroId IS NULL OR v_activo = FALSE THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'RN-06: Una bicicleta no personalizada requiere un modelo con libro de geometrías activo.';
        END IF;
    ELSE
        IF NEW.cotasAjustadas IS NULL OR NEW.cotasAjustadas = '' THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'RN-06: Una bicicleta personalizada debe indicar sus cotas ajustadas.';
        END IF;
    END IF;
END //

DELIMITER ;