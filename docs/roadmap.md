# Hoja de ruta propuesta

Esta secuencia es una propuesta de trabajo, no un compromiso de fechas ni una
especificación funcional. Cada etapa puede ajustarse al revisar la calculadora
V4 y aclarar el dominio.

## Preparación del proyecto

**Estado: completada en esta rama.** Identidad inicial, documentación base, convenciones y
verificaciones automatizadas. No incluye funcionalidad comercial.

## Auditoría de la calculadora HTML V4

**Siguiente etapa prevista.** Inventariar entradas, salidas, fórmulas visibles,
supuestos, ejemplos y discrepancias. Separar observaciones de reglas aprobadas;
no trasladar automáticamente fórmulas a la app.

## Definición del modelo económico, fiscal y matemático

Resolver con el responsable del producto las decisiones pendientes del
[modelo de cálculo](calculation-model.md), incluyendo casos de prueba y
validación de resultados. No comenzar el motor definitivo antes de acordar
estas reglas.

## Implementación incremental

**Propuesta, pendiente de definición detallada.** Implementar primero las reglas
aprobadas del motor Dart puro con pruebas unitarias; después integrarlas con la
interfaz de forma incremental. Acordar persistencia y plataformas solo cuando
los requisitos de uso lo justifiquen.

## Verificación y entrega

**Propuesta.** Verificar los flujos acordados, resultados reproducibles,
accesibilidad y requisitos de distribución antes de decidir un proceso de
publicación.
