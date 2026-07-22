-- Auditoría sencilla de INSERT, UPDATE y DELETE sobre la tabla pagos.

-- Eliminar versiones previas del laboratorio.
DROP TRIGGER IF EXISTS trg_auditoria_pagos ON pagos;
DROP FUNCTION IF EXISTS registrar_auditoria_pagos();
DROP TABLE IF EXISTS auditoria_pagos;

CREATE TABLE auditoria_pagos (
    id_auditoria BIGSERIAL PRIMARY KEY,
    fecha_hora TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    usuario_bd TEXT NOT NULL DEFAULT CURRENT_USER,
    operacion TEXT NOT NULL,
    id_pago INT,
    datos_anteriores JSONB,
    datos_nuevos JSONB
);

CREATE OR REPLACE FUNCTION registrar_auditoria_pagos()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        INSERT INTO auditoria_pagos (operacion, id_pago, datos_nuevos)
        VALUES ('INSERT', NEW.id_pago, TO_JSONB(NEW));
        RETURN NEW;
    ELSIF TG_OP = 'UPDATE' THEN
        INSERT INTO auditoria_pagos (operacion, id_pago, datos_anteriores, datos_nuevos)
        VALUES ('UPDATE', NEW.id_pago, TO_JSONB(OLD), TO_JSONB(NEW));
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        INSERT INTO auditoria_pagos (operacion, id_pago, datos_anteriores)
        VALUES ('DELETE', OLD.id_pago, TO_JSONB(OLD));
        RETURN OLD;
    END IF;

    RETURN NULL;
END;
$$;

CREATE TRIGGER trg_auditoria_pagos
AFTER INSERT OR UPDATE OR DELETE ON pagos
FOR EACH ROW
EXECUTE FUNCTION registrar_auditoria_pagos();

-- Crear un pago de laboratorio, actualizarlo y eliminarlo.
INSERT INTO pagos (id_estudiante, concepto, monto, estado)
VALUES (1, 'Laboratorio de auditoría', 25.00, 'Pendiente');

UPDATE pagos
SET estado = 'Pagado', fecha_pago = CURRENT_DATE
WHERE id_estudiante = 1
  AND concepto = 'Laboratorio de auditoría';

DELETE FROM pagos
WHERE id_estudiante = 1
  AND concepto = 'Laboratorio de auditoría';

-- Revisar las tres operaciones registradas.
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
