-- La tabla no permite saldos negativos por la restricción CHECK.
-- Ejecute primero el bloque correcto.

BEGIN;

UPDATE cuentas_laboratorio
SET saldo = saldo - 20
WHERE titular = 'Ana';

UPDATE cuentas_laboratorio
SET saldo = saldo + 20
WHERE titular = 'Luis';

COMMIT;

SELECT * FROM cuentas_laboratorio ORDER BY id_cuenta;

-- ACTIVIDAD:
-- 1. Ejecute 05_reiniciar_cuentas.sql.
-- 2. Quite los comentarios de las líneas siguientes.
-- 3. Observe el error y explique por qué la transacción debe deshacerse.

-- BEGIN;
-- UPDATE cuentas_laboratorio SET saldo = saldo - 1000 WHERE titular = 'Ana';
-- UPDATE cuentas_laboratorio SET saldo = saldo + 1000 WHERE titular = 'Luis';
-- COMMIT;
