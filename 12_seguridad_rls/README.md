# 12 — Seguridad con Row Level Security

Este laboratorio demuestra que dos usuarios pueden ejecutar `SELECT` sobre la misma tabla y recibir resultados diferentes según las políticas de seguridad.

## Orden de ejecución

1. `00_crear_tabla_avisos.sql`
2. `01_activar_rls_y_politicas.sql`
3. `02_probar_como_anon.sql`
4. `03_probar_como_authenticated.sql`
5. `04_limpiar_rls.sql`, solamente al finalizar.

## Conceptos

- `anon`: rol utilizado para solicitudes públicas.
- `authenticated`: rol utilizado para usuarios que iniciaron sesión.
- `GRANT`: permite una operación sobre una tabla.
- RLS: controla qué filas puede consultar o modificar el rol.
- `USING`: condición aplicada a filas existentes.
- `WITH CHECK`: condición aplicada a datos nuevos o modificados.
- Una política ausente puede bloquear una operación aunque exista un `GRANT`.

Los scripts están diseñados como demostración académica y contienen explicaciones paso a paso.
