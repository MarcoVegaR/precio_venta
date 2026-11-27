# Modelo económico, fiscal y matemático

El motor aún no está implementado. Este documento registra comportamientos
esperados y preguntas que deben resolverse; **no prescribe fórmulas** ni valida
el tratamiento legal de tributos.

## Requisitos expresados

- Implementar el motor en Dart puro, independiente de Flutter y la interfaz.
- Probar unitariamente las reglas aprobadas y verificar los resultados.
- Partir de costos y condiciones de Caracoders Pro Services para calcular el
  monto que facturar, no de un precio impuesto por un cliente.
- Mantener en cada estructura las tasas y condiciones usadas.
- Explicar cómo se distribuye el dinero facturado entre costos, obligaciones,
  reservas, efectivo recibido y utilidad estimada.
- Mantener la rentabilidad porcentual deseada cuando una mejora de costos o
  tratamiento fiscal permita reducir el precio necesario.

## Conceptos que el modelo debe representar

### Operación y partidas

Una estructura representa una futura factura y agrupa productos y/o servicios,
cantidades y costos particulares. El catálogo ofrece valores habituales como
referencia, pero el costo de la partida puede modificarse para la operación.

Se deben poder distinguir costos de adquisición en bolívares y en divisas y
las condiciones reales de pago. Tasas BCV y efectiva se establecen por
estructura. El diferencial solo incide en adquisiciones que requieren comprar
divisas bajo las condiciones de la operación; no se aplica por el solo hecho de
que el precio esté expresado en USD.

### Costos, gastos y comisiones

El modelo distingue costo económico de tratamiento fiscal. Los gastos pueden
ser específicos o generales; las comisiones, específicas o generales, fijas o
porcentuales. La cuota de mantenimiento empresarial puede ser una incidencia
económica sin presumirse gasto fiscal deducible.

Para un concepto se pueden necesitar condiciones separadas de soporte,
deducibilidad, IVA pagado y aprovechamiento/recuperabilidad del IVA. La
existencia de un documento no determina automáticamente todas esas
propiedades. No se almacenan documentos de soporte.

Una comisión porcentual se describe como porcentaje de utilidad, pero queda
pendiente acordar qué utilidad constituye su base y cómo resolver su interacción
con impuestos y la propia comisión.

### Obligaciones y retenciones

Los conceptos de IVA, ISLR, contribuciones, obligaciones y retenciones deben
ser configurables, seleccionables y evaluados con bases definidas. Algunos
parámetros pueden cargarse por sector y modificarse en una estructura. La
selección expresa qué se simula; no representa una conclusión jurídica sobre
obligatoriedad.

Las obligaciones generales se evalúan a nivel de estructura, no mediante
clasificación automática de cada partida. Una retención acreditable se distingue
de un impuesto adicional y afecta el efectivo recibido, no debe duplicarse
como carga tributaria. Estimaciones de obligaciones anuales no equivalen a una
liquidación anual.

### Resultados que deben poder explicarse

El modelo debe distinguir, al menos conceptualmente:

- Precio antes de IVA, IVA y total a facturar.
- Costos/gastos económicos y su tratamiento fiscal.
- Utilidad y rentabilidad netas estimadas.
- Retenciones, efectivo efectivamente recibido y obligaciones pendientes.
- Distribución proyectada entre pagos, gastos, comisiones, impuestos,
  contribuciones y reservas.

Facturado, recibido y utilidad no son magnitudes equivalentes. La distribución
es informativa; el sistema no realiza cobros, pagos ni asientos contables.

## Propuestas

- Antes de codificar, auditar la calculadora HTML V4 y documentar entradas,
  salidas, supuestos, ejemplos y divergencias.
- Para cada regla acordada, documentar su significado, entradas, salida, casos
  de prueba y fuente de validación.
- Construir el motor Dart puro de forma incremental y probarlo separado de la
  interfaz.

## Decisiones pendientes: no inferir

- Definición algebraica de rentabilidad neta (base, numerador y denominador).
- Función exacta de tasa BCV y tasa efectiva, conversión, diferencial y
  redondeo.
- Tratamiento del IVA en costo, precio, créditos fiscales y gastos con IVA
  incluido o adicional.
- Bases, orden, acumulación y deducibilidad para ISLR y cada obligación.
- Relación entre comisión porcentual, utilidad, impuestos y precio requerido.
- Efecto cuantitativo de costos no deducibles y de IVA no recuperable.
- Cálculo del efectivo recibido ante retenciones sin volver a cargar como gasto
  una retención acreditable.
- Precisión monetaria, moneda de cálculo, reglas de redondeo y formato.
- Distribución del precio entre partidas y tratamiento de estructuras mixtas.
- Casos límite, validaciones y ejemplos de referencia para comparar con V4.
- Fuentes y responsables que validarán cambios en parámetros tributarios.

No implementar una fórmula ni fijar una tasa hasta que el modelo económico,
fiscal y matemático correspondiente sea definido y validado.
