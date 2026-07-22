# 10 — Transacciones

Esta carpeta utiliza la tabla `cuentas_laboratorio` para explicar cómo se controlan varias operaciones que deben ejecutarse como una sola unidad.

## Orden sugerido

1. `00_preparar_cuentas.sql`
2. `01_rollback.sql`
3. Ejecutar `05_reiniciar_cuentas.sql`
4. `02_commit.sql`
5. Ejecutar `05_reiniciar_cuentas.sql`
6. `03_savepoint.sql`
7. Ejecutar `05_reiniciar_cuentas.sql`
8. `04_error_controlado.sql`

## Conceptos

- `BEGIN`: inicia una transacción.
- `COMMIT`: confirma los cambios.
- `ROLLBACK`: cancela los cambios.
- `SAVEPOINT`: crea un punto intermedio dentro de una transacción.
- `ROLLBACK TO SAVEPOINT`: deshace solo la parte posterior al punto.
- `CHECK`: evita guardar valores que incumplen una regla.

Los archivos están comentados para que puedan utilizarse como explicación durante la clase.
