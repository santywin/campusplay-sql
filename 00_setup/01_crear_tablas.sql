-- CampusPlay SQL
-- Compatible con Supabase / PostgreSQL
-- Ejecutar primero este archivo.

DROP TABLE IF EXISTS prestamos_libros CASCADE;
DROP TABLE IF EXISTS libros CASCADE;
DROP TABLE IF EXISTS participaciones_eventos CASCADE;
DROP TABLE IF EXISTS eventos CASCADE;
DROP TABLE IF EXISTS pagos CASCADE;
DROP TABLE IF EXISTS calificaciones CASCADE;
DROP TABLE IF EXISTS matriculas CASCADE;
DROP TABLE IF EXISTS materias CASCADE;
DROP TABLE IF EXISTS docentes CASCADE;
DROP TABLE IF EXISTS estudiantes CASCADE;
DROP TABLE IF EXISTS carreras CASCADE;

CREATE TABLE carreras (
    id_carrera SERIAL PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL UNIQUE,
    modalidad VARCHAR(30) NOT NULL CHECK (modalidad IN ('Presencial','En línea','Híbrida')),
    sede VARCHAR(40) NOT NULL CHECK (sede IN ('Cuenca','Quito','Guayaquil')),
    duracion_semestres INT NOT NULL CHECK (duracion_semestres BETWEEN 8 AND 10)
);

CREATE TABLE estudiantes (
    id_estudiante SERIAL PRIMARY KEY,
    cedula VARCHAR(10) UNIQUE,
    nombre VARCHAR(80) NOT NULL,
    apellido VARCHAR(80) NOT NULL,
    genero VARCHAR(20) CHECK (genero IN ('Femenino','Masculino','Otro')),
    fecha_nacimiento DATE NOT NULL,
    ciudad VARCHAR(60) NOT NULL,
    correo VARCHAR(120) UNIQUE,
    telefono VARCHAR(20),
    promedio NUMERIC(4,2) CHECK (promedio BETWEEN 0 AND 10),
    beca BOOLEAN DEFAULT FALSE,
    estado VARCHAR(20) DEFAULT 'Activo' CHECK (estado IN ('Activo','Inactivo','Graduado','Retirado')),
    fecha_ingreso DATE NOT NULL,
    id_carrera INT REFERENCES carreras(id_carrera)
);

CREATE TABLE docentes (
    id_docente SERIAL PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL,
    apellido VARCHAR(80) NOT NULL,
    correo VARCHAR(120) UNIQUE NOT NULL,
    especialidad VARCHAR(100) NOT NULL,
    sede VARCHAR(40) NOT NULL CHECK (sede IN ('Cuenca','Quito','Guayaquil'))
);

CREATE TABLE materias (
    id_materia SERIAL PRIMARY KEY,
    codigo VARCHAR(15) UNIQUE NOT NULL,
    nombre VARCHAR(120) NOT NULL,
    creditos INT NOT NULL CHECK (creditos BETWEEN 1 AND 6),
    nivel INT NOT NULL CHECK (nivel BETWEEN 1 AND 10),
    id_carrera INT REFERENCES carreras(id_carrera)
);

CREATE TABLE matriculas (
    id_matricula SERIAL PRIMARY KEY,
    id_estudiante INT NOT NULL REFERENCES estudiantes(id_estudiante),
    id_materia INT NOT NULL REFERENCES materias(id_materia),
    id_docente INT REFERENCES docentes(id_docente),
    periodo VARCHAR(20) NOT NULL,
    estado VARCHAR(20) DEFAULT 'Cursando' CHECK (estado IN ('Cursando','Aprobada','Reprobada','Retirada')),
    fecha_matricula DATE NOT NULL,
    UNIQUE (id_estudiante, id_materia, periodo)
);

CREATE TABLE calificaciones (
    id_calificacion SERIAL PRIMARY KEY,
    id_matricula INT NOT NULL UNIQUE REFERENCES matriculas(id_matricula) ON DELETE CASCADE,
    nota_1 NUMERIC(4,2) CHECK (nota_1 BETWEEN 0 AND 10),
    nota_2 NUMERIC(4,2) CHECK (nota_2 BETWEEN 0 AND 10),
    examen NUMERIC(4,2) CHECK (examen BETWEEN 0 AND 10),
    nota_final NUMERIC(4,2) GENERATED ALWAYS AS (ROUND((nota_1 * 0.30 + nota_2 * 0.30 + examen * 0.40), 2)) STORED
);

CREATE TABLE pagos (
    id_pago SERIAL PRIMARY KEY,
    id_estudiante INT NOT NULL REFERENCES estudiantes(id_estudiante),
    concepto VARCHAR(80) NOT NULL,
    monto NUMERIC(8,2) NOT NULL CHECK (monto >= 0),
    fecha_pago DATE,
    estado VARCHAR(20) DEFAULT 'Pendiente' CHECK (estado IN ('Pagado','Pendiente','Anulado'))
);

CREATE TABLE eventos (
    id_evento SERIAL PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    tipo VARCHAR(40) NOT NULL CHECK (tipo IN ('Académico','Cultural','Deportivo','Tecnológico','Bienestar')),
    sede VARCHAR(40) NOT NULL CHECK (sede IN ('Cuenca','Quito','Guayaquil','Virtual')),
    fecha_evento DATE NOT NULL,
    cupos INT CHECK (cupos > 0)
);

CREATE TABLE participaciones_eventos (
    id_participacion SERIAL PRIMARY KEY,
    id_estudiante INT NOT NULL REFERENCES estudiantes(id_estudiante),
    id_evento INT NOT NULL REFERENCES eventos(id_evento),
    asistencia BOOLEAN DEFAULT FALSE,
    certificado BOOLEAN DEFAULT FALSE,
    UNIQUE(id_estudiante, id_evento)
);

CREATE TABLE libros (
    id_libro SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    autor VARCHAR(120) NOT NULL,
    categoria VARCHAR(60) NOT NULL,
    anio INT CHECK (anio BETWEEN 1990 AND 2030),
    disponible BOOLEAN DEFAULT TRUE
);

CREATE TABLE prestamos_libros (
    id_prestamo SERIAL PRIMARY KEY,
    id_estudiante INT NOT NULL REFERENCES estudiantes(id_estudiante),
    id_libro INT NOT NULL REFERENCES libros(id_libro),
    fecha_prestamo DATE NOT NULL,
    fecha_devolucion DATE,
    estado VARCHAR(20) DEFAULT 'Prestado' CHECK (estado IN ('Prestado','Devuelto','Atrasado'))
);
