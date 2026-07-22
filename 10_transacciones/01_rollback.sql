-- ============================================================================
-- CAMPUSPLAY SQL - TRANSACCIÓN CON ROLLBACK
-- Archivo: 01_rollback.sql
--
-- OBJETIVO:
-- Realizar una transferencia temporal y luego deshacerla.
--
-- IDEA CENTRAL:
-- ROLLBACK cancela todos los cambios realizados desde BEGIN.
-- ============================================================================


-- Ver los saldos antes de iniciar.
SELECT *
FROM cuentas_laboratorio
ORDER BY id_cuenta;


-- BEGIN inicia una transacción.
BEGIN;


-- Restar 100 a la cuenta de Ana.
UPDATE cuentas_laboratorio
SET saldo = saldo - 100
WHERE titular = 'Ana';


-- Sumar los mismos 100 a la cuenta de Luis.
UPDATE cuentas_laboratorio
SET saldo = saldo + 100
WHERE titular = 'Luis';


-- En este momento los cambios existen dentro de la transacción,
-- pero todavía no se han confirmado de forma permanente.
SELECT *
FROM cuentas_laboratorio
ORDER BY id_cuenta;


-- ROLLBACK deshace las dos actualizaciones.
ROLLBACK;


-- Los saldos deben regresar a sus valores originales.
SELECT *
FROM cuentas_laboratorio
ORDER BY id_cuenta;


-- RESULTADO ESPERADO AL FINAL:
-- Ana: 500.00
-- Luis: 300.00
