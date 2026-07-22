TRUNCATE TABLE cuentas_laboratorio RESTART IDENTITY;

INSERT INTO cuentas_laboratorio (titular, saldo) VALUES
('Ana', 500.00),
('Luis', 300.00);

SELECT * FROM cuentas_laboratorio ORDER BY id_cuenta;
