# Cómo subir la ampliación a GitHub

## Desde la página de GitHub

1. Abra el repositorio `campusplay-sql`.
2. Seleccione **Add file > Upload files**.
3. Arrastre las nuevas carpetas conservando su estructura.
4. Escriba un mensaje como: `Agregar prácticas DML y administración Supabase`.
5. Confirme con **Commit changes**.

## Desde Git en Windows

Copie las carpetas dentro de su repositorio local y ejecute:

```bash
git add .
git commit -m "Agregar prácticas DML y administración Supabase"
git push origin main
```

No suba archivos que contengan claves API, contraseñas o cadenas de conexión de Supabase.
