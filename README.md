# CampusPlay SQL - Laboratorio para Supabase / PostgreSQL

Proyecto docente para estudiantes de primer ciclo. La base simula un pequeño campus universitario con carreras, estudiantes, docentes, materias, matrículas, calificaciones, pagos, eventos y biblioteca.

## Objetivo
Aprender SQL desde cero usando Supabase: `SELECT`, `WHERE`, operadores, `ORDER BY`, `LIKE`, `IN`, `BETWEEN`, `IS NULL`, DDL, DML, constraints, agregaciones, `GROUP BY`, `HAVING`, `JOIN`, subconsultas y consultas avanzadas.

## Cómo usar en Supabase

1. Crear una cuenta en Supabase.
2. Crear un proyecto nuevo.
3. Entrar a **SQL Editor**.
4. Ejecutar en este orden:
   - `00_setup/01_crear_tablas.sql`
   - `00_setup/02_insertar_datos.sql`
   - `00_setup/03_verificar_instalacion.sql`
5. Resolver los ejercicios por carpetas.

## Recomendación para el docente

Para primer ciclo, no empiece con todas las tablas. Use esta secuencia:

1. `estudiantes`
2. `carreras + estudiantes`
3. `materias + matriculas + calificaciones`
4. `pagos`, `eventos`, `prestamos`
5. Retos integradores

## Tablas principales

- `carreras`
- `estudiantes`
- `docentes`
- `materias`
- `matriculas`
- `calificaciones`
- `pagos`
- `eventos`
- `participaciones_eventos`
- `libros`
- `prestamos_libros`

## Nota

Todos los datos son ficticios y sirven únicamente para fines académicos.
