# Modelo de cálculo

## Estado

El motor de cálculo todavía no está implementado. Este documento registra el
enfoque acordado y los elementos que deben investigarse; no contiene fórmulas
económicas ni tributarias.

## Requisito acordado

- El futuro motor estará implementado en Dart puro y será independiente de
  Flutter y de la interfaz.
- Las reglas implementadas tendrán pruebas unitarias exhaustivas, incluidos
  casos límite una vez que estos se definan.
- Los resultados deberán poder verificarse y explicarse al usuario.

## Entradas a investigar a partir del alcance

La estructura preliminar menciona nombre y tipo de operación; tasas BCV y
efectiva de adquisición; productos o servicios, cantidades, costos y moneda o
condición de adquisición; gastos y comisiones específicos o generales; soporte
fiscal; impuestos y contribuciones seleccionados; retenciones; y rentabilidad
neta deseada.

La lista es un inventario conceptual, no un contrato de datos definitivo.

## Propuestas

- Mantener las reglas y cálculos en Dart puro sin dependencias de Flutter.
- Escribir pruebas unitarias para cada regla aprobada antes de conectarla con la
  interfaz.
- Documentar supuestos, entradas, salidas, ejemplos y redondeos junto a cada
  regla cuando hayan sido acordados.
- Usar la calculadora HTML V4 como referencia de auditoría, no como autoridad
  automática ante contradicciones.

## Decisiones pendientes

- Fórmulas de conversión y diferencial cambiario.
- Base, orden y tratamiento de gastos y comisiones.
- Aplicabilidad y cálculo de impuestos, contribuciones y retenciones.
- Definición matemática de rentabilidad bruta y neta, y su relación con el monto
  a facturar.
- Reglas de redondeo, precisión, moneda de cálculo y presentación.
- Tratamiento de costos o gastos sin soporte fiscal suficiente.
- Casos inválidos, límites y precedencia cuando las reglas entren en conflicto.
- Forma de validar matemáticamente los resultados de la V4 y sus ejemplos.

No se deben inferir ni codificar estos puntos sin revisión y aprobación del
modelo económico, fiscal y matemático.
