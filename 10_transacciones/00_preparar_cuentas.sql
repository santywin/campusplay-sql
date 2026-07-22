-- ============================================================================
-- CAMPUSPLAY SQL - PREPARACIÓN DEL LABORATORIO DE TRANSACCIONES
-- Archivo: 00_preparar_cuentas.sql
--
-- OBJETIVO:
-- Crear un ejemplo sencillo de dos cuentas para practicar:
-- - BEGIN
-- - COMMIT
-- - ROLLBACK
-- - SAVEPOINT
-- - Restricciones CHECK
--
-- Este laboratorio es independiente de las tablas principales de CampusPlay.
-- ============================================================================


-- DROP TABLE elimina la tabla anterior para comenzar desde cero.
-- IF EXISTS evita un error si todavía no existe.
DROP TABLE IF EXISTS cuentas_laboratorio;


-- Crear la tabla de cuentas.
CREATE TABLE cuentas_laboratorio (

    -- Identificador autoincremental.
    id_cuenta SERIAL PRIMARY KEY,

    -- Cada titular debe tener un nombre y no puede repetirse.
    titular VARCHAR(100) NOT NULL UNIQUE,

    -- NUMERIC(10,2) guarda valores con dos decimales.
    -- CHECK (saldo >= 0) impide saldos negativos.
    saldo NUMERIC(10,2) NOT NULL CHECK (saldo >= 0)
);


-- Insertar los valores iniciales.
INSERT INTO cuentas_laboratorio (titular, saldo) VALUES
('Ana', 500.00),
('Luis', 300.00);


-- Comprobar que las cuentas se crearon correctamente.
SELECT *
FROM cuentas_laboratorio
ORDER BY id_cuenta;


-- RESULTADO ESPERADO:
-- Ana: 500.00
-- Luis: 300.00
