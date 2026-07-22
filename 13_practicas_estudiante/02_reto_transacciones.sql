-- ============================================================================
-- RETO 2 - TRANSACCIONES
--
-- OBJETIVO:
-- Utilizar COMMIT, ROLLBACK y SAVEPOINT en situaciones sencillas.
--
-- PREPARACIÓN:
-- Ejecute 10_transacciones/00_preparar_cuentas.sql.
-- ============================================================================


-- 1. Reinicie las cuentas con:
-- 10_transacciones/05_reiniciar_cuentas.sql


-- 2. Cree una transacción que transfiera 75 de Ana hacia Luis.
-- Debe contener BEGIN, dos UPDATE y COMMIT.




-- 3. Cree una segunda transferencia de 40 de Luis hacia Ana.
-- Muestre los cambios antes de finalizar y deshágalos con ROLLBACK.




-- 4. Inserte una cuenta llamada Pedro con saldo 150.
-- Después del INSERT cree un SAVEPOINT.
-- Cambie el saldo de Pedro a 10.
-- Regrese al SAVEPOINT y confirme la transacción.




-- 5. Muestre los saldos finales ordenados por id_cuenta.


