# Hoja de ruta propuesta

La secuencia organiza el trabajo a partir del contexto del producto. No asigna
fechas ni sustituye la aprobación de reglas de negocio.

## 1. Preparación del proyecto — completada

Base Flutter, identidad inicial, documentación, convenciones e integración
continua. No contiene funcionalidades comerciales.

## 2. Auditar la calculadora HTML V4 — siguiente etapa

Inventariar su interfaz, entradas, salidas, fórmulas, supuestos, tasas,
ejemplos, casos y limitaciones. Contrastar con el alcance actual. Registrar
discrepancias y separar lo que hace V4 de lo que se ha acordado para Precio
Venta. No portar automáticamente fórmulas ni replicar su interfaz.

## 3. Definir y validar el modelo económico, fiscal y matemático

Resolver las decisiones pendientes del
[modelo de cálculo](calculation-model.md), incluidos rentabilidad,
comisiones, diferencial cambiario, deducibilidad, IVA, impuestos, retenciones,
precisión y ejemplos de comprobación. Los valores tributarios ilustrativos
requieren validación antes de usarse como configuración normativa.

## 4. Implementar el motor de cálculo

Propuesta: implementar en Dart puro, independiente de Flutter, las reglas
aprobadas con pruebas unitarias antes de integrarlas a la experiencia visual.
No anticipar reglas sin definir.

## 5. Construir la experiencia funcional

Propuesta: comenzar por la calculadora como espacio de trabajo principal y
añadir progresivamente catálogo, configuración reutilizable e historial según
el alcance acordado. Mantener la pantalla sencilla para casos básicos y
permitir consultar detalles en operaciones complejas.

La necesidad de conservar/recuperar estructuras está expresada; el mecanismo de
persistencia y las plataformas definitivas quedan pendientes y no se seleccionan
en esta hoja de ruta.

## 6. Verificar resultados y preparar distribución

Propuesta: validar flujos acordados, reproducibilidad de resultados,
explicabilidad y requisitos de uso/distribución. Definir el proceso de entrega
cuando se acuerden las plataformas objetivo.
