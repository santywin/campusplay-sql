-- Verificación rápida de instalación
SELECT 'carreras' AS tabla, COUNT(*) AS registros FROM carreras
UNION ALL SELECT 'estudiantes', COUNT(*) FROM estudiantes
UNION ALL SELECT 'docentes', COUNT(*) FROM docentes
UNION ALL SELECT 'materias', COUNT(*) FROM materias
UNION ALL SELECT 'matriculas', COUNT(*) FROM matriculas
UNION ALL SELECT 'calificaciones', COUNT(*) FROM calificaciones
UNION ALL SELECT 'pagos', COUNT(*) FROM pagos
UNION ALL SELECT 'eventos', COUNT(*) FROM eventos
UNION ALL SELECT 'participaciones_eventos', COUNT(*) FROM participaciones_eventos
UNION ALL SELECT 'libros', COUNT(*) FROM libros
UNION ALL SELECT 'prestamos_libros', COUNT(*) FROM prestamos_libros;
