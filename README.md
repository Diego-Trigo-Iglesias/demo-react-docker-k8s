# Demo Kubernetes + React + Docker + Minikube

App React mínima (Vite) empaquetada con Docker, servida por nginx sin privilegios y desplegada en un
clúster local de Kubernetes con Minikube.

## Requisitos

- Docker, Minikube y `kubectl`
- Node 24 (`.nvmrc`), solo para desarrollar sin contenedores

## Desplegar en Minikube

1. Arrancar Minikube

   ```bash
   minikube start
   ```

2. Construir la imagen en el Docker de Minikube, desde la raíz del repositorio

   ```bash
   eval $(minikube docker-env)   # PowerShell: minikube docker-env | Invoke-Expression
   docker build -t demo-react-docker-k8s-frontend:local .
   ```

3. Aplicar los manifiestos y esperar a que el pod esté listo

   ```bash
   kubectl apply -f k8s/
   kubectl rollout status deployment/demo-react-docker-k8s-frontend
   ```

4. Abrir la app

   ```bash
   minikube service demo-react-docker-k8s-frontend-service
   ```

Si cambias el código, reconstruye la imagen y ejecuta
`kubectl rollout restart deployment/demo-react-docker-k8s-frontend`.

### Limpiar

```bash
kubectl delete -f k8s/
minikube stop
```

## Desarrollo local

```bash
npm ci
npm start        # http://localhost:3000
npm test
npm run build    # genera la carpeta build/, que es la que copia el Dockerfile
```

## Estructura

- `Dockerfile`: compila la app con Node y copia `build/` a `nginx-unprivileged` (puerto 8080).
- `k8s/deployment.yaml`: una réplica con sondas, límites de recursos y sistema de ficheros de solo lectura.
- `k8s/service.yaml`: `NodePort` que expone el puerto 80 y lo dirige al 8080 del contenedor.
