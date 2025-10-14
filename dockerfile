# Usa la imagen original como base
FROM docker.io/evoapicloud/evolution-api:latest

# Asegura que PORT esté disponible en runtime (Render inyecta PORT)
ENV PORT=${PORT:-8080}

# Ejecuta migraciones y luego arranca la app.
# Ajusta `npm start` si tu app usa otro comando para arrancar.
CMD sh -lc "echo 'Running migrations...'; npm run db:deploy || true; echo 'Starting server...'; npm start"
