-- ============================================================================
-- SOLUCIONES SUGERIDAS - TRANSACCIONES
-- ============================================================================

-- Reinicie antes de ejecutar todas las soluciones.
TRUNCATE TABLE public.cuentas_laboratorio RESTART IDENTITY;
INSERT INTO public.cuentas_laboratorio (titular, saldo) VALUES
('Ana', 500.00), ('Luis', 300.00);

-- 1. Transferencia confirmada.
BEGIN;
UPDATE public.cuentas_laboratorio
SET saldo = saldo - 75
WHERE titular = 'Ana';
UPDATE public.cuentas_laboratorio
SET saldo = saldo + 75
WHERE titular = 'Luis';
COMMIT;

-- 2. Transferencia deshecha.
BEGIN;
UPDATE public.cuentas_laboratorio
SET saldo = saldo - 40
WHERE titular = 'Luis';
UPDATE public.cuentas_laboratorio
SET saldo = saldo + 40
WHERE titular = 'Ana';
SELECT * FROM public.cuentas_laboratorio ORDER BY id_cuenta;
ROLLBACK;

-- 3. SAVEPOINT.
BEGIN;
INSERT INTO public.cuentas_laboratorio (titular, saldo)
VALUES ('Pedro', 150.00);
SAVEPOINT cuenta_creada;
UPDATE public.cuentas_laboratorio
SET saldo = 10
WHERE titular = 'Pedro';
ROLLBACK TO SAVEPOINT cuenta_creada;
COMMIT;

SELECT *
FROM public.cuentas_laboratorio
ORDER BY id_cuenta;
