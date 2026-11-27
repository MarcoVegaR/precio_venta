# Precio Venta: contexto y alcance del producto

Este documento registra el contexto y las necesidades expresadas por el
responsable del producto. Distingue el **alcance funcional descrito** de las
**propuestas** de trabajo y las **decisiones pendientes**. La inclusión de una
obligación o porcentaje como concepto a considerar no valida su aplicabilidad
legal ni su tasa.

## Requisitos y contexto expresados

### Propósito y usuario

Precio Venta es una herramienta de uso personal e interno de **Caracoders Pro
Services**, empresa que opera comercialmente en Venezuela. No es un SaaS, un
producto para terceros ni un sistema administrativo integral.

La aplicación debe responder:

> ¿Cuánto debemos facturar para recuperar la inversión, cubrir los costos,
> gastos y obligaciones aplicables y obtener la rentabilidad neta deseada?

El cálculo parte de los costos, condiciones comerciales y rentabilidad que
establecemos nosotros. No evalúa precios impuestos por clientes ni decide si
aceptar ofertas de terceros.

### Principios del producto

- Sencillez y rapidez para operaciones simples y complejas.
- Parámetros habituales reutilizables y modificables para cada operación.
- Resultados actualizados automáticamente.
- Presentación inicial de lo esencial y acceso a detalles cuando se requieran.
- Complejidad matemática en el motor, no en el uso cotidiano.
- Resultados transparentes y verificables.

Una operación sencilla (por ejemplo, un producto sin gastos ni comisiones
adicionales) debe requerir pocos pasos. Una operación compleja debe admitir
elementos adicionales sin convertir la experiencia en una hoja de cálculo.

### Unidad de trabajo y límites

La unidad principal es una **estructura de costos** que representa el cálculo
económico de una futura factura y puede contener varios productos, servicios o
ambos. Cada estructura tiene condiciones cambiarias, comerciales y fiscales,
y una rentabilidad neta deseada propias.

La responsabilidad de la app termina en determinar, presentar y conservar la
estructura y sus resultados. No emite la factura fiscal ni gestiona el cobro.

### Áreas funcionales preliminares

1. **Calculadora comercial:** espacio principal para elaborar una estructura y
   obtener el monto necesario a facturar.
2. **Productos y servicios:** catálogo básico reutilizable.
3. **Historial:** conservación, consulta, edición, duplicación, búsqueda y
   eliminación de estructuras; exportación de resultados.
4. **Configuración:** parámetros reutilizables, conceptos tributarios,
   contribuciones, obligaciones, retenciones y valores predeterminados.

El alcance es especializado en determinar precios de venta. Se excluyen
expresamente inventario, almacenes, proveedores, compras, CRM/clientes,
facturación, contabilidad, nómina, cuentas por cobrar/pagar, gestión documental,
vendedores, contratos, declaraciones tributarias, planificación fiscal anual,
interpretación automática de legislación y dashboards empresariales.

## Comportamiento funcional descrito

### Estructura y catálogo

La estructura debe permitir identificar la operación, seleccionar sector
público o privado, fijar tasas, productos y servicios, cantidades, costos,
gastos, comisiones, obligaciones seleccionadas y rentabilidad deseada.

El catálogo reutilizable podrá incluir nombre, referencia opcional, tipo
(producto o servicio), descripción opcional, costo referencial, condición
habitual de adquisición y tratamiento fiscal habitual. El costo del catálogo no
es un precio de venta definitivo. Al usar un concepto en una estructura se
podrán cambiar cantidad y costo conforme a esa operación. También se podrán
incorporar conceptos que todavía no estén registrados.

No se requiere inventario, existencias, almacenes, movimientos de mercancía ni
órdenes de compra.

### Sector y conceptos predeterminados

Al crear una estructura se selecciona si es del sector público o privado. El
comportamiento expresado es preseleccionar para el sector público el concepto
de responsabilidad social Negro Primero con **3% de referencia**; para el
sector privado no debe preseleccionarse. El usuario puede modificar la
selección. El porcentaje y los valores generales deben ser configurables,
modificables por estructura y revisables ante cambios contractuales,
comerciales o legales.

La selección o deselección de un concepto es una condición de simulación. La
app no interpretará automáticamente la legislación ni determinará
jurídicamente qué obligaciones corresponden. El 3% citado es referencial, no
una tasa normativa validada.

Las obligaciones generales se seleccionan a nivel de la estructura/factura,
no automáticamente examinando cada producto. El usuario puede incluirlas o
desactivarlas según la operación. Si desea analizar conceptos de manera
independiente, puede elaborar estructuras separadas.

### Tasas y adquisición de divisas

Cada estructura conserva tanto la tasa oficial BCV como la tasa efectiva de
adquisición de divisas. El diferencial debe calcularse y aplicarse solo a las
adquisiciones que realmente requieren divisas bajo esas condiciones.

Si un proveedor acepta bolívares a tasa BCV por un bien expresado en dólares,
no se debe aplicar automáticamente el costo diferencial de comprar divisas.
Cada concepto debe poder describir sus condiciones particulares. También se
distingue el costo económico del diferencial de su reconocimiento fiscal.

### Gastos y comisiones

Se necesitan gastos específicos por producto/servicio y gastos generales de la
operación. Cada gasto se registra de forma sencilla mediante concepto, monto y
tratamiento fiscal. Puede existir una cuota de mantenimiento empresarial como
incidencia económica, pero no debe presumirse deducible fiscalmente sin gastos
reales admisibles. No se requiere un módulo independiente de gastos.

Las comisiones pueden ser específicas o generales y, inicialmente, de monto
fijo o porcentaje de utilidad. Cada una debe contemplar condiciones fiscales:
soporte, deducibilidad, IVA incluido o adicional y retenciones. No se gestionan
vendedores, nómina ni cuentas por pagar. La base exacta de utilidad para una
comisión porcentual queda pendiente de definición.

### Tratamiento fiscal de costos, gastos y comisiones

La estructura debe distinguir, cuando corresponda:

- Costo económico y costo fiscalmente deducible o no deducible.
- IVA pagado, fiscalmente aprovechable o no recuperable.
- Efecto tributario estimado de la no deducibilidad.
- Existencia de soporte fiscal suficiente, como condición prevista.

La existencia de factura, deducibilidad y aprovechamiento del IVA son
condiciones relacionadas, pero distintas. Se proyectan condiciones; no se
adjuntan, digitalizan ni almacenan documentos. Los escenarios sin soporte
suficiente sirven para cuantificar riesgos económicos/tributarios, no para
legitimar gastos improcedentes.

### Impuestos, contribuciones, obligaciones y retenciones

Entre los conceptos identificados para evaluar están IVA, ISLR, Negro Primero,
impuesto municipal de actividades económicas, LOCTI, CONATI, Fondo Nacional
del Deporte, Fondo Nacional Antidrogas, impuesto a los Grandes Patrimonios,
FONACIT cuando corresponda, timbres fiscales, IGTF y otras obligaciones.

Los conceptos, tasas, bases y orden deben validarse. La app calcula conceptos
configurados; no decide automáticamente su procedencia legal. Obligaciones
anuales pueden representarse como estimaciones de incidencia en la operación,
sin liquidar impuestos anuales.

Las retenciones consideradas incluyen IVA, ISLR, municipales y otras que
correspondan. Una retención acreditable no es un impuesto adicional. Se deben
distinguir monto facturado, retenido, efectivo recibido y obligaciones por
pagar o reservar. No se gestionan declaraciones, comprobantes ni cuentas por
cobrar.

### Resultados requeridos

El total a facturar es el resultado principal. Se espera visualizar inicialmente:

- Precio de venta antes de IVA, IVA y total a facturar.
- Costo económico consolidado, rentabilidad neta y utilidad neta estimada.
- Dinero que se recibirá efectivamente.
- Efectivo disponible luego de pagos y reservas correspondientes.

El detalle debe explicar la estructura de costos; costos deducibles y no
deducibles; IVA pagado y créditos fiscales aprovechables o no recuperables;
impacto tributario estimado; incidencia de impuestos, contribuciones y
retenciones; y distribución proyectada entre proveedores, divisas, gastos,
comisiones y reservas. Es información, no ejecución de pagos ni registro
contable.

Al mejorar legítimamente los costos o el tratamiento fiscal, el precio
necesario debe poder reducirse manteniendo la misma rentabilidad objetivo; la
eficiencia no debe elevar automáticamente el porcentaje de rentabilidad.

### Configuración y conservación

Se desea parametrizar conceptos y valores habituales (por ejemplo, tasas,
obligaciones por sector, retenciones, tratamientos y rentabilidad
predeterminados) y reutilizarlos. La estructura carga esos valores, pero admite
cambios propios. Cambiar parámetros generales no debe alterar retroactivamente
estructuras guardadas.

Se necesitan guardar, consultar, editar, duplicar, buscar, eliminar y exportar
estructuras. La tecnología concreta para conservarlas aún no está decidida.

### Experiencia esperada

La calculadora es la pantalla principal y el usuario debe elaborar una
estructura desde un mismo espacio de trabajo. Se esperan selección de sector,
tasas, búsqueda/selección de conceptos, partidas, gastos, comisiones,
obligaciones, rentabilidad y resultado actualizado automáticamente. El total a
facturar tiene máxima prominencia; detalles y configuración avanzada pueden
estar disponibles bajo demanda. Esto expresa comportamiento y prioridades, no
un diseño visual final.

## Propuestas de trabajo

- Auditar la calculadora HTML V4 para inventariar comportamiento, fórmulas,
  supuestos, casos y discrepancias; usarla como referencia, no como autoridad.
- Definir y validar el modelo económico/fiscal/matemático antes de portar reglas.
- Implementar el futuro motor en Dart puro, independiente de Flutter, con
  pruebas unitarias.

## Decisiones pendientes

- Base matemática de rentabilidad neta y de la utilidad para comisiones.
- Fórmulas, precedencia, bases, redondeos y precisión de tasas, costos,
  gastos, comisiones, impuestos, contribuciones y retenciones.
- Reglas fiscales vigentes y mecanismo de revisión/aprobación de parámetros.
- Asignación del precio total a productos cuando sea necesaria.
- Datos mínimos, validaciones, escenarios límite y detalle del resultado.
- Mecanismo de persistencia y plataformas de distribución.

Los porcentajes ilustrativos, incluida la referencia de Negro Primero al 3%,
no se deben tratar como tasas legalmente validadas.
