# --- ETAPA 1: Compilación (Build) ---
# Usamos una versión ligera y estable de Node con Alpine Linux
FROM node:20-alpine AS builder

WORKDIR /app

# Copiar definiciones de paquetes primero para aprovechar la caché de capas de Docker
COPY package*.json ./

# Instalación limpia y estricta de dependencias de desarrollo y producción
RUN npm ci

# Copiar el resto del código del frontend al contenedor
COPY . .

# Compilar la aplicación. Esto generará la carpeta estática "dist" o "build"
RUN npm run build

# --- ETAPA 2: Servidor de Producción Seguro (Run) ---
# Usamos Nginx Unprivileged: Corre bajo el usuario 'nginx' (UID 101) en lugar de 'root'
FROM nginxinc/nginx-unprivileged:1.25-alpine

# Copiar los archivos compilados estáticos de la etapa anterior al directorio web de Nginx
# NOTA: Si tu framework compila en la carpeta 'build', cambia '/app/dist' por '/app/build'
COPY --from=builder /app/dist /usr/share/nginx/html

# Exponer el puerto por defecto de Nginx sin privilegios
EXPOSE 8080

# Iniciar Nginx en primer plano para que el contenedor permanezca activo
CMD ["nginx", "-g", "daemon off;"]
