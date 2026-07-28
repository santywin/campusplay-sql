-- ============================================================================
-- CAMPUSPLAY SQL - REINICIAR CUENTAS
-- Archivo: 05_reiniciar_cuentas.sql
-- ============================================================================

TRUNCATE TABLE public.cuentas_laboratorio RESTART IDENTITY;

INSERT INTO public.cuentas_laboratorio (titular, saldo) VALUES
('Ana', 500.00),
('Luis', 300.00);

SELECT *
FROM public.cuentas_laboratorio
ORDER BY id_cuenta;
