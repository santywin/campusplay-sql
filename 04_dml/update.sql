-- DML: UPDATE
UPDATE estudiantes
SET ciudad = 'Cuenca'
WHERE id_estudiante = 1;

UPDATE pagos
SET estado = 'Pagado', fecha_pago = CURRENT_DATE
WHERE id_pago = 1;
