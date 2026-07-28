-- ============================================================================
-- CAMPUSPLAY SQL - AUDITORÍA MEDIANTE TRIGGER
-- Archivo: 05_auditoria_trigger.sql
-- ============================================================================

-- 1. Limpiar una versión anterior.
DROP TRIGGER IF EXISTS trg_auditoria_pagos ON public.pagos;
DROP FUNCTION IF EXISTS public.registrar_auditoria_pagos();
DROP TABLE IF EXISTS public.auditoria_pagos;

-- Si una ejecución anterior quedó interrumpida, eliminar el pago temporal antes
-- de volver a crear el trigger para que no genere registros adicionales.
DELETE FROM public.pagos
WHERE id_estudiante = 1
  AND concepto = 'Laboratorio de auditoría';

-- 2. Tabla de auditoría.
CREATE TABLE public.auditoria_pagos (
    id_auditoria BIGSERIAL PRIMARY KEY,
    fecha_hora TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    usuario_bd TEXT NOT NULL DEFAULT SESSION_USER,
    operacion TEXT NOT NULL CHECK (operacion IN ('INSERT', 'UPDATE', 'DELETE')),
    id_pago INT,
    datos_anteriores JSONB,
    datos_nuevos JSONB
);

-- 3. Función segura: todos los objetos usados están calificados con esquema.
CREATE OR REPLACE FUNCTION public.registrar_auditoria_pagos()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        INSERT INTO public.auditoria_pagos (
            operacion, id_pago, datos_nuevos
        ) VALUES (
            'INSERT', NEW.id_pago, TO_JSONB(NEW)
        );
        RETURN NEW;

    ELSIF TG_OP = 'UPDATE' THEN
        INSERT INTO public.auditoria_pagos (
            operacion, id_pago, datos_anteriores, datos_nuevos
        ) VALUES (
            'UPDATE', NEW.id_pago, TO_JSONB(OLD), TO_JSONB(NEW)
        );
        RETURN NEW;

    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO public.auditoria_pagos (
            operacion, id_pago, datos_anteriores
        ) VALUES (
            'DELETE', OLD.id_pago, TO_JSONB(OLD)
        );
        RETURN OLD;
    END IF;

    RETURN NULL;
END;
$$;

-- 4. Trigger.
CREATE TRIGGER trg_auditoria_pagos
AFTER INSERT OR UPDATE OR DELETE
ON public.pagos
FOR EACH ROW
EXECUTE FUNCTION public.registrar_auditoria_pagos();

-- 5. Prueba controlada usando exactamente el id_pago insertado.
BEGIN;

CREATE TEMP TABLE pago_auditoria_prueba (
    id_pago INT PRIMARY KEY
) ON COMMIT DROP;

WITH pago_creado AS (
    INSERT INTO public.pagos (
        id_estudiante,
        concepto,
        monto,
        estado
    )
    VALUES (
        1,
        'Laboratorio de auditoría',
        25.00,
        'Pendiente'
    )
    RETURNING id_pago
)
INSERT INTO pago_auditoria_prueba (id_pago)
SELECT id_pago
FROM pago_creado;

UPDATE public.pagos AS p
SET
    estado = 'Pagado',
    fecha_pago = CURRENT_DATE
FROM pago_auditoria_prueba AS t
WHERE p.id_pago = t.id_pago;

DELETE FROM public.pagos AS p
USING pago_auditoria_prueba AS t
WHERE p.id_pago = t.id_pago;

COMMIT;

-- Deben aparecer exactamente INSERT, UPDATE y DELETE.
SELECT
    id_auditoria,
    fecha_hora,
    usuario_bd,
    operacion,
    id_pago,
    datos_anteriores,
    datos_nuevos
FROM public.auditoria_pagos
ORDER BY id_auditoria;
