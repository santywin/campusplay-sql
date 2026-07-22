-- ============================================================================
-- CAMPUSPLAY SQL - ERROR CONTROLADO EN UNA TRANSACCIÓN
-- Archivo: 04_error_controlado.sql
--
-- OBJETIVO:
-- Comprender cómo una restricción de integridad protege los datos.
--
-- La tabla cuentas_laboratorio contiene:
-- CHECK (saldo >= 0)
--
-- Por tanto, PostgreSQL no permite guardar un saldo negativo.
-- ============================================================================


-- --------------------------------------------------------------------------
-- PARTE 1: TRANSACCIÓN CORRECTA
-- --------------------------------------------------------------------------

BEGIN;

-- Ana entrega 20.
UPDATE cuentas_laboratorio
SET saldo = saldo - 20
WHERE titular = 'Ana';

-- Luis recibe 20.
UPDATE cuentas_laboratorio
SET saldo = saldo + 20
WHERE titular = 'Luis';

COMMIT;

SELECT *
FROM cuentas_laboratorio
ORDER BY id_cuenta;


-- --------------------------------------------------------------------------
-- PARTE 2: PRUEBA DE ERROR
-- --------------------------------------------------------------------------
--
-- INSTRUCCIONES:
-- 1. Ejecute primero 05_reiniciar_cuentas.sql.
-- 2. Seleccione únicamente el bloque siguiente.
-- 3. Quite los comentarios.
-- 4. Ejecútelo y observe el mensaje de error.
--
-- Ana tiene 500. Restar 1000 produciría un saldo de -500.
-- La restricción CHECK impedirá la operación.
--
-- Después del error, ejecute ROLLBACK; para cerrar la transacción fallida.
--
-- BEGIN;
--
-- UPDATE cuentas_laboratorio
-- SET saldo = saldo - 1000
-- WHERE titular = 'Ana';
--
-- UPDATE cuentas_laboratorio
-- SET saldo = saldo + 1000
-- WHERE titular = 'Luis';
--
-- COMMIT;
--
-- ROLLBACK;


-- PREGUNTA PARA EL INFORME:
-- ¿Por qué es importante que las dos partes de una transferencia se ejecuten
-- dentro de una sola transacción?
