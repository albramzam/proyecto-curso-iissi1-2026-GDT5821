

-- 1. USUARIOS (Clientes, Especialistas y Gerentes)

INSERT INTO Usuarios (nombreCompleto, dni, email, contrasena, telefono) VALUES
('Marcos Villalba Ortiz', '28451234A', 'marcos.villalba@email.com', 'claveMarcos2026', '611223344'),
('Elena Morales Vega', '29876543B', 'elena.morales@email.com', 'claveElena2026', '622334455'),
('Carlos Domínguez Ruiz', '30112233C', 'carlos.dominguez@email.com', 'claveCarlos2026', '633445566'),
('Javier Herrera Castro', '27554433D', 'javier.herrera@veloforge.es', 'claveJavier2026', '644556677'),
('Sofía Navarro Gil', '28998877E', 'sofia.navarro@veloforge.es', 'claveSofia2026', '655667788'),
('Laura Serrano Blanco', '26123456F', 'laura.serrano@veloforge.es', 'claveLaura2026', '666778899');


INSERT INTO Clientes (usuarioId, clubOFederacion, preferenciaMaterial) VALUES
(1, 'Club Ciclista Híspalis', 'Titanio'),
(2, 'Federación Andaluza de Ciclismo', 'Carbono'),
(3, 'Peña Ciclista Triana', 'Titanio');

INSERT INTO Especialistas (usuarioId, especialidad, anosExperiencia, biografia) VALUES
(4, 'Soldadura TIG Titanio', 8, 'Especialista en cuadros de titanio grado 9 y geometrías gravel.'),
(5, 'Fibra de Carbono y Biomecánica', 5, 'Ingeniera de laminado en carbono de alto módulo y ajuste biomecánico.');

INSERT INTO Gerentes (usuarioId) VALUES
(6);


-- 2. PROVEEDORES

INSERT INTO Proveedores (nombreEmpresa, cif, telefono, email, plazoEntregaMedio, costeMinimoPedido, esHomologado) VALUES
('Titanio Ibérico S.L.', 'B41001122', '954112233', 'pedidos@titanioiberico.es', 7, 500.00, TRUE),
('CarbonTech Europe S.A.', 'A28003344', '910223344', 'ventas@carbontech.eu', 10, 800.00, TRUE),
('Suministros Rápidos del Sur S.L.', 'B41998877', '954998877', 'contacto@suministrossur.es', 3, 100.00, FALSE);


-- 3. DIRECCIONES

INSERT INTO Direcciones (calle, numero, ciudad, codigoPostal, provincia, usuarioId, proveedorId) VALUES
('Avda. de la Palmera', '42', 'Sevilla', '41013', 'Sevilla', 1, NULL),
('Calle Betis', '18', 'Sevilla', '41010', 'Sevilla', 2, NULL),
('Calle Feria', '85', 'Sevilla', '41002', 'Sevilla', 3, NULL),
('Avda. Reina Mercedes', '15', 'Sevilla', '41012', 'Sevilla', 4, NULL),
('Calle San Jacinto', '30', 'Sevilla', '41010', 'Sevilla', 5, NULL),
('Avda. Eduardo Dato', '50', 'Sevilla', '41005', 'Sevilla', 6, NULL),
('Polígono Industrial Calonge', 'Nave 12', 'Sevilla', '41007', 'Sevilla', NULL, 1),
('Calle de la Industria', '9', 'Getafe', '28906', 'Madrid', NULL, 2),
('Polígono Store', 'Nave 4', 'Sevilla', '41008', 'Sevilla', NULL, 3);


-- 4. LIBROS DE GEOMETRÍA Y MODELOS

INSERT INTO LibrosGeometria (codigoPlantilla, stackMm, reachMm, anguloDireccion, anguloTuboSillin, longitudVainasMm, activo) VALUES
('GEO-GRAVEL-M', 575.0, 388.0, 71.5, 73.0, 425.0, TRUE),
('GEO-ROAD-54', 545.0, 392.0, 73.0, 73.5, 410.0, TRUE),
('GEO-MTB-OLD', 610.0, 440.0, 68.5, 74.0, 435.0, FALSE);

INSERT INTO Modelos (nombreComercial, disciplina, tecnicaUnion, precioBase, stockDisponible, tiempoFabricacionDias, descripcion, libroGeometriaId) VALUES
('VeloForge Híspalis Gravel Ti', 'Gravel', 'Soldadura TIG', 3800.00, 2, 30, 'Cuadro de titanio grado 9 para gravel de larga distancia.', 1),
('VeloForge Giralda Aero Carbon', 'Carretera', 'Monocasco Carbono', 4500.00, 1, 25, 'Bicicleta aerodinámica de competición en carbono T1100.', 2),
('VeloForge Triana Custom Ti', 'Carretera', 'Soldadura TIG', 4200.00, 0, 35, 'Cuadro fabricado exclusivamente bajo cotas personalizadas.', NULL),
('VeloForge Sierra MTB Classic', 'MTB', 'Soldadura TIG', 3100.00, 0, 28, 'Modelo MTB con plantilla geométrica descatalogada.', 3);


-- 5. UBICACIONES DE ALMACÉN Y MATERIALES

INSERT INTO UbicacionesAlmacen (pasillo, estanteria, gaveta) VALUES
('A', '01', 'G1'),
('A', '01', 'G2'),
('B', '02', 'G1'),
('C', '01', 'G3');

INSERT INTO Materiales (ubicacionAlmacenId, nombre, especificacionTecnica, stockActual, stockMinimo, costeUnidad, certificadoCalidad, esCritico, certificadoConforme) VALUES
(1, 'Tubo Titanio Grado 9 (3Al-2.5V)', 'Diámetro 31.8mm espesor 0.9mm', 12.0, 15.0, 85.00, 'ISO-TI-2026-01', TRUE, TRUE),
(2, 'Fibra de Carbono Toray T1100', 'Tejido unidireccional alto módulo', 25.0, 10.0, 120.00, 'ISO-CF-2026-09', TRUE, TRUE),
(2, 'Resina Epoxi Aeroespacial', 'Curado térmico 120C - Pendiente ensayo', 8.0, 10.0, 45.00, NULL, TRUE, FALSE),
(3, 'Barniz Mate Protector', 'Acabado UV antiarañazos', 30.0, 10.0, 18.50, NULL, FALSE, FALSE),
(4, 'Cableado Interno Acero Inox', 'Kit fundas y cables 1.2mm', 4.0, 10.0, 12.00, NULL, FALSE, FALSE);


-- 6. ENCARGOS, LÍNEAS, CONSUMOS, CHECKLISTS Y ENVÍOS

INSERT INTO Encargos (fechaEncargo, fechaEntregaEstimada, fechaEntregaReal, fechaFactura, estado, clienteId, especialistaId) VALUES
('2026-10-01', '2026-11-15', '2026-11-12', '2026-11-12', 'Montaje', 1, 4);

INSERT INTO LineasEncargo (encargoId, modeloId, precioAcordado, numeroSerieBastidor, esPersonalizado, cotasAjustadas, controlCalidadSuperado) VALUES
(1, 1, 3800.00, 'VF-2026-0001', FALSE, NULL, FALSE),
(1, 3, 4350.00, 'VF-2026-0002', TRUE, 'Stack 565mm, Reach 390mm, Potencia 100mm', FALSE);


INSERT INTO ConsumosMaterial (lineaEncargoId, materialId, unidadesConsumidas) VALUES
(1, 1, 4.0),
(1, 4, 1.0),
(2, 1, 4.5),
(2, 5, 1.0);


INSERT INTO ChecklistsCalidad (lineaEncargoId, alineacionLaserMm, paresAprieteValidados, sinDefectosSuperficiales, fechaInspeccion) VALUES
(1, 0.08, TRUE, TRUE, '2026-11-10'),
(2, 0.12, TRUE, TRUE, '2026-11-11');


UPDATE Encargos SET estado = 'Completado' WHERE id = 1;

INSERT INTO Envios (encargoId, direccionId, numeroSeguimiento, empresaTransporte, costeEnvio, metodoEnvio, estadoEnvio, fechaEstimadaEntrega) VALUES
(1, 1, 'SEUR-VF-2026-0001', 'SEUR Ciclos', 65.00, 'Estándar asegurado', 'Entregado', '2026-11-12');

INSERT INTO Encargos (fechaEncargo, fechaEntregaEstimada, fechaEntregaReal, fechaFactura, estado, clienteId, especialistaId) VALUES
('2026-11-15', '2026-12-20', NULL, NULL, 'Diseño', 2, 4),
('2026-11-18', '2026-12-28', NULL, NULL, 'Fabricación', 3, 4),
('2026-11-25', '2027-01-05', NULL, NULL, 'Fabricación', 1, 4);

INSERT INTO LineasEncargo (encargoId, modeloId, precioAcordado, numeroSerieBastidor, esPersonalizado, cotasAjustadas, controlCalidadSuperado) VALUES
(2, 2, 4500.00, 'VF-2026-0003', FALSE, NULL, FALSE),
(3, 1, 4000.00, 'VF-2026-0004', TRUE, 'Stack 580mm, Reach 395mm', FALSE),
(4, 2, 4500.00, 'VF-2026-0005', FALSE, NULL, FALSE);

INSERT INTO ConsumosMaterial (lineaEncargoId, materialId, unidadesConsumidas) VALUES
(4, 1, 4.0),
(5, 2, 3.0);


INSERT INTO Encargos (fechaEncargo, fechaEntregaEstimada, fechaEntregaReal, fechaFactura, estado, clienteId, especialistaId) VALUES
('2026-11-20', '2026-12-22', NULL, NULL, 'Montaje', 2, 5);

INSERT INTO LineasEncargo (encargoId, modeloId, precioAcordado, numeroSerieBastidor, esPersonalizado, cotasAjustadas, controlCalidadSuperado) VALUES
(5, 1, 3800.00, 'VF-2026-0006', FALSE, NULL, FALSE);


INSERT INTO ChecklistsCalidad (lineaEncargoId, alineacionLaserMm, paresAprieteValidados, sinDefectosSuperficiales, fechaInspeccion) VALUES
(6, 0.35, TRUE, FALSE, '2026-12-10');

-- 7. PEDIDOS DE MATERIAL A PROVEEDORES

INSERT INTO PedidosMaterial (gerenteId, proveedorId, fechaPedido, fechaRecepcion) VALUES
(6, 1, '2026-10-02', '2026-10-09'), 
(6, 3, '2026-12-01', NULL);         

INSERT INTO LineasPedidoMaterial (pedidoMaterialId, materialId, cantidad, precioCompraUnitario) VALUES
(1, 1, 20.0, 82.00), 
(2, 4, 15.0, 17.50), 
(2, 5, 20.0, 11.00); 


-- =====================================================
-- PRUEBAS NEGATIVAS (Descomentar una a una para verificar errores)
-- =====================================================

-- 1) PRUEBA RN-07 (CHECK anosExperiencia >= 3):
-- INSERT INTO Usuarios (nombreCompleto, dni, email, contrasena, telefono)
-- VALUES ('Ignacio Peña Rivas', '31000001X', 'ignacio@veloforge.es', 'claveIgnacio', '600111222');
-- INSERT INTO Especialistas (usuarioId, especialidad, anosExperiencia, biografia)
-- VALUES (LAST_INSERT_ID(), 'Montaje', 1, 'Sin experiencia suficiente');

-- 2) PRUEBA {XOR} EN DIRECCIONES (CHECK):
-- INSERT INTO Direcciones (calle, numero, ciudad, codigoPostal, provincia, usuarioId, proveedorId)
-- VALUES ('Calle Error', '1', 'Sevilla', '41001', 'Sevilla', 1, 1);

-- 3) PRUEBA RN-01 (Trigger: especialista 4 ya tiene 3 encargos activos en Diseño/Fabricación):
-- INSERT INTO Encargos (fechaEncargo, fechaEntregaEstimada, estado, clienteId, especialistaId)
-- VALUES ('2026-12-12', '2027-01-20', 'Diseño', 3, 4);

-- 4) PRUEBA RN-02a (Trigger: pedir material crítico 1 a proveedor no homologado en Pedido 2):
-- INSERT INTO LineasPedidoMaterial (pedidoMaterialId, materialId, cantidad, precioCompraUnitario)
-- VALUES (2, 1, 5.0, 80.00);

-- 5) PRUEBA RN-02b (Trigger: consumir material crítico 3 sin certificadoConforme):
-- INSERT INTO ConsumosMaterial (lineaEncargoId, materialId, unidadesConsumidas)
-- VALUES (3, 3, 1.0);

-- 6) PRUEBA RN-03 (Trigger: cerrar Encargo 5 sin superar el control de calidad):
-- UPDATE Encargos SET estado = 'Completado' WHERE id = 5;

-- 7) PRUEBA RN-06 (Trigger: bici no personalizada con modelo 4 de libro de geometrías inactivo):
-- INSERT INTO LineasEncargo (encargoId, modeloId, precioAcordado, numeroSerieBastidor, esPersonalizado, cotasAjustadas)
-- VALUES (2, 4, 3100.00, 'VF-2026-9999', FALSE, NULL);