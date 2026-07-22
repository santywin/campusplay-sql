-- SAVEPOINT permite deshacer una parte de la transacción.

BEGIN;

INSERT INTO cuentas_laboratorio (titular, saldo)
VALUES ('María', 200.00);

SAVEPOINT despues_de_insertar;

UPDATE cuentas_laboratorio
SET saldo = 0
WHERE titular = 'María';

-- Deshace únicamente el UPDATE y conserva el INSERT.
ROLLBACK TO SAVEPOINT despues_de_insertar;

COMMIT;

SELECT * FROM cuentas_laboratorio ORDER BY id_cuenta;
