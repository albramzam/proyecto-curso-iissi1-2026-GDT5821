
-- C1 (R.F.01). Consulta del Catálogo de Modelos y Libro de Geometrías
-- Filtra de forma combinada por disciplina y técnica de unión (con libro activo, RN-06)

SELECT
    m.nombreComercial,
    m.disciplina,
    m.tecnicaUnion,
    m.precioBase,
    m.stockDisponible,
    m.tiempoFabricacionDias,
    lg.codigoPlantilla,
    lg.stackMm,
    lg.reachMm,
    lg.anguloDireccion,
    lg.anguloTuboSillin,
    lg.longitudVainasMm
FROM Modelos m
JOIN LibrosGeometria lg ON m.libroGeometriaId = lg.id
WHERE lg.activo = TRUE
  AND m.disciplina = 'Gravel'
  AND m.tecnicaUnion = 'Soldadura TIG'
ORDER BY m.precioBase ASC;


-- C2 (R.F.02). Consulta de Especialistas y Carga Activa (RN-01 y RN-07)
-- Muestra perfil técnico, biografía, años de experiencia y proyectos activos

SELECT
    u.nombreCompleto AS especialista,
    es.especialidad,
    es.anosExperiencia,
    es.biografia,
    COUNT(e.id) AS encargosActivos
FROM Especialistas es
JOIN Usuarios u ON es.usuarioId = u.id
LEFT JOIN Encargos e
    ON es.usuarioId = e.especialistaId
    AND e.estado IN ('Diseño', 'Fabricación')
GROUP BY es.usuarioId, u.nombreCompleto, es.especialidad, es.anosExperiencia, es.biografia
ORDER BY encargosActivos DESC;


-- C3 (R.F.03). Consulta de Ficha de Cliente
-- Busca por DNI, nombre o club y muestra contacto, historial y cotas biomecánicas

SELECT
    u.dni,
    u.nombreCompleto AS cliente,
    u.email,
    u.telefono,
    c.clubOFederacion,
    c.preferenciaMaterial,
    e.id AS encargoId,
    e.fechaEncargo,
    e.estado,
    m.nombreComercial AS modelo,
    l.esPersonalizado,
    l.cotasAjustadas
FROM Clientes c
JOIN Usuarios u ON c.usuarioId = u.id
LEFT JOIN Encargos e ON c.usuarioId = e.clienteId
LEFT JOIN LineasEncargo l ON e.id = l.encargoId
LEFT JOIN Modelos m ON l.modeloId = m.id
WHERE u.dni = '28451234A'
   OR u.nombreCompleto LIKE '%Villalba%'
   OR c.clubOFederacion LIKE '%Híspalis%'
ORDER BY e.fechaEncargo DESC;


-- C4 (R.F.04). Listado General de Encargos (usando vista vResumenEncargos)
-- Supervisa proyectos filtrando por estado, especialista o cliente

SELECT
    encargoId,
    cliente,
    especialista,
    estado,
    fechaEncargo,
    fechaEntregaEstimada,
    presupuestoTotal
FROM vResumenEncargos
WHERE estado IN ('Diseño', 'Fabricación')
  AND especialista = 'Javier Herrera Castro'
ORDER BY fechaEntregaEstimada ASC;


-- C5 (R.F.05). Consulta de Encargos para el Cliente
-- Muestra exclusivamente los proyectos del cliente autenticado (ej. clienteId = 1) y su fase actual

SELECT
    e.id AS encargoId,
    e.fechaEncargo,
    e.fechaEntregaEstimada,
    e.estado AS faseActual,
    m.nombreComercial AS modelo,
    l.numeroSerieBastidor,
    l.controlCalidadSuperado
FROM Encargos e
JOIN LineasEncargo l ON e.id = l.encargoId
JOIN Modelos m ON l.modeloId = m.id
WHERE e.clienteId = 1
ORDER BY e.fechaEncargo DESC;


-- C6 (R.F.06). Consulta de Inventario de Materiales y Alertas de Reposición
-- Muestra stock, coste unitario, ubicación, certificación técnica (RN-02) y estado de stock

SELECT
    m.nombre AS material,
    m.stockActual,
    m.stockMinimo,
    m.costeUnidad,
    u.pasillo,
    u.estanteria,
    u.gaveta,
    m.esCritico,
    m.certificadoCalidad,
    m.certificadoConforme,
    CASE
        WHEN m.stockActual < m.stockMinimo THEN 'Reponer'
        ELSE 'OK'
    END AS alertaReposicion
FROM Materiales m
JOIN UbicacionesAlmacen u ON m.ubicacionAlmacenId = u.id
ORDER BY m.esCritico DESC, m.stockActual ASC;


-- C7 (R.F.07). Consulta de Proveedores e Histórico de Compras
-- Lista datos de contacto, homologación, condiciones comerciales y pedidos asociados

SELECT
    p.nombreEmpresa,
    p.cif,
    p.telefono,
    p.email,
    p.esHomologado,
    p.plazoEntregaMedio,
    p.costeMinimoPedido,
    pm.id AS pedidoId,
    pm.fechaPedido,
    pm.fechaRecepcion,
    fCosteTotalPedido(pm.id) AS costeTotalPedido
FROM Proveedores p
LEFT JOIN PedidosMaterial pm ON p.id = pm.proveedorId
ORDER BY p.esHomologado DESC, pm.fechaPedido DESC;


-- C8 (R.F.08). Consulta de Informes Económicos por Periodo
-- Calcula facturación agregada, costes de materiales y margen de beneficio entre dos fechas

SELECT
    COUNT(encargoId) AS totalEncargos,
    SUM(presupuestoTotal) AS facturacionTotal,
    SUM(costeMateriales) AS costesImputados,
    SUM(beneficioNeto) AS margenBeneficio
FROM vResumenEncargos
WHERE fechaEncargo BETWEEN '2026-10-01' AND '2026-12-31';


-- C9 (R.F.09). Consulta y Seguimiento de Envíos
-- Recupera transporte, dirección de entrega y estado logístico por número de seguimiento

SELECT
    env.numeroSeguimiento,
    env.empresaTransporte,
    env.metodoEnvio,
    env.estadoEnvio,
    env.fechaEstimadaEntrega,
    env.costeEnvio,
    e.id AS encargoId,
    u.nombreCompleto AS cliente,
    d.calle,
    d.numero,
    d.ciudad,
    d.codigoPostal
FROM Envios env
JOIN Encargos e ON env.encargoId = e.id
JOIN Usuarios u ON e.clienteId = u.id
JOIN Direcciones d ON env.direccionId = d.id
WHERE env.numeroSeguimiento = 'SEUR-VF-2026-0001';


-- C10 (RN-04 y RN-05). Control de Garantías y Derecho a Devolución
-- Muestra la caducidad de garantía (3 años) y si admite devolución a día de hoy

SELECT
    l.numeroSerieBastidor,
    m.nombreComercial AS modelo,
    l.esPersonalizado,
    e.fechaEntregaReal,
    fFechaCaducidadGarantia(l.id) AS finGarantia,
    fAdmiteDevolucion(l.id, CURDATE()) AS admiteDevolucion
FROM LineasEncargo l
JOIN Encargos e ON l.encargoId = e.id
JOIN Modelos m ON l.modeloId = m.id
WHERE e.fechaEntregaReal IS NOT NULL;