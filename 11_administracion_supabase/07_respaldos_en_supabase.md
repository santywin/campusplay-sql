# Respaldos en Supabase

## Objetivo

Reconocer cómo se gestionan los respaldos en una plataforma administrada. En Supabase, el estudiante no ejecuta sentencias como `BACKUP DATABASE`, porque ese comando pertenece a SQL Server. La administración de respaldos se realiza desde la plataforma o mediante herramientas de PostgreSQL.

## Actividad de exploración

1. Abra el proyecto CampusPlay.
2. Ingrese a la configuración del proyecto.
3. Localice la sección relacionada con base de datos o respaldos.
4. Observe qué opciones están disponibles en el plan utilizado.
5. No active servicios de pago.
6. Tome una captura sin mostrar contraseñas, claves o cadenas de conexión.

## Preguntas

1. ¿Qué es un respaldo?
2. ¿Por qué es necesario comprobar que un respaldo puede restaurarse?
3. ¿Qué diferencia existe entre respaldar y monitorear?
4. ¿Qué haría si una tabla fuera eliminada por accidente?
5. ¿Por qué conviene conservar una copia fuera del servidor principal?

## Idea para explicar en clase

Un respaldo no es útil únicamente porque exista. Debe estar actualizado, protegido y haber sido probado mediante una restauración. La estrategia depende de la importancia de los datos y del tiempo máximo de pérdida aceptable.
