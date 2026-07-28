# Respaldos en Supabase

## Objetivo

Comprender que Supabase utiliza PostgreSQL y administra respaldos desde la plataforma. La disponibilidad, retención y descarga dependen del plan y de si el proyecto utiliza respaldos físicos o Point-in-Time Recovery (PITR).

## Actividad

1. Abra el proyecto de práctica.
2. Ingrese en **Database** y localice **Backups**.
3. Revise las opciones disponibles en el plan, sin activar servicios pagados.
4. Identifique si existe un respaldo diario, respaldo físico o PITR.
5. Tome una captura sin mostrar contraseñas, claves API ni cadenas de conexión.
6. Revise conceptualmente las alternativas `supabase db dump` y `pg_dump` para generar un respaldo lógico.

## Preguntas

1. ¿Qué diferencia existe entre respaldo diario y PITR?
2. ¿Por qué debe probarse una restauración?
3. ¿Qué diferencia existe entre monitorear y respaldar?
4. ¿Qué pérdida máxima de datos sería aceptable para un sistema académico?
5. ¿Por qué una copia externa puede complementar el respaldo administrado?

## Precaución

No restaure ni reemplace una base de producción durante una práctica. Utilice un proyecto de prueba.
