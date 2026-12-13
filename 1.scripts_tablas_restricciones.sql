DROP TABLE IF EXISTS LineasPedidoMaterial;
DROP TABLE IF EXISTS PedidosMaterial;
DROP TABLE IF EXISTS ConsumosMaterial;
DROP TABLE IF EXISTS Materiales;
DROP TABLE IF EXISTS UbicacionesAlmacen;
DROP TABLE IF EXISTS Envios;
DROP TABLE IF EXISTS ChecklistsCalidad;
DROP TABLE IF EXISTS LineasEncargo;
DROP TABLE IF EXISTS Encargos;
DROP TABLE IF EXISTS Modelos;
DROP TABLE IF EXISTS LibrosGeometria;
DROP TABLE IF EXISTS Direcciones;
DROP TABLE IF EXISTS Proveedores;
DROP TABLE IF EXISTS Gerentes;
DROP TABLE IF EXISTS Especialistas;
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Usuarios;


CREATE TABLE Usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombreCompleto VARCHAR(255) NOT NULL,
    dni VARCHAR(15) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    telefono VARCHAR(20) NOT NULL
);

CREATE TABLE Clientes (
    usuarioId INT PRIMARY KEY,
    clubOFederacion VARCHAR(255),
    preferenciaMaterial VARCHAR(100),
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Especialistas (
    usuarioId INT PRIMARY KEY,
    especialidad VARCHAR(100) NOT NULL,
    anosExperiencia INT NOT NULL CHECK (anosExperiencia >= 3), -- RN-07
    biografia TEXT,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Gerentes (
    usuarioId INT PRIMARY KEY,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


CREATE TABLE Proveedores (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombreEmpresa VARCHAR(255) NOT NULL,
    cif VARCHAR(15) UNIQUE NOT NULL,
    telefono VARCHAR(20) NOT NULL,
    email VARCHAR(255) NOT NULL,
    plazoEntregaMedio INT NOT NULL CHECK (plazoEntregaMedio > 0),
    costeMinimoPedido DECIMAL(10, 2) NOT NULL CHECK (costeMinimoPedido >= 0),
    esHomologado BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE Direcciones (
    id INT PRIMARY KEY AUTO_INCREMENT,
    calle VARCHAR(255) NOT NULL,
    numero VARCHAR(20) NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    codigoPostal VARCHAR(10) NOT NULL,
    provincia VARCHAR(100) NOT NULL,
    usuarioId INT,
    proveedorId INT UNIQUE,
    FOREIGN KEY (usuarioId) REFERENCES Usuarios(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (proveedorId) REFERENCES Proveedores(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    -- Restricción {XOR}: pertenece a un Usuario o a un Proveedor, nunca a ambos
    CHECK (
        (usuarioId IS NOT NULL AND proveedorId IS NULL) OR
        (usuarioId IS NULL AND proveedorId IS NOT NULL)
    )
);


CREATE TABLE LibrosGeometria (
    id INT PRIMARY KEY AUTO_INCREMENT,
    codigoPlantilla VARCHAR(50) UNIQUE NOT NULL,
    stackMm DOUBLE NOT NULL CHECK (stackMm > 0),
    reachMm DOUBLE NOT NULL CHECK (reachMm > 0),
    anguloDireccion DOUBLE NOT NULL CHECK (anguloDireccion > 0),
    anguloTuboSillin DOUBLE NOT NULL CHECK (anguloTuboSillin > 0),
    longitudVainasMm DOUBLE NOT NULL CHECK (longitudVainasMm > 0),
    activo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE Modelos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombreComercial VARCHAR(255) UNIQUE NOT NULL,
    disciplina VARCHAR(50) NOT NULL,
    tecnicaUnion VARCHAR(100) NOT NULL,
    precioBase DECIMAL(10, 2) NOT NULL CHECK (precioBase >= 0),
    stockDisponible INT NOT NULL DEFAULT 0 CHECK (stockDisponible >= 0),
    tiempoFabricacionDias INT NOT NULL CHECK (tiempoFabricacionDias > 0),
    descripcion TEXT,
    libroGeometriaId INT,
    FOREIGN KEY (libroGeometriaId) REFERENCES LibrosGeometria(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);


CREATE TABLE Encargos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    fechaEncargo DATE NOT NULL,
    fechaEntregaEstimada DATE NOT NULL,
    fechaEntregaReal DATE,
    fechaFactura DATE,
    estado VARCHAR(40) NOT NULL DEFAULT 'Diseño'
        CHECK (estado IN ('Diseño', 'Fabricación', 'Montaje', 'En Revisión de Banco', 'Listo para Entrega', 'Completado')),
    clienteId INT NOT NULL,
    especialistaId INT NOT NULL,
    FOREIGN KEY (clienteId) REFERENCES Clientes(usuarioId)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (especialistaId) REFERENCES Especialistas(usuarioId)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CHECK (fechaEntregaEstimada >= fechaEncargo)
);

CREATE TABLE LineasEncargo (
    id INT PRIMARY KEY AUTO_INCREMENT,
    encargoId INT NOT NULL,
    modeloId INT NOT NULL,
    precioAcordado DECIMAL(10, 2) NOT NULL CHECK (precioAcordado >= 0),
    numeroSerieBastidor VARCHAR(50) UNIQUE NOT NULL,
    esPersonalizado BOOLEAN NOT NULL DEFAULT FALSE,
    cotasAjustadas TEXT,
    controlCalidadSuperado BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (encargoId) REFERENCES Encargos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (modeloId) REFERENCES Modelos(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE ChecklistsCalidad (
    id INT PRIMARY KEY AUTO_INCREMENT,
    lineaEncargoId INT UNIQUE NOT NULL,
    alineacionLaserMm DOUBLE NOT NULL CHECK (alineacionLaserMm >= 0),
    paresAprieteValidados BOOLEAN NOT NULL,
    sinDefectosSuperficiales BOOLEAN NOT NULL,
    fechaInspeccion DATE NOT NULL,
    FOREIGN KEY (lineaEncargoId) REFERENCES LineasEncargo(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE Envios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    encargoId INT UNIQUE NOT NULL,
    direccionId INT NOT NULL,
    numeroSeguimiento VARCHAR(50) UNIQUE NOT NULL,
    empresaTransporte VARCHAR(100) NOT NULL,
    costeEnvio DECIMAL(10, 2) NOT NULL CHECK (costeEnvio >= 0),
    metodoEnvio VARCHAR(50) NOT NULL,
    estadoEnvio VARCHAR(30) NOT NULL DEFAULT 'En preparación'
        CHECK (estadoEnvio IN ('En preparación', 'En camino', 'Entregado')),
    fechaEstimadaEntrega DATE NOT NULL,
    FOREIGN KEY (encargoId) REFERENCES Encargos(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (direccionId) REFERENCES Direcciones(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);


CREATE TABLE UbicacionesAlmacen (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pasillo VARCHAR(20) NOT NULL,
    estanteria VARCHAR(20) NOT NULL,
    gaveta VARCHAR(20) NOT NULL,
    UNIQUE (pasillo, estanteria, gaveta)
);

CREATE TABLE Materiales (
    id INT PRIMARY KEY AUTO_INCREMENT,
    ubicacionAlmacenId INT NOT NULL,
    nombre VARCHAR(255) UNIQUE NOT NULL,
    especificacionTecnica VARCHAR(255) NOT NULL,
    stockActual DOUBLE NOT NULL DEFAULT 0 CHECK (stockActual >= 0),
    stockMinimo DOUBLE NOT NULL DEFAULT 0 CHECK (stockMinimo >= 0),
    costeUnidad DECIMAL(10, 2) NOT NULL CHECK (costeUnidad >= 0),
    certificadoCalidad VARCHAR(100),
    esCritico BOOLEAN NOT NULL DEFAULT FALSE,
    certificadoConforme BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (ubicacionAlmacenId) REFERENCES UbicacionesAlmacen(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE ConsumosMaterial (
    id INT PRIMARY KEY AUTO_INCREMENT,
    lineaEncargoId INT NOT NULL,
    materialId INT NOT NULL,
    unidadesConsumidas DOUBLE NOT NULL CHECK (unidadesConsumidas > 0),
    FOREIGN KEY (lineaEncargoId) REFERENCES LineasEncargo(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (materialId) REFERENCES Materiales(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    UNIQUE (lineaEncargoId, materialId)
);

CREATE TABLE PedidosMaterial (
    id INT PRIMARY KEY AUTO_INCREMENT,
    gerenteId INT NOT NULL,
    proveedorId INT NOT NULL,
    fechaPedido DATE NOT NULL,
    fechaRecepcion DATE,
    FOREIGN KEY (gerenteId) REFERENCES Gerentes(usuarioId)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    FOREIGN KEY (proveedorId) REFERENCES Proveedores(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

CREATE TABLE LineasPedidoMaterial (
    id INT PRIMARY KEY AUTO_INCREMENT,
    pedidoMaterialId INT NOT NULL,
    materialId INT NOT NULL,
    cantidad DOUBLE NOT NULL CHECK (cantidad > 0),
    precioCompraUnitario DECIMAL(10, 2) NOT NULL CHECK (precioCompraUnitario >= 0),
    FOREIGN KEY (pedidoMaterialId) REFERENCES PedidosMaterial(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (materialId) REFERENCES Materiales(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    UNIQUE (pedidoMaterialId, materialId)
);