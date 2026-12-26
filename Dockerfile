# Etapa build
FROM node:26.15.1-alpine3.25 AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

# Etapa producción: nginx sin privilegios (usuario 101, puerto 8080)
FROM nginxinc/nginx-unprivileged:1.30.6-alpine3.24
COPY --from=build /app/build /usr/share/nginx/html
EXPOSE 8080
CMD ["nginx", "-g", "daemon off;"]
