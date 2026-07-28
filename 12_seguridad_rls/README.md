# 12 — Seguridad con Row Level Security

## Orden

1. `00_crear_tabla_avisos.sql`
2. `01_activar_rls_y_politicas.sql`
3. `02_probar_como_anon.sql`
4. `03_probar_como_authenticated.sql`
5. `04_limpiar_rls.sql`, únicamente al finalizar.

## Resultado importante

Sin una política `DELETE`, el rol `authenticated` tiene permiso general por `GRANT`, pero RLS no autoriza ninguna fila. En la prueba, `DELETE` normalmente afecta cero filas; no debe describirse obligatoriamente como un error.
