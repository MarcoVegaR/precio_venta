# Producto: Precio Venta

Este documento separa lo expresado como alcance del producto de las propuestas
de preparación y de las decisiones que aún requieren definición. No determina
reglas contables, económicas ni tributarias.

## Requisitos y alcance descritos

### Objetivo

Desarrollar una aplicación sencilla, rápida y configurable para ayudar a
determinar el precio de venta y el monto total a facturar en operaciones
comerciales en Venezuela. La pregunta central es:

> ¿Cuánto debo facturar para recuperar mi inversión, cubrir todas mis
> obligaciones y obtener la rentabilidad neta que deseo?

### Usuarios y problema

Los usuarios previstos son empresarios, comerciantes, profesionales
independientes y responsables de preparar ofertas para el sector público o
privado. La aplicación debe facilitar el cálculo a personas que no
necesariamente tienen conocimientos especializados de contabilidad o
tributación.

La necesidad identificada es considerar conjuntamente, según cada operación:

- Diferencias entre tasa BCV y costo efectivo de adquisición de divisas.
- Productos y servicios con distintas condiciones de adquisición.
- Gastos específicos y generales.
- Comisiones específicas y generales.
- Costos y gastos con distinto soporte fiscal.
- Impuestos, contribuciones y retenciones aplicables.
- Rentabilidad neta esperada.

### Principios expresados

Simplicidad, rapidez, configurabilidad, flexibilidad, transparencia,
reutilización y precisión verificable.

### Capacidades incluidas en el alcance preliminar del MVP

1. **Calculadora comercial:** configurar una estructura de operación, tipo de
   venta (público o privado), tasas, productos/servicios, cantidades, costos,
   condiciones de adquisición, gastos, comisiones, soporte fiscal, impuestos,
   contribuciones, retenciones y rentabilidad neta. El resultado principal
   esperado es el total a facturar, acompañado de información complementaria.
2. **Productos y servicios:** catálogo reutilizable con costos y condiciones
   habituales de adquisición.
3. **Historial:** guardar, consultar, editar y duplicar estructuras de costos.
4. **Configuración:** administrar parámetros predeterminados, impuestos,
   contribuciones y retenciones.

Este alcance es una descripción inicial del MVP, no una especificación
matemática ni una autorización para implementar reglas fiscales no acordadas.

## Propuestas de preparación

- Mantener la interfaz y el cálculo separados, con la lógica comercial fuera de
  widgets.
- Desarrollar el futuro motor en Dart puro y cubrir sus reglas con pruebas
  unitarias.
- Auditar primero la calculadora HTML V4 como referencia para identificar
  comportamientos y discrepancias, sin asumir que sus reglas son definitivas.

Estas propuestas no agregan comportamiento al producto.

## Decisiones pendientes

- Definición precisa de costos, diferencial cambiario y conversión de monedas.
- Tratamiento y orden de gastos, comisiones, impuestos, contribuciones y
  retenciones.
- Qué significa y cómo se obtiene la rentabilidad neta deseada.
- Cuándo un soporte fiscal se considera suficiente y qué efectos tiene.
- Datos mínimos, validaciones y resultados complementarios de una operación.
- Qué parámetros serán editables por operación y cuáles serán predeterminados.
- Cómo verificar y aprobar la vigencia de reglas tributarias.
- Persistencia, plataformas definitivas y distribución.
