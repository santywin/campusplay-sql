# 12 - Seguridad básica con Row Level Security (RLS)

RLS permite decidir qué filas puede consultar o modificar cada rol.
El laboratorio utiliza una tabla independiente llamada `avisos_rls`.

## Orden

1. `00_crear_tabla_avisos.sql`
2. `01_activar_rls_y_politicas.sql`
3. `02_probar_como_anon.sql`
4. `03_probar_como_authenticated.sql`
5. `04_limpiar_rls.sql` solamente al finalizar

Los cambios realizados en las pruebas se ejecutan dentro de transacciones y terminan con `ROLLBACK`, por lo que no se conservan.
