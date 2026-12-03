# VeloForge: Ciclismo de alto rendimiento

## Miembros del grupo L3-ABS-5

1. Talavera Cano, Jesús Enrique
2. Ramos Zamora, Alberto
3. Domínguez Freire, Jose Luis
4. Thomas Abello, Arve

---

## 1. Introducción al problema

La empresa VeloForge nace de la pasión por el ciclismo de alto rendimiento y la ingeniería mecánica, con la ambición de convertirse en un taller de referencia en la fabricación artesanal de cuadros a medida (*bespoke*) y el ensamblaje de bicicletas de competición. Como taller en fase de expansión, su principal reto es competir con las grandes corporaciones industriales que operan con producciones masivas de bajo coste y geometrías estándar, demostrando el valor diferencial de la personalización biomecánica, la durabilidad y la excelencia de la fabricación a mano.

La gestión artesanal del taller requiere coordinar el abastecimiento de materiales técnicos, la asignación equilibrada de la carga de trabajo en los bancos de taller y un riguroso control de tolerancias mecánicas. Por ello, es necesario desarrollar un software integral que aborde una doble necesidad estratégica: ofrecer un canal transparente y personalizado de cara al cliente y optimizar la gestión técnica y operativa interna.

---

## 2. Glosario de términos

- **Alineación láser**: Procedimiento metrológico de precisión mediante el cual se comprueba en mesa de control que las punteras y los ejes del cuadro son estrictamente coplanares (con una tolerancia inferior a 0.2 mm).
- **Artesanía ciclista**: Fabricación manual e individualizada de cuadros y componentes, empleando técnicas tradicionales de soldadura, conformado de tubos y laminado de fibras.
- **Bespoke (A medida)**: Capacidad de diseñar y construir una bicicleta adaptada de forma única a las dimensiones antropométricas y a las preferencias de rendimiento del ciclista.
- **Cerámica (Rodamientos)**: Componentes mecánicos de baja fricción empleados en pedalieres y bujes para optimizar la eficiencia y suavidad de rodadura.
- **Cuadro**: Estructura principal o chasis de la bicicleta sobre la que se ensamblan la horquilla, ruedas, grupo de transmisión y demás componentes.
- **Diseño biomecánico**: Estudio ergonómico y cinemático del ciclista que determina las cotas exactas (*stack*, *reach*, ángulos de tubo) para maximizar la comodidad y la transferencia de potencia.
- **Garantía estructural**: Cobertura técnica ofrecida por el taller frente a roturas, defectos de soldadura o fallos de fatiga en los materiales del cuadro.
- **Geometría de catálogo**: Conjunto estandarizado de ángulos y longitudes predefinidas para fabricar cuadros bajo demanda sin requerir un estudio biomecánico previo.
- **Libro de Geometrías**: Registro técnico (físico y digital) donde se archivan los planos, esquemas dimensionales y especificaciones de materiales de los diseños propios del taller.
- **Racores**: Piezas de unión metálicas que abrazan los tubos del cuadro para unirlos mediante soldadura blanda o por capilaridad.
- **Restauración estructural**: Servicio técnico destinado a reparar fisuras, alinear cuadros deformados y renovar acabados de bicicletas de alto valor.
- **Soldadura TIG**: Técnica de unión manual por arco eléctrico bajo atmósfera inerte de gas argón, esencial para soldar titanio y aceros especiales sin introducir impurezas.
- **Titanio Grado 9 (Ti-3Al-2.5V)**: Aleación de titanio con 3% de aluminio y 2.5% de vanadio, referente en el sector por su ligereza, resistencia a la corrosión y capacidad de absorción de impactos.
- **Wheelbuilding**: Proceso artesanal de cálculo de longitud de radios, cruces, radiado y centrado milimétrico de ruedas de competición.

---

## 3. Visión general del sistema

### 3.1. Requisitos generales

- **Gestión del inventario**:
  Es imprescindible estar al tanto de los materiales y componentes almacenados y reponer con facilidad aquellos que se hayan agotado o estén bajo stock de seguridad, garantizando que cumplan las certificaciones técnicas para ofrecer bicicletas fiables.

- **Gestión de pedidos y proyectos**:
  Estar informado de las demandas de los clientes para organizar a los especialistas de taller, acortando los periodos de espera y ofreciendo un seguimiento claro de cada fase de fabricación.

- **Gestión económica y presupuestos**:
  Conocer los costes de aprovisionamiento, horas de taller imputadas y facturación en orden cronológico, informando al gerente de los márgenes de beneficio por proyecto para mantener la viabilidad financiera del negocio.

- **Gestión del catálogo y geometrías**:
  Disponer de un registro de los modelos base, cotas de geometría y especificaciones de materiales homologadas para agilizar la producción de serie y servir de base a los proyectos personalizados.

- **Gestión de clientes y biomecánica**:
  Mantener un registro de los clientes particulares y clubes, integrando sus datos de contacto, historial de pedidos y medidas ergonómicas.

- **Gestión de especialistas**:
  Disponer del registro del personal técnico de taller, identificando sus especialidades (*framebuilding*, montaje o acabados) y experiencia para controlar la asignación de proyectos y validar la incorporación de nuevos artesanos.

### 3.2. Usuarios del sistema

- **Dueño**: Responsable estratégico y financiero del taller; supervisa márgenes de rentabilidad, aprueba contrataciones e inversiones.
- **Cliente (Ciclistas, Clubes deportivos)**: Usuario que consulta el catálogo, formaliza encargos (estándar o a medida) y realiza el seguimiento online de su fabricación.
- **Especialista (Constructor / Montador)**: Artesano del taller responsable de cortar, soldar, laminar o ensamblar los componentes. Consulta las cotas técnicas y actualiza el avance de los trabajos.
- **Gerente**: Encargado de coordinar el taller, gestionar el inventario, tramitar compras a proveedores, emitir facturas y supervisar el cumplimiento de plazos y calidades.
- **Proveedor**: Empresa suministradora de tubería técnica, componentes mecánicos y consumibles homologados.
- **Administrador Web**: Encargado del soporte técnico, mantenimiento de la plataforma y actualización de contenidos del catálogo.

---

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

- **R.F.01. Consulta del Catálogo de Modelos**  
  Permite consultar el catálogo de bicicletas y el libro de geometrías, aplicando filtros combinados por disciplina ciclista (Carretera, Gravel, MTB, Pista) y técnica de unión.  
  *Pruebas de aceptación:*
  - Comprobar que el sistema muestra el catálogo de modelos y el libro de geometrías asociado.
  - Comprobar que se pueden filtrar los modelos por disciplina ciclista y técnica de unión.
  - Aplicar la regla de negocio **RN-06** para verificar que todo modelo estándar enlace a una ficha del Libro de Geometrías.

- **R.F.02. Consulta y Gestión de Especialistas**  
  Permite listar y consultar el perfil de los artesanos y mecánicos del taller, visualizando su especialidad técnica, biografía y experiencia para una adecuada asignación de trabajo o registro de personal.  
  *Pruebas de aceptación:*
  - Comprobar que el sistema lista a los especialistas del taller con su especialidad y años de experiencia.
  - Aplicar la regla de negocio **RN-07** para impedir el registro de especialistas con menos de 3 años de experiencia acreditada.

- **R.F.03. Consulta de Ficha de Cliente**  
  Permite al personal autorizado consultar los datos de un cliente, su historial de pedidos y sus parámetros biomecánicos mediante búsquedas por DNI o apellidos.  
  *Pruebas de aceptación:*
  - Comprobar que el sistema localiza clientes por identificador, nombre o club.
  - Comprobar que se detallan sus datos de contacto, encargos previos y especificaciones ergonómicas.

- **R.F.04. Listado General de Encargos**  
  Permite al gerente y al dueño supervisar todos los proyectos en curso, filtrando por estado de producción (*Diseño*, *Fabricación*, *Montaje*, *Completado*), cliente o especialista asignado.  
  *Pruebas de aceptación:*
  - Comprobar que se listan todos los proyectos del taller con su estado actual y fechas estimadas.
  - Comprobar el filtrado por estado, especialista y cliente.
  - Aplicar la regla de negocio **RN-01** para reflejar el cupo máximo de proyectos activos por especialista.

- **R.F.05. Consulta de Encargos para el Cliente**  
  Permite al cliente autenticado visualizar exclusivamente sus propios proyectos y el estado de avance en taller.  
  *Pruebas de aceptación:*
  - Comprobar que el cliente accede únicamente a la información de sus propios pedidos.
  - Comprobar que se muestra con claridad la fase técnica actual del encargo.

- **R.F.06. Consulta de Inventario de Materiales**  
  Permite consultar las existencias de materiales y componentes, mostrando stock disponible, coste unitario, ubicación en almacén y alertas de reposición.  
  *Pruebas de aceptación:*
  - Comprobar que se listan los materiales con su stock actual y ubicación física.
  - Aplicar la regla de negocio **RN-02** para validar que los materiales críticos cuentan con certificación técnica.

- **R.F.07. Consulta de Proveedores**  
  Permite al gerente listar los proveedores registrados, su estado de homologación, condiciones de suministro e histórico de compras.  
  *Pruebas de aceptación:*
  - Comprobar que se visualizan los datos de contacto y condiciones comerciales de cada proveedor.
  - Comprobar que se refleja el histórico de pedidos asociados a cada proveedor homologado.

- **R.F.08. Consulta de Informes Económicos**  
  Permite al dueño y al gerente generar informes agregados sobre facturación, costes de aprovisionamiento y balance económico por periodo.  
  *Pruebas de aceptación:*
  - Comprobar que el sistema permite seleccionar un rango de fechas para generar el informe.
  - Comprobar el cálculo correcto de ingresos, costes imputados y margen de beneficio.

- **R.F.09. Consulta y Seguimiento de Envíos**  
  Permite consultar los datos logísticos y el estado de expedición de las bicicletas y cuadros mediante el número de seguimiento.  
  *Pruebas de aceptación:*
  - Comprobar que el sistema recupera la información del transporte vinculado a un encargo.
  - Comprobar que se refleja el estado logístico (*En preparación*, *En camino*, *Entregado*).

---

#### 4.1.1. Requisitos de información

- **RI-01: Modelos y Bicicletas**  
  Como especialista o gerente quiero consultar la información técnica de los modelos disponibles: denominación comercial, disciplina (carretera, gravel, pista), técnica de unión (soldadura TIG, racores, monocasco), materiales principales, descripción técnica, precio base, stock y plazo estimado de fabricación.  
  *Pruebas de aceptación:*
  - Comprobar que el sistema muestra los datos técnicos, precios y fotografías del modelo.
  - Comprobar la vinculación con el Libro de Geometrías según **RN-06**.

- **RI-02: Especialistas y Alta Técnica**  
  Como dueño quiero disponer de la información del equipo técnico (nombre completo, DNI, teléfono, email, especialidad, biografía y años de experiencia) para gestionar el taller y validar altas de nuevos especialistas.  
  *Pruebas de aceptación:*
  - Comprobar el almacenamiento y visualización del perfil técnico del especialista.
  - Aplicar la regla **RN-07** para validar que se rechazan altas con experiencia inferior a 3 años.

- **RI-03: Clientes y Parámetros Biomecánicos**  
  Como gerente y especialista quiero disponer de los datos del cliente (nombre, apellidos, DNI, teléfono, email, dirección, club/federación) y sus medidas biomecánicas (*stack*, *reach*, entrepierna, preferencias ergonómicas) para personalizar el diseño del cuadro.  
  *Pruebas de aceptación:*
  - Comprobar que se registran y consultan los datos personales y de localización del cliente.
  - Comprobar que los especialistas acceden a las cotas biomecánicas asociadas al cliente.

- **RI-04: Órdenes de Fabricación y Proyectos**  
  Como gerente quiero consultar toda la información de cada encargo: identificador único, cliente, especialista asignado, modelo base o personalizado, presupuesto cerrado, fecha de encargo, fecha estimada de entrega, estado de producción y resultado de control de calidad.  
  *Pruebas de aceptación:*
  - Comprobar que el encargo registra sus hitos de estado (*Diseño*, *Fabricación*, *Montaje*, *Completado*).
  - Aplicar **RN-01** para asegurar que no se sobrepase el límite de proyectos por artesano.
  - Aplicar **RN-03** para verificar que el checklist de calidad esté superado antes de finalizar.

- **RI-05: Inventario y Consumo de Materiales**  
  Como gerente quiero conocer el inventario de almacén (descripción del material, tipo de aleación o composite, proveedor habitual, coste unitario, stock actual, stock mínimo, ubicación en taller y certificado de calidad) y los consumos imputados a cada proyecto.  
  *Pruebas de aceptación:*
  - Comprobar que se lista el stock y la ubicación en almacén de cada insumo.
  - Aplicar **RN-02** para asegurar que la materia prima crítica dispone de certificado homologado.

- **RI-06: Proveedores Homologados**  
  Como gerente quiero disponer de la información de los proveedores: razón social, CIF, vías de contacto, dirección, tipos de material suministrado, plazo medio de entrega, pedido mínimo e histórico de compras.  
  *Pruebas de aceptación:*
  - Comprobar que se almacenan los datos mercantiles y acuerdos comerciales de cada proveedor.
  - Comprobar que se lista el historial de pedidos cursados a cada uno.

- **RI-07: Facturación y Garantías**  
  Como dueño y gerente quiero consultar los datos económicos de cada encargo: número de factura, fecha de emisión, base imponible, impuestos, importe total, estado de cobro y registro de la garantía técnica asociada.  
  *Pruebas de aceptación:*
  - Comprobar el registro de importes y fechas asociadas a la facturación de encargos.
  - Aplicar **RN-04** para verificar que se emite y calcula automáticamente la garantía de 3 años.
  - Aplicar **RN-05** para validar las condiciones de devolución según si la pieza es estándar o personalizada.

- **RI-08: Envíos y Logística**  
  Como gerente y cliente quiero consultar la información de transporte: código de envío, encargo asociado, empresa de transporte, coste del porte, dirección de entrega, número de seguimiento y estado del porte (*En preparación*, *En camino*, *Entregado*).  
  *Pruebas de aceptación:*
  - Comprobar la vinculación de cada envío con su encargo y dirección de destino.
  - Comprobar la actualización del estado logístico y el código de seguimiento.

- **RI-09: Rentabilidad y Balance por Proyecto**  
  Como gerente y dueño quiero disponer del desglose de rentabilidad por encargo, contrastando el precio de venta con los costes directos de materiales consumidos y horas de taller imputadas.  
  *Pruebas de aceptación:*
  - Comprobar que el sistema calcula el coste agregado de materiales aplicados a cada encargo.
  - Comprobar la visualización del margen bruto y beneficio obtenido por bicicleta o cuadro.

---

#### 4.1.2. Reglas de negocio

- **RN-01: Límite de carga de trabajo en banco**  
  Como gerente de la empresa, quiero que se lleve un seguimiento del número de proyectos que se están llevando a cabo por cada especialista, estableciendo un límite máximo de 3 encargos simultáneos en fabricación activa, para impedir la sobrecarga y salvaguardar la precisión artesanal.  
  *Pruebas de aceptación:*
  - Se registra el recuento de proyectos en fase de preparación, corte o soldadura por artesano.
  - Si un especialista tiene 3 encargos activos en dichas fases, el sistema bloquea una nueva asignación y notifica la indisponibilidad al gerente.

- **RN-02: Calidad y Certificación del Material**  
  Como gerente de la empresa, quiero asegurar que toda adquisición de tubería técnica cuente con acreditación de aleación Titanio Grado 9 o superior y que los composites de carbono dispongan de certificación según norma ISO 4210, impidiendo el uso de lotes no homologados.  
  *Pruebas de aceptación:*
  - Toda entrada de material crítico en almacén debe vincularse a un proveedor homologado.
  - El sistema exige marcar la conformidad del certificado técnico antes de habilitar el material para su consumo en taller.

- **RN-03: Control de Calidad Integral**  
  Como gerente de la empresa, quiero asegurarme de que, antes de entregar una bicicleta o cuadro, haya superado una inspección final obligatoria que verifique: alineación láser de punteras (<0.2 mm), apriete dinamométrico certificado y ausencia de defectos superficiales.  
  *Pruebas de aceptación:*
  - Se dispone de un checklist técnico con los tres puntos de inspección obligatorios.
  - El sistema impide cambiar el estado del encargo a "Completado" o "Listo para Entrega" si alguno de los ítems del checklist no está validado.
  - Ante un fallo en el checklist, el encargo pasa automáticamente al estado "En Revisión de Banco".

- **RN-04: Garantía Estructural "VeloForge"**  
  Como gerente de la empresa, quiero asegurar que toda venta formalizada incluya una garantía estructural de 3 años contra defectos de fabricación o fallo en soldadura, calculando automáticamente su caducidad desde la fecha de expedición.  
  *Pruebas de aceptación:*
  - Al generar la factura del encargo, el sistema calcula de forma desatendida la fecha límite de garantía (fecha actual + 3 años naturales).
  - La garantía queda registrada y vinculada al número de serie/bastidor del cuadro.

- **RN-05: Política de Devoluciones y Proyectos Personalizados**  
  Como gerente de la empresa, quiero que el derecho de desistimiento de 14 días aplique exclusivamente a productos estándar de catálogo, excluyendo expresamente a los cuadros o bicicletas fabricados a medida según especificaciones biomecánicas del cliente.  
  *Pruebas de aceptación:*
  - Al tramitar una solicitud de devolución, el sistema comprueba el atributo `esPersonalizado` del encargo.
  - Si el encargo es personalizado, el sistema deniega automáticamente la devolución informando de la exclusión por personalización.
  - Si es estándar, valida que la solicitud se realice dentro de los 14 días naturales posteriores a la entrega.

- **RN-06: Libro de Geometrías Registrado**  
  Como gerente de la empresa, quiero que todo modelo estándar de catálogo esté registrado en un "Libro de Geometrías" interno con sus cotas de fabricación (*stack*, *reach*, ángulos), eximiendo de este requisito a los proyectos personalizados a medida.  
  *Pruebas de aceptación:*
  - Todo modelo no personalizado requiere asociar obligatoriamente una ficha activa del Libro de Geometrías.
  - Los encargos personalizados permiten introducir directamente cotas ergonómicas a medida sin depender del libro de geometrías.

- **RN-07: Experiencia de los nuevos especialistas**  
  Como gerente de la empresa, quiero que, al registrar un nuevo especialista de taller, este deba acreditar al menos 3 años de experiencia en el sector artesanal.  
  *Pruebas de aceptación:*
  - Al tramitar el alta de un especialista, el sistema valida que el campo numérico de años de experiencia sea igual o superior a 3.
  - Si el valor introducido es menor, el sistema rechaza el alta e informa del incumplimiento del requisito de experiencia.

---

### 4.2. Requisitos no funcionales (opcional)

- **RNF-001: Seguridad**  
  Como encargado de la empresa, quiero que las transacciones y pagos telemáticos se procesen mediante pasarelas compatibles con el estándar PCI-DSS y cifrado TLS 1.3 para proteger los datos bancarios de los clientes.

- **RNF-002: Utilidad y Usabilidad**  
  Como encargado de la empresa, quiero que la interfaz de consulta de fichas técnicas y cotas sea clara y legible tanto en pantallas de oficina como en dispositivos de taller.

- **RNF-003: Compatibilidad**  
  Como encargado de la empresa, quiero que la plataforma web sea plenamente accesible desde navegadores modernos (Chrome, Firefox, Safari, Edge) y dispositivos móviles.

- **RNF-004: Disponibilidad 24/7**  
  Como gerente de la empresa, quiero que el portal de consulta de catálogo y seguimiento de pedidos mantenga una disponibilidad mínima del 99.5% anual.

-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

## Modelo conceptual

![](img/modelo_conceptual.png)

*Pulsa sobre la imagen para verla a tamaño completo.*

Las reglas de negocio (RN-01 a RN-07) están explicadas en [docs/restricciones_negocio.md](docs/restricciones_negocio.md).

### 5.2. Escenarios de prueba

CASO DE PRUEBA POSITIVO

**Descripción textual**

El cliente Marcos Villalba Ortiz, del Club Ciclista Híspalis, realiza un encargo personalizado de un cuadro gravel de titanio por 3.250 €, basado en el modelo "VeloForge Híspalis Gravel Ti", que consta en el Libro de Geometrías (RN-06). Lo construye el especialista Rafael Montero Gil (soldadura TIG, 3 años de experiencia, RN-07), que tiene otros 2 encargos activos (RN-01). El cuadro supera el checklist de calidad (alineación láser de 0,15 mm), por lo que el encargo queda Completado (RN-03), con garantía hasta el 12/10/2028 (RN-04), y genera un envío "VF-784512-ES" en estado PREPARANDO. El titanio consumido (stock 1, mínimo 4) se repone con un pedido a TitanTubes Ibérica, proveedor homologado (RN-02).

![](img/escenario_de_prueba_positivo.png) 

CASO DE PRUEBA NEGATIVO

**Descripción textual**

La cliente Lucía Navarro Prieto, del Club Ciclista Triana, tiene un encargo personalizado de un cuadro gravel de titanio por 2.980 €, basado en el modelo "VeloForge Híspalis Gravel Ti" y asignado a Rafael Montero Gil. En la inspección final del 10/12/2025, la alineación láser mide 0,35 mm, por encima del límite de 0,2 mm. El checklist no se supera, el control de calidad queda sin superar y el encargo permanece en Montaje.


![](img/escenario_de_prueba_negativo.png) 


## 6. Matrices de trazabilidad

### 6.1. Matriz de trazabilidad: Requisitos vs. Clases del Modelo Conceptual

| Requisito | Usuario | Cliente | Especialista | Gerente | Direccion | Encargo | LineaEncargo | ChecklistCalidad | Modelo | LibroGeometria | Material | UbicacionAlmacen | Proveedor | PedidoMaterial | Envio |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **RI-01** | | | X | X | | | | | X | X | X | | | | |
| **RI-02** | X | | X | X | | | | | | | | | | | |
| **RI-03** | X | X | X | X | X | X | X | | | | | | | | |
| **RI-04** | | X | X | X | | X | X | X | X | | X | | | | |
| **RI-05** | | | | X | | | X | | | | X | X | X | X | |
| **RI-06** | | | | X | X | | | | | | X | | X | X | |
| **RI-07** | X | X | | X | | X | X | | X | | | | | | |
| **RI-08** | X | X | | X | X | X | | | | | | | | | X |
| **RI-09** | | | X | X | | X | X | | X | | X | | | X | |
| **RF-01** | | X | | | | | | | X | X | | | | | |
| **RF-02** | X | | X | X | | | | | | | | | | | |
| **RF-03** | X | X | | X | X | X | X | | | | | | | | |
| **RF-04** | | X | X | X | | X | X | | | | | | | | |
| **RF-05** | | X | | | | X | X | | X | | | | | | |
| **RF-06** | | | | X | | | | | | | X | X | X | | |
| **RF-07** | | | | X | X | | | | | | | | X | X | |
| **RF-08** | | | | X | | X | X | | | | X | | | X | |
| **RF-09** | | X | | X | X | X | | | | | | | | | X |
| **RN-01** | | | X | | | X | | | | | | | | | |
| **RN-02** | | | | X | | | X | | | | X | | X | X | |
| **RN-03** | | | | | | X | X | X | | | | | | | |
| **RN-04** | | | | | | X | X | | | | | | | | |
| **RN-05** | | | | | | X | X | | | | | | | | |
| **RN-06** | | | | | | | X | | X | X | | | | | |
| **RN-07** | X | | X | | | | | | | | | | | | |

---

### 6.2. Matriz de trazabilidad: Requisitos vs. Relaciones, Clases Asociativas y Restricciones

| Requisito | Herencia Usuario | Usuario-Direccion | Proveedor-Direccion | Cliente-Encargo | Especialista-Encargo | Encargo-LineaEncargo | LineaEncargo-Modelo | Modelo-LibroGeometria | LineaEncargo-Checklist | ConsumoMaterial | Material-Ubicacion | LineaPedidoMaterial | Proveedor/Gerente-Pedido | Encargo/Dir-Envio | Restricciones del MC |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| **RI-01** | | | | | | | | X | | | | | | | `{0..1 en LibroGeometria}` |
| **RI-02** | X | | | | | | | | | | | | | | `{Usuario abstracta}`, `{RN-07}` |
| **RI-03** | X | X | | X | | X | | | | | | | | | `{Usuario abstracta}`, `{XOR}` |
| **RI-04** | | | | X | X | X | X | | X | X | | | | | `{Estados del encargo}`, `{Varias bicicletas por encargo}`, `{RN-01}`, `{RN-03}` |
| **RI-05** | | | | | | | | | | X | X | X | X | | `{Reposición}`, `{RN-02a}`, `{RN-02b}` |
| **RI-06** | | | X | | | | | | | | | X | X | | `{XOR}`, `{RN-02a}` |
| **RI-07** | | | | X | | X | X | | | | | | | | `{RN-04}`, `{RN-05}` |
| **RI-08** | | X | | X | | | | | | | | | | X | `{Envío por encargo}` |
| **RI-09** | | | | | X | X | X | | | X | | X | | | `{Varias bicicletas por encargo}` |
| **RF-01** | | | | | | | | X | | | | | | | `{0..1 en LibroGeometria}`, `{RN-06}` |
| **RF-02** | X | | | | | | | | | | | | | | `{RN-07}` |
| **RF-03** | X | X | | X | | X | | | | | | | | | |
| **RF-04** | | | | X | X | X | | | | | | | | | `{Estados del encargo}`, `{RN-01}` |
| **RF-05** | | | | X | | X | X | | | | | | | | `{Estados del encargo}` |
| **RF-06** | | | | | | | | | | | X | X | X | | `{Reposición}`, `{RN-02a}`, `{RN-02b}` |
| **RF-07** | | | X | | | | | | | | | | X | | `{RN-02a}` |
| **RF-08** | | | | | | X | | | | X | | X | X | | |
| **RF-09** | | X | | X | | | | | | | | | | X | `{Envío por encargo}` |
| **RN-01** | | | | | X | | | | | | | | | | `{RN-01}` |
| **RN-02** | | | | | | | | | | X | | X | X | | `{RN-02a}`, `{RN-02b}` |
| **RN-03** | | | | | | X | | | X | | | | | | `{RN-03}`, `{Estados del encargo}` |
| **RN-04** | | | | | | X | | | | | | | | | `{RN-04}` |
| **RN-05** | | | | | | X | | | | | | | | | `{RN-05}` |
| **RN-06** | | | | | | | X | X | | | | | | | `{RN-06}`, `{0..1 en LibroGeometria}` |
| **RN-07** | X | | | | | | | | | | | | | | `{RN-07}` |

## 7. Modelo relacional en 3FN

A partir del modelo conceptual UML y aplicando las reglas de transformación al modelo relacional, se obtienen las siguientes relaciones normalizadas en Tercera Forma Normal (3FN):

- **Usuarios**(usuarioId, nombreCompleto, dni, email, contrasena, telefono)
  - PK(usuarioId)
  - AK(dni)
  - AK(email)

- **Clientes**(usuarioId, clubOFederacion, preferenciaMaterial)
  - PK(usuarioId)
  - FK(usuarioId) / Usuarios

- **Especialistas**(usuarioId, especialidad, anosExperiencia, biografia)
  - PK(usuarioId)
  - FK(usuarioId) / Usuarios

- **Gerentes**(usuarioId)
  - PK(usuarioId)
  - FK(usuarioId) / Usuarios

- **Proveedores**(proveedorId, nombreEmpresa, cif, telefono, email, plazoEntregaMedio, costeMinimoPedido, esHomologado)
  - PK(proveedorId)
  - AK(cif)

- **Direcciones**(direccionId, usuarioId, proveedorId, calle, numero, ciudad, codigoPostal, provincia)
  - PK(direccionId)
  - FK(usuarioId) / Usuarios *(opcional)*
  - FK(proveedorId) / Proveedores *(opcional)*
  - AK(proveedorId)
  - *Nota:* Se cumple la restricción `{XOR}`, por lo que exactamente una de las dos claves ajenas (`usuarioId` o `proveedorId`) debe ser distinta de `NULL`.

- **LibrosGeometria**(libroGeometriaId, codigoPlantilla, stackMm, reachMm, anguloDireccion, anguloTuboSillin, longitudVainasMm, activo)
  - PK(libroGeometriaId)
  - AK(codigoPlantilla)

- **Modelos**(modeloId, libroGeometriaId, nombreComercial, disciplina, tecnicaUnion, precioBase, stockDisponible, tiempoFabricacionDias, descripcion)
  - PK(modeloId)
  - FK(libroGeometriaId) / LibrosGeometria *(opcional)*
  - AK(nombreComercial)

- **Encargos**(encargoId, clienteId, especialistaId, fechaEncargo, fechaEntregaEstimada, fechaEntregaReal, fechaFactura, estado)
  - PK(encargoId)
  - FK(clienteId) / Clientes(usuarioId)
  - FK(especialistaId) / Especialistas(usuarioId)

- **LineasEncargo**(lineaEncargoId, encargoId, modeloId, precioAcordado, numeroSerieBastidor, esPersonalizado, cotasAjustadas, controlCalidadSuperado)
  - PK(lineaEncargoId)
  - FK(encargoId) / Encargos
  - FK(modeloId) / Modelos
  - AK(numeroSerieBastidor)

- **ChecklistsCalidad**(checklistCalidadId, lineaEncargoId, alineacionLaserMm, paresAprieteValidados, sinDefectosSuperficiales, fechaInspeccion)
  - PK(checklistCalidadId)
  - FK(lineaEncargoId) / LineasEncargo
  - AK(lineaEncargoId)

- **Envios**(envioId, encargoId, direccionId, numeroSeguimiento, empresaTransporte, costeEnvio, metodoEnvio, estadoEnvio, fechaEstimadaEntrega)
  - PK(envioId)
  - FK(encargoId) / Encargos
  - FK(direccionId) / Direcciones
  - AK(encargoId)
  - AK(numeroSeguimiento)

- **UbicacionesAlmacen**(ubicacionAlmacenId, pasillo, estanteria, gaveta)
  - PK(ubicacionAlmacenId)
  - AK(pasillo, estanteria, gaveta)

- **Materiales**(materialId, ubicacionAlmacenId, nombre, especificacionTecnica, stockActual, stockMinimo, costeUnidad, certificadoCalidad, esCritico, certificadoConforme)
  - PK(materialId)
  - FK(ubicacionAlmacenId) / UbicacionesAlmacen
  - AK(nombre)

- **ConsumosMaterial**(consumoMaterialId, lineaEncargoId, materialId, unidadesConsumidas)
  - PK(consumoMaterialId)
  - FK(lineaEncargoId) / LineasEncargo
  - FK(materialId) / Materiales
  - AK(lineaEncargoId, materialId)

- **PedidosMaterial**(pedidoMaterialId, gerenteId, proveedorId, fechaPedido, fechaRecepcion)
  - PK(pedidoMaterialId)
  - FK(gerenteId) / Gerentes(usuarioId)
  - FK(proveedorId) / Proveedores

- **LineasPedidoMaterial**(lineaPedidoMaterialId, pedidoMaterialId, materialId, cantidad, precioCompraUnitario)
  - PK(lineaPedidoMaterialId)
  - FK(pedidoMaterialId) / PedidosMaterial
  - FK(materialId) / Materiales
  - AK(pedidoMaterialId, materialId)

---

### Decisiones de diseño y comprobación de 3FN

- **Tratamiento de atributos derivados:** Los atributos derivados del modelo conceptual (`/presupuestoTotal` en `Encargo`, `/fechaCaducidadGarantia` en `LineaEncargo` y `/costeTotal` en `PedidoMaterial`) no se materializan como columnas base en el esquema relacional para evitar redundancias y anomalías de actualización. Se calcularán dinámicamente mediante vistas y funciones SQL en MariaDB.
- **Asociaciones 1:1 opcionales (`0..1`):** En las relaciones `Encargo`–`Envio` y `LineaEncargo`–`ChecklistCalidad`, la clave ajena se coloca en el lado opcional (`Envios` y `ChecklistsCalidad`) marcada además como clave alternativa (`AK`), evitando almacenar valores nulos en `Encargos` y `LineasEncargo`.
- **Asociación `{XOR}` en `Direcciones`:** Colocar `usuarioId` y `proveedorId` (como `AK` para limitar a una dirección por proveedor) en `Direcciones` permite garantizar la exclusión mutua directamente mediante una restricción `CHECK` en la propia tabla.
- **Verificación de 3FN:**
  - **1FN:** Todos los atributos toman un único valor atómico de su dominio y no existen grupos repetidos (las varias bicicletas de un pedido se separan en `LineasEncargo`, y las múltiples direcciones de un usuario en `Direcciones`).
  - **2FN:** Todas las relaciones utilizan una clave primaria simple (identificador sustituto) y, en aquellas con claves alternativas compuestas (`ConsumosMaterial`, `LineasPedidoMaterial`, `UbicacionesAlmacen`), los atributos no primos dependen completamente de toda la clave.
  - **3FN:** Ningún atributo no primo depende transitivamente de una clave candidata, ya que cada tabla modela exclusivamente una entidad o relación del dominio conceptual.

### 7.1. Justificación de la estrategia de transformación de jerarquías

En el modelo conceptual existe una única jerarquía de generalización/especialización `{completa, disjunta}` formada por la superclase abstracta `Usuario` y sus subclases `Cliente`, `Especialista` y `Gerente`. De las tres estrategias posibles, se ha seleccionado **una relación para cada clase de la jerarquía** (`Usuarios`, `Clientes`, `Especialistas` y `Gerentes`) por los siguientes motivos:

1. **Descarte de "una única relación para toda la jerarquía":** Agrupar todas las subclases en `Usuarios` generaría una tabla dispersa con numerosos valores `NULL` (atributos de cliente nulos en especialistas y gerentes, y viceversa). Además, se perdería la integridad referencial directa en `Encargos` y `PedidosMaterial`, obligando a comprobar mediante *triggers* que un `clienteId` sea realmente un cliente, un `especialistaId` un especialista y un `gerenteId` un gerente.
2. **Descarte de "una relación para cada subclase concreta":** Eliminar la tabla `Usuarios` impediría mantener una clave ajena única `usuarioId` desde `Direcciones` hacia los usuarios, además de dificultar el control global de unicidad de `dni` y `email` entre los distintos roles.
3. **Ventajas de la estrategia elegida ("una relación por cada clase"):** Centraliza los datos comunes y las claves alternativas (`dni`, `email`) en `Usuarios`, evita valores nulos innecesarios, permite que `Direcciones` apunte limpiamente a `Usuarios`, y garantiza a nivel de clave ajena que `Encargos` solo referencie a `Clientes` y `Especialistas`, y `PedidosMaterial` solo a `Gerentes`.

### 7.1.  Justificación de la estrategia de transformación de jerarquías

- si se identificaron jerarquías en el MC.


### 8. Matriz de trazabilidad MC/SQL (opcional):

- Restricciones sobre el MC / Elementos del modelo tecnológico (SQL) (Triggers, checks, etc.)
- Incluir Reglas de negocio — Constraints/Triggers en las matrices de trazabilidad para el entregable 3

|       | EntidadX   | AsociaciónX  | RestricciónX  | Entidad2 ...   | 
|:-------|:-------|:-------|:-------|:-------|
| TABLA-1 |        |        |        |        |
| TABLA-2 |        |        |        |        |
| TABLA-3 |        |        |        |        |
| TABLA-4 |        |        |        |        |
| TRIG-1 |        |        |        |        |
| TRIG-2 | X      | X      |        | X      |
| TRIG-3 |        | X      |        | X      |
| TRIG-4 |        |        | X      |        |
| CONST-1 |        |        |        |        |
| CONST-2 | X      | X      |        | X      |
| CONST-3 |        | X      |        | X      |
| CONST-4 |        |        | X      |        |

Se consideran todo tipo de constraints declarativas (aquellas definidas durante el CREATE TABLE).
-- fin entregable 3 --

## Referencias


