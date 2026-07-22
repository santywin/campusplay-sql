# 10 - Transacciones en PostgreSQL

Una transacción agrupa varias operaciones como una sola unidad de trabajo.

- `BEGIN`: inicia la transacción.
- `COMMIT`: confirma los cambios.
- `ROLLBACK`: deshace los cambios.
- `SAVEPOINT`: crea un punto intermedio al cual se puede regresar.

## Orden

1. `00_preparar_cuentas.sql`
2. `01_rollback.sql`
3. `02_commit.sql`
4. `03_savepoint.sql`
5. `04_error_controlado.sql`
6. `05_reiniciar_cuentas.sql`
