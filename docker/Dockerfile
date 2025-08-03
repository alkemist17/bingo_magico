# Etapa de construcción
FROM node:18-alpine as build-stage

# Establecer directorio de trabajo
WORKDIR /app

# Copiar archivos de dependencias
COPY package*.json ./

# Instalar dependencias
RUN npm ci --only=production

# Copiar código fuente
COPY . .

# Construir la aplicación
RUN npm run build

# Etapa de producción
FROM node:18-alpine as production-stage

# Instalar serve para servir archivos estáticos
RUN npm install -g serve

# Establecer directorio de trabajo
WORKDIR /app

# Copiar archivos construidos
COPY --from=build-stage /app/dist ./dist

# Exponer puerto
EXPOSE 8080

# Comando por defecto
CMD ["serve", "-s", "dist", "-l", "8080"] 