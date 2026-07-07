-- Funciones de agregación
SELECT COUNT(*) AS total_estudiantes FROM estudiantes;
SELECT ROUND(AVG(promedio),2) AS promedio_general FROM estudiantes;
SELECT MAX(promedio) AS mejor_promedio, MIN(promedio) AS menor_promedio FROM estudiantes;
SELECT SUM(monto) AS total_pagado FROM pagos WHERE estado = 'Pagado';
