-- DDL: ALTER TABLE
ALTER TABLE clubes ADD COLUMN estado VARCHAR(20) DEFAULT 'Activo';
ALTER TABLE clubes ADD CONSTRAINT ck_clubes_estado CHECK (estado IN ('Activo','Inactivo'));
