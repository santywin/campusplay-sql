-- ============================================================================
-- CAMPUSPLAY SQL - REINICIAR CUENTAS
-- Archivo: 05_reiniciar_cuentas.sql
--
-- OBJETIVO:
-- Restaurar los valores iniciales del laboratorio de transacciones.
--
-- ADVERTENCIA:
-- Se eliminarán todas las cuentas creadas durante las prácticas.
-- ============================================================================


-- Vaciar la tabla y reiniciar el contador.
TRUNCATE TABLE cuentas_laboratorio RESTART IDENTITY;


-- Restaurar los dos registros iniciales.
INSERT INTO cuentas_laboratorio (titular, saldo) VALUES
('Ana', 500.00),
('Luis', 300.00);


-- Comprobar el resultado.
SELECT *
FROM cuentas_laboratorio
ORDER BY id_cuenta;
