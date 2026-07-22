-- Tabla sencilla para practicar transacciones.

DROP TABLE IF EXISTS cuentas_laboratorio;

CREATE TABLE cuentas_laboratorio (
    id_cuenta SERIAL PRIMARY KEY,
    titular VARCHAR(100) NOT NULL UNIQUE,
    saldo NUMERIC(10,2) NOT NULL CHECK (saldo >= 0)
);

INSERT INTO cuentas_laboratorio (titular, saldo) VALUES
('Ana', 500.00),
('Luis', 300.00);

SELECT * FROM cuentas_laboratorio ORDER BY id_cuenta;
