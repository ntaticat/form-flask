# Usa una imagen oficial de Python
FROM python:3.12-slim

# Evita que Python genere archivos de caché y permite logs en tiempo real
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Directorio de trabajo dentro del contenedor
WORKDIR /app

# Instala las dependencias
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copia el resto del código
COPY . .

# Exponemos el puerto que usa tu app
EXPOSE 8000

# Comando para ejecutar la app con Gunicorn en producción
# -w 4: Cuatro procesos trabajando en paralelo
# -b 0.0.0.0:8000: Escuchar en todas las interfaces en el puerto 8000
CMD ["gunicorn", "-w", "4", "-b", "0.0.0.0:8000", "app:app"]
