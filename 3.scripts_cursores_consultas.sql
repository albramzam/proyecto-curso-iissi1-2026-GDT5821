

-- C1. Catálogo de modelos con libro de geometrías activo
-- Muestra los modelos estandarizados ordenados por precio

SELECT
    m.nombreComercial,
    m.disciplina,
    m.tecnicaUnion,
    m.precioBase,
    m.stockDisponible,
    lg.codigoPlantilla,
    lg.stackMm,
    lg.reachMm
FROM Modelos m
JOIN LibrosGeometria lg ON m.libroGeometriaId = lg.id
WHERE lg.activo = TRUE
ORDER BY m.precioBase ASC;


-- C2. Carga de trabajo activa por especialista (control RN-01)
-- Cuenta los encargos en 'Diseño' o 'Fabricación' de cada especialista

SELECT
    u.nombreCompleto AS especialista,
    es.especialidad,
    COUNT(e.id) AS encargosActivos
FROM Especialistas es
JOIN Usuarios u ON es.usuarioId = u.id
LEFT JOIN Encargos e
    ON es.usuarioId = e.especialistaId
    AND e.estado IN ('Diseño', 'Fabricación')
GROUP BY es.usuarioId, u.nombreCompleto, es.especialidad
ORDER BY encargosActivos DESC;


-- C3. Resumen económico de todos los encargos (usando vista)
-- Muestra cliente, especialista, estado, presupuesto, coste y beneficio

SELECT
    encargoId,
    cliente,
    especialista,
    estado,
    presupuestoTotal,
    costeMateriales,
    beneficioNeto
FROM vResumenEncargos
ORDER BY beneficioNeto DESC;


-- C4. Alertas de reposición de almacén (usando vista)
-- Lista los materiales por debajo del stock mínimo, priorizando los críticos

SELECT
    nombre,
    stockActual,
    stockMinimo,
    unidadesFaltantes,
    esCritico,
    pasillo,
    estanteria,
    gaveta
FROM vAlertasReposicion
ORDER BY esCritico DESC, unidadesFaltantes DESC;


-- C5. Consumo total y gasto acumulado por material
-- Filtra los materiales que han consumido más de 1 unidad en total

SELECT
    m.nombre AS material,
    SUM(cm.unidadesConsumidas) AS totalUnidadesConsumidas,
    SUM(cm.unidadesConsumidas * m.costeUnidad) AS costeTotalConsumido
FROM Materiales m
JOIN ConsumosMaterial cm ON m.id = cm.materialId
GROUP BY m.id, m.nombre
HAVING SUM(cm.unidadesConsumidas) > 1
ORDER BY costeTotalConsumido DESC;


-- C6. Bicicletas con control de calidad fallido (RN-03)
-- Detalla los encargos retenidos en 'En Revisión de Banco' y sus métricas

SELECT
    e.id AS encargoId,
    u.nombreCompleto AS cliente,
    l.numeroSerieBastidor,
    m.nombreComercial AS modelo,
    c.alineacionLaserMm,
    c.paresAprieteValidados,
    c.sinDefectosSuperficiales,
    c.fechaInspeccion
FROM Encargos e
JOIN Usuarios u ON e.clienteId = u.id
JOIN LineasEncargo l ON e.id = l.encargoId
JOIN Modelos m ON l.modeloId = m.id
JOIN ChecklistsCalidad c ON l.id = c.lineaEncargoId
WHERE l.controlCalidadSuperado = FALSE;


-- C7. Proveedores homologados sin pedidos registrados
-- Subconsulta con NOT IN para localizar proveedores aún no utilizados

SELECT
    p.nombreEmpresa,
    p.cif,
    p.email,
    p.plazoEntregaMedio,
    p.costeMinimoPedido
FROM Proveedores p
WHERE p.esHomologado = TRUE
  AND p.id NOT IN (
      SELECT DISTINCT proveedorId
      FROM PedidosMaterial
  );


-- C8. Pedidos de material pendientes de recepción y su coste total
-- Utiliza la función fCosteTotalPedido sobre los pedidos sin fechaRecepcion

SELECT
    pm.id AS pedidoId,
    p.nombreEmpresa AS proveedor,
    u.nombreCompleto AS gerente,
    pm.fechaPedido,
    fCosteTotalPedido(pm.id) AS costeTotalPedido
FROM PedidosMaterial pm
JOIN Proveedores p ON pm.proveedorId = p.id
JOIN Usuarios u ON pm.gerenteId = u.id
WHERE pm.fechaRecepcion IS NULL
ORDER BY pm.fechaPedido ASC;


-- C9. Garantías y derecho a devolución de bicicletas entregadas (RN-04 y RN-05)
-- Comprueba si admitirían devolución a fecha de hoy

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


-- C10. Ranking de clientes por inversión total y número de bicicletas encargadas

SELECT
    u.nombreCompleto AS cliente,
    c.clubOFederacion,
    COUNT(l.id) AS bicicletasEncargadas,
    SUM(l.precioAcordado) AS inversionTotal
FROM Clientes c
JOIN Usuarios u ON c.usuarioId = u.id
JOIN Encargos e ON c.usuarioId = e.clienteId
JOIN LineasEncargo l ON e.id = l.encargoId
GROUP BY c.usuarioId, u.nombreCompleto, c.clubOFederacion
ORDER BY inversionTotal DESC;