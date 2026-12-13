-- =====================================================
-- 2. FUNCIONES, PROCEDIMIENTOS Y VISTAS (VeloForge)
-- =====================================================

DELIMITER //

-- -----------------------------------------------------
-- FUNCIONES
-- -----------------------------------------------------

-- Atributo derivado /presupuestoTotal de Encargo
-- Atributo derivado /presupuestoTotal de Encargo
CREATE OR REPLACE FUNCTION fPresupuestoTotalEncargo(p_encargoId INT)
RETURNS DECIMAL(10, 2)
BEGIN
    DECLARE v_total DECIMAL(10, 2);

    SET v_total = (
        SELECT SUM(precioAcordado)
        FROM LineasEncargo
        WHERE encargoId = p_encargoId
    );

    IF (v_total IS NULL) THEN
        SET v_total = 0.00;
    END IF;

    RETURN v_total;
END //

-- Atributo derivado /fechaCaducidadGarantia de LineaEncargo (RN-04: fechaFactura + 3 años)
CREATE OR REPLACE FUNCTION fFechaCaducidadGarantia(p_lineaEncargoId INT)
RETURNS DATE
BEGIN
    RETURN (
        SELECT DATE_ADD(e.fechaFactura, INTERVAL 3 YEAR)
        FROM Encargos e
        JOIN LineasEncargo l ON e.id = l.encargoId
        WHERE l.id = p_lineaEncargoId
    );
END //

-- Atributo derivado /costeTotal de PedidoMaterial
CREATE OR REPLACE FUNCTION fCosteTotalPedido(p_pedidoMaterialId INT)
RETURNS DECIMAL(10, 2)
BEGIN
    DECLARE v_total DECIMAL(10, 2);

    SET v_total = (
        SELECT SUM(cantidad * precioCompraUnitario)
        FROM LineasPedidoMaterial
        WHERE pedidoMaterialId = p_pedidoMaterialId
    );

    IF (v_total IS NULL) THEN
        SET v_total = 0.00;
    END IF;

    RETURN v_total;
END //

-- RN-05: Comprueba si una bicicleta (LineaEncargo) admite devolución
-- (no personalizada y dentro de los 14 días naturales tras fechaEntregaReal)
CREATE OR REPLACE FUNCTION fAdmiteDevolucion(p_lineaEncargoId INT, p_fechaSolicitud DATE)
RETURNS BOOLEAN
BEGIN
    DECLARE v_personalizado BOOLEAN;
    DECLARE v_fechaEntrega DATE;

    SELECT l.esPersonalizado, e.fechaEntregaReal
    INTO v_personalizado, v_fechaEntrega
    FROM LineasEncargo l
    JOIN Encargos e ON l.encargoId = e.id
    WHERE l.id = p_lineaEncargoId;

    IF v_personalizado = FALSE
       AND v_fechaEntrega IS NOT NULL
       AND DATEDIFF(p_fechaSolicitud, v_fechaEntrega) >= 0
       AND DATEDIFF(p_fechaSolicitud, v_fechaEntrega) <= 14 THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END //

-- Coste total de los materiales consumidos en todas las líneas de un encargo (RI-09)
CREATE OR REPLACE FUNCTION fCosteMaterialesEncargo(p_encargoId INT)
RETURNS DECIMAL(10, 2)
BEGIN
    DECLARE v_total DECIMAL(10, 2);

    SET v_total = (
        SELECT SUM(cm.unidadesConsumidas * m.costeUnidad)
        FROM LineasEncargo l
        JOIN ConsumosMaterial cm ON l.id = cm.lineaEncargoId
        JOIN Materiales m ON cm.materialId = m.id
        WHERE l.encargoId = p_encargoId
    );

    IF (v_total IS NULL) THEN
        SET v_total = 0.00;
    END IF;

    RETURN v_total;
END //

-- Beneficio neto de un encargo: presupuesto total menos coste de materiales consumidos
CREATE OR REPLACE FUNCTION fBeneficioEncargo(p_encargoId INT)
RETURNS DECIMAL(10, 2)
BEGIN
    RETURN fPresupuestoTotalEncargo(p_encargoId) - fCosteMaterialesEncargo(p_encargoId);
END //

-- -----------------------------------------------------
-- PROCEDIMIENTOS ALMACENADOS
-- -----------------------------------------------------

-- Alta completa de un Cliente (Usuarios + Clientes + Direcciones)
CREATE OR REPLACE PROCEDURE alta_cliente(
    p_nombreCompleto VARCHAR(255),
    p_dni VARCHAR(15),
    p_email VARCHAR(255),
    p_contrasena VARCHAR(255),
    p_telefono VARCHAR(20),
    p_clubOFederacion VARCHAR(255),
    p_preferenciaMaterial VARCHAR(100),
    p_calle VARCHAR(255),
    p_numero VARCHAR(20),
    p_ciudad VARCHAR(100),
    p_codigoPostal VARCHAR(10),
    p_provincia VARCHAR(100)
)
BEGIN
    DECLARE v_usuarioId INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error al dar de alta al cliente';
    END;

    START TRANSACTION;

    INSERT INTO Usuarios (nombreCompleto, dni, email, contrasena, telefono)
    VALUES (p_nombreCompleto, p_dni, p_email, p_contrasena, p_telefono);

    SET v_usuarioId = LAST_INSERT_ID();

    INSERT INTO Clientes (usuarioId, clubOFederacion, preferenciaMaterial)
    VALUES (v_usuarioId, p_clubOFederacion, p_preferenciaMaterial);

    INSERT INTO Direcciones (calle, numero, ciudad, codigoPostal, provincia, usuarioId, proveedorId)
    VALUES (p_calle, p_numero, p_ciudad, p_codigoPostal, p_provincia, v_usuarioId, NULL);

    COMMIT;
END //

-- Alta completa de un Especialista (Usuarios + Especialistas + Direcciones)
CREATE OR REPLACE PROCEDURE alta_especialista(
    p_nombreCompleto VARCHAR(255),
    p_dni VARCHAR(15),
    p_email VARCHAR(255),
    p_contrasena VARCHAR(255),
    p_telefono VARCHAR(20),
    p_especialidad VARCHAR(100),
    p_anosExperiencia INT,
    p_biografia TEXT,
    p_calle VARCHAR(255),
    p_numero VARCHAR(20),
    p_ciudad VARCHAR(100),
    p_codigoPostal VARCHAR(10),
    p_provincia VARCHAR(100)
)
BEGIN
    DECLARE v_usuarioId INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error al dar de alta al especialista';
    END;

    START TRANSACTION;

    INSERT INTO Usuarios (nombreCompleto, dni, email, contrasena, telefono)
    VALUES (p_nombreCompleto, p_dni, p_email, p_contrasena, p_telefono);

    SET v_usuarioId = LAST_INSERT_ID();

    INSERT INTO Especialistas (usuarioId, especialidad, anosExperiencia, biografia)
    VALUES (v_usuarioId, p_especialidad, p_anosExperiencia, p_biografia);

    INSERT INTO Direcciones (calle, numero, ciudad, codigoPostal, provincia, usuarioId, proveedorId)
    VALUES (p_calle, p_numero, p_ciudad, p_codigoPostal, p_provincia, v_usuarioId, NULL);

    COMMIT;
END //

-- Alta completa de un Proveedor (Proveedores + Direcciones)
CREATE OR REPLACE PROCEDURE alta_proveedor(
    p_nombreEmpresa VARCHAR(255),
    p_cif VARCHAR(15),
    p_telefono VARCHAR(20),
    p_email VARCHAR(255),
    p_plazoEntregaMedio INT,
    p_costeMinimoPedido DECIMAL(10, 2),
    p_esHomologado BOOLEAN,
    p_calle VARCHAR(255),
    p_numero VARCHAR(20),
    p_ciudad VARCHAR(100),
    p_codigoPostal VARCHAR(10),
    p_provincia VARCHAR(100)
)
BEGIN
    DECLARE v_proveedorId INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error al dar de alta al proveedor';
    END;

    START TRANSACTION;

    INSERT INTO Proveedores (nombreEmpresa, cif, telefono, email, plazoEntregaMedio, costeMinimoPedido, esHomologado)
    VALUES (p_nombreEmpresa, p_cif, p_telefono, p_email, p_plazoEntregaMedio, p_costeMinimoPedido, p_esHomologado);

    SET v_proveedorId = LAST_INSERT_ID();

    INSERT INTO Direcciones (calle, numero, ciudad, codigoPostal, provincia, usuarioId, proveedorId)
    VALUES (p_calle, p_numero, p_ciudad, p_codigoPostal, p_provincia, NULL, v_proveedorId);

    COMMIT;
END //

-- Registrar consumo de material en una línea de encargo y descontar del stock actual
CREATE OR REPLACE PROCEDURE registrar_consumo_material(
    p_lineaEncargoId INT,
    p_materialId INT,
    p_unidades DOUBLE
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error al registrar el consumo de material';
    END;

    START TRANSACTION;

    INSERT INTO ConsumosMaterial (lineaEncargoId, materialId, unidadesConsumidas)
    VALUES (p_lineaEncargoId, p_materialId, p_unidades);

    UPDATE Materiales
    SET stockActual = stockActual - p_unidades
    WHERE id = p_materialId;

    COMMIT;
END //

-- Marcar un pedido de material como recibido y sumar las cantidades al stock del almacén
CREATE OR REPLACE PROCEDURE recibir_pedido_material(
    p_pedidoMaterialId INT,
    p_fechaRecepcion DATE
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error al recibir el pedido de material';
    END;

    START TRANSACTION;

    IF p_fechaRecepcion IS NULL THEN
        SET p_fechaRecepcion = CURDATE();
    END IF;

    UPDATE PedidosMaterial
    SET fechaRecepcion = p_fechaRecepcion
    WHERE id = p_pedidoMaterialId;

    UPDATE Materiales m
    JOIN LineasPedidoMaterial lp ON m.id = lp.materialId
    SET m.stockActual = m.stockActual + lp.cantidad
    WHERE lp.pedidoMaterialId = p_pedidoMaterialId;

    COMMIT;
END //

-- Alta de un nuevo envío para un encargo
CREATE OR REPLACE PROCEDURE alta_nuevo_envio(
    p_encargoId INT,
    p_direccionId INT,
    p_numeroSeguimiento VARCHAR(50),
    p_empresaTransporte VARCHAR(100),
    p_costeEnvio DECIMAL(10, 2),
    p_metodoEnvio VARCHAR(50),
    p_fechaEstimadaEntrega DATE
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error al crear el envío';
    END;

    START TRANSACTION;

    INSERT INTO Envios (
        encargoId, direccionId, numeroSeguimiento, empresaTransporte,
        costeEnvio, metodoEnvio, estadoEnvio, fechaEstimadaEntrega
    )
    VALUES (
        p_encargoId, p_direccionId, p_numeroSeguimiento, p_empresaTransporte,
        p_costeEnvio, p_metodoEnvio, 'En preparación', p_fechaEstimadaEntrega
    );

    COMMIT;
END //

DELIMITER ;

-- -----------------------------------------------------
-- VISTAS
-- -----------------------------------------------------

-- Resumen económico y operativo de cada encargo
CREATE OR REPLACE VIEW vResumenEncargos AS
SELECT
    e.id AS encargoId,
    uc.nombreCompleto AS cliente,
    ue.nombreCompleto AS especialista,
    e.fechaEncargo,
    e.fechaEntregaEstimada,
    e.fechaEntregaReal,
    e.estado,
    fPresupuestoTotalEncargo(e.id) AS presupuestoTotal,
    fCosteMaterialesEncargo(e.id) AS costeMateriales,
    fBeneficioEncargo(e.id) AS beneficioNeto
FROM Encargos e
JOIN Usuarios uc ON e.clienteId = uc.id
JOIN Usuarios ue ON e.especialistaId = ue.id;

-- Alertas de reposición: materiales cuyo stock actual está por debajo del mínimo (RF-06)
CREATE OR REPLACE VIEW vAlertasReposicion AS
SELECT
    m.id AS materialId,
    m.nombre,
    m.stockActual,
    m.stockMinimo,
    (m.stockMinimo - m.stockActual) AS unidadesFaltantes,
    m.esCritico,
    u.pasillo,
    u.estanteria,
    u.gaveta
FROM Materiales m
JOIN UbicacionesAlmacen u ON m.ubicacionAlmacenId = u.id
WHERE m.stockActual < m.stockMinimo;

-- Garantías estructurales de cada bicicleta fabricada (RN-04)
CREATE OR REPLACE VIEW vGarantiasBicicletas AS
SELECT
    l.id AS lineaEncargoId,
    l.encargoId,
    l.numeroSerieBastidor,
    mo.nombreComercial AS modelo,
    e.fechaFactura,
    fFechaCaducidadGarantia(l.id) AS fechaCaducidadGarantia
FROM LineasEncargo l
JOIN Encargos e ON l.encargoId = e.id
JOIN Modelos mo ON l.modeloId = mo.id;