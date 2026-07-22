-- Ejecutar únicamente al terminar las prácticas de administración.

DROP TRIGGER IF EXISTS trg_auditoria_pagos ON pagos;
DROP FUNCTION IF EXISTS registrar_auditoria_pagos();
DROP TABLE IF EXISTS auditoria_pagos;

DROP VIEW IF EXISTS vista_estudiantes_activos;
DROP VIEW IF EXISTS vista_pagos_pendientes;
DROP VIEW IF EXISTS vista_resumen_carreras;

DROP INDEX IF EXISTS idx_estudiantes_ciudad;
DROP INDEX IF EXISTS idx_pagos_estado;
DROP INDEX IF EXISTS idx_eventos_fecha;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM campusplay_lector;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM campusplay_editor;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM campusplay_lector;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM campusplay_editor;
REVOKE USAGE ON SCHEMA public FROM campusplay_lector, campusplay_editor;

DROP ROLE IF EXISTS campusplay_lector;
DROP ROLE IF EXISTS campusplay_editor;
