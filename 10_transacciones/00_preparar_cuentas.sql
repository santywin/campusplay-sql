-- ============================================================================
-- CAMPUSPLAY SQL - PREPARACIÓN DEL LABORATORIO DE TRANSACCIONES
-- Archivo: 00_preparar_cuentas.sql
-- ============================================================================

DROP TABLE IF EXISTS public.cuentas_laboratorio CASCADE;

CREATE TABLE public.cuentas_laboratorio (
    id_cuenta SERIAL PRIMARY KEY,
    titular VARCHAR(100) NOT NULL UNIQUE,
    saldo NUMERIC(10,2) NOT NULL CHECK (saldo >= 0)
);

INSERT INTO public.cuentas_laboratorio (titular, saldo) VALUES
('Ana', 500.00),
('Luis', 300.00);

SELECT *
FROM public.cuentas_laboratorio
ORDER BY id_cuenta;
