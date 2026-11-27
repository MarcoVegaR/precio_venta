# Instrucciones para agentes

## Principios del proyecto

- Usa Flutter estable 3.50.1 y el Dart incluido con esa versión.
- Mantén una estructura pequeña y responsabilidades claras; no agregues capas,
  abstracciones, gestores de estado ni dependencias sin una necesidad aprobada.
- No implementes requisitos, reglas de negocio, fórmulas económicas o tributarias
  que no estén documentadas y acordadas.
- No alteres identificadores técnicos ni configuración de plataformas sin una
  razón concreta y autorización.
- No incorpores backend, servicios externos, persistencia ni autenticación sin
  una decisión explícita.

## Motor de cálculo

- El futuro motor se implementará en Dart puro, independiente de Flutter y de
  widgets.
- Sus reglas deberán contar con pruebas unitarias.
- No fijes fórmulas, redondeos, representación monetaria ni tratamiento fiscal
  por inferencia; consulta la documentación y registra las decisiones pendientes.

## Código y verificaciones

- Sigue el formato y convenciones idiomáticas de Dart; nombres de archivos en
  `snake_case`, tipos en `UpperCamelCase` e identificadores en `lowerCamelCase`.
- Mantén la lógica de negocio fuera de los widgets.
- Antes de cerrar cambios ejecuta:
  `dart format --output=none --set-exit-if-changed lib test`,
  `flutter analyze` y `flutter test`.
- Añade o actualiza pruebas para el comportamiento que modifiques.

## Git y documentación

- El flujo actual es de una sola persona: trabaja directamente en `main` y
  realiza commits y push a esa rama.
- Usa Conventional Commits, por ejemplo `feat: agregar cálculo de costos` o
  `docs: documentar modelo de cálculo`.
- Ejecuta las verificaciones locales antes de cada push y mantén `main`
  funcional. Pull requests y ramas de trabajo son opcionales si cambia el
  modelo de colaboración.
- Distingue en la documentación los requisitos acordados, las propuestas y las
  decisiones pendientes. No presentes propuestas como requisitos aprobados.
- No incluyas secretos, credenciales ni datos comerciales sensibles.
