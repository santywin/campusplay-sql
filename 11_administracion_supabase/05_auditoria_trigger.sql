-- ============================================================================
-- CAMPUSPLAY SQL - AUDITORÍA MEDIANTE TRIGGER
-- Archivo: 05_auditoria_trigger.sql
--
-- OBJETIVO:
-- Registrar automáticamente cuándo se inserta, actualiza o elimina un pago.
--
-- CONCEPTOS:
-- - Auditoría: registro de acciones realizadas sobre los datos.
-- - Trigger: mecanismo que se ejecuta automáticamente ante un evento.
-- - TG_OP: indica si la operación fue INSERT, UPDATE o DELETE.
-- - OLD: contiene los valores anteriores.
-- - NEW: contiene los valores nuevos.
-- - JSONB: permite guardar una fila completa en formato JSON.
-- ============================================================================


-- --------------------------------------------------------------------------
-- 1. LIMPIAR VERSIONES ANTERIORES DEL LABORATORIO
-- --------------------------------------------------------------------------

DROP TRIGGER IF EXISTS trg_auditoria_pagos ON pagos;
DROP FUNCTION IF EXISTS registrar_auditoria_pagos();
DROP TABLE IF EXISTS auditoria_pagos;


-- --------------------------------------------------------------------------
-- 2. CREAR LA TABLA DONDE SE GUARDARÁ LA AUDITORÍA
-- --------------------------------------------------------------------------

CREATE TABLE auditoria_pagos (

    -- Identificador de cada evento de auditoría.
    id_auditoria BIGSERIAL PRIMARY KEY,

    -- Momento exacto de la operación.
    fecha_hora TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    -- Usuario de PostgreSQL que ejecutó la operación.
    usuario_bd TEXT NOT NULL DEFAULT CURRENT_USER,

    -- Tipo de operación: INSERT, UPDATE o DELETE.
    operacion TEXT NOT NULL,

    -- Identificador del pago afectado.
    id_pago INT,

    -- Estado anterior de la fila, cuando corresponda.
    datos_anteriores JSONB,

    -- Estado nuevo de la fila, cuando corresponda.
    datos_nuevos JSONB
);


-- --------------------------------------------------------------------------
-- 3. CREAR LA FUNCIÓN QUE REGISTRA LAS OPERACIONES
-- --------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION registrar_auditoria_pagos()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN

    -- Si se insertó una fila, solamente existe NEW.
    IF TG_OP = 'INSERT' THEN

        INSERT INTO auditoria_pagos (
            operacion,
            id_pago,
            datos_nuevos
        )
        VALUES (
            'INSERT',
            NEW.id_pago,
            TO_JSONB(NEW)
        );

        RETURN NEW;


    -- Si se actualizó una fila, existen OLD y NEW.
    ELSIF TG_OP = 'UPDATE' THEN

        INSERT INTO auditoria_pagos (
            operacion,
            id_pago,
            datos_anteriores,
            datos_nuevos
        )
        VALUES (
            'UPDATE',
            NEW.id_pago,
            TO_JSONB(OLD),
            TO_JSONB(NEW)
        );

        RETURN NEW;


    -- Si se eliminó una fila, solamente existe OLD.
    ELSIF TG_OP = 'DELETE' THEN

        INSERT INTO auditoria_pagos (
            operacion,
            id_pago,
            datos_anteriores
        )
        VALUES (
            'DELETE',
            OLD.id_pago,
            TO_JSONB(OLD)
        );

        RETURN OLD;

    END IF;

    RETURN NULL;
END;
$$;


-- --------------------------------------------------------------------------
-- 4. CREAR EL TRIGGER
-- --------------------------------------------------------------------------

-- AFTER indica que la auditoría se ejecutará después de la operación.
-- FOR EACH ROW significa que se ejecutará una vez por cada fila afectada.
CREATE TRIGGER trg_auditoria_pagos
AFTER INSERT OR UPDATE OR DELETE
ON pagos
FOR EACH ROW
EXECUTE FUNCTION registrar_auditoria_pagos();


-- --------------------------------------------------------------------------
-- 5. PROBAR EL TRIGGER
-- --------------------------------------------------------------------------

-- INSERT: crear un pago temporal.
INSERT INTO pagos (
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
);


-- UPDATE: marcar el pago como pagado.
UPDATE pagos
SET
    estado = 'Pagado',
    fecha_pago = CURRENT_DATE
WHERE id_estudiante = 1
  AND concepto = 'Laboratorio de auditoría';


-- DELETE: eliminar el pago temporal.
DELETE FROM pagos
WHERE id_estudiante = 1
  AND concepto = 'Laboratorio de auditoría';


-- --------------------------------------------------------------------------
-- 6. REVISAR LA AUDITORÍA
-- --------------------------------------------------------------------------

-- Aunque el pago fue eliminado, la tabla de auditoría conserva la historia.
SELECT
    id_auditoria,
    fecha_hora,
    usuario_bd,
    operacion,
    id_pago,
    datos_anteriores,
    datos_nuevos
FROM auditoria_pagos
ORDER BY id_auditoria;


-- RESULTADO ESPERADO:
-- Deben aparecer tres registros: INSERT, UPDATE y DELETE.
