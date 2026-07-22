-- ============================================================================
-- CAMPUSPLAY SQL - TRANSACCIÓN CON COMMIT
-- Archivo: 02_commit.sql
--
-- OBJETIVO:
-- Realizar una transferencia y confirmar los cambios.
--
-- IDEA CENTRAL:
-- COMMIT guarda de manera permanente todas las operaciones ejecutadas
-- desde BEGIN.
-- ============================================================================


-- Iniciar la transacción.
BEGIN;


-- Ana entrega 50.
UPDATE cuentas_laboratorio
SET saldo = saldo - 50
WHERE titular = 'Ana';


-- Luis recibe 50.
UPDATE cuentas_laboratorio
SET saldo = saldo + 50
WHERE titular = 'Luis';


-- Confirmar las dos operaciones.
COMMIT;


-- Comprobar el nuevo saldo.
SELECT *
FROM cuentas_laboratorio
ORDER BY id_cuenta;


-- RESULTADO ESPERADO SI PARTIMOS DE LOS VALORES INICIALES:
-- Ana: 450.00
-- Luis: 350.00
--
-- Para repetir exactamente el ejemplo, ejecute antes 05_reiniciar_cuentas.sql.
