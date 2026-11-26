# dms-chart

Self-contained Helm chart for **DMS (Alfresco Content Services Community 25.3.0)** with custom-branded **Alfresco Repository** and **Alfresco Share** images.

This chart mirrors [acs-deployment/docker-compose/community-compose.yaml](../docker-compose/community-compose.yaml) with zero external Helm subchart dependencies.

## Included Components

- `alfresco` (custom image from `acs-deployment/docker-alfresco`)
- `share` (custom image from `acs-deployment/docker-share`, including `PUBLIC_HOST` / `PUBLIC_PORT` for `entrypoint.sh`)
- `postgres` (`postgres:16.5` with persistent storage)
- `solr6` (`alfresco/alfresco-search-services:2.0.17` with persistent storage)
- `activemq` (`alfresco/alfresco-activemq:5.18-jre17-rockylinux8`)
- `transform-core-aio` (`alfresco/alfresco-transform-core-aio:5.2.4`)
- `content-app` (`alfresco/alfresco-content-app:7.2.0`)
- `control-center` (`quay.io/alfresco/alfresco-control-center:10.2.0`)
- Optional `ingress` (for `ingress-nginx`) or `proxy` (`NodePort` single entrypoint when no Ingress controller is available)

---

## 1. Build & Push Custom Docker Images

Kubernetes nodes pull images from a container registry. Build and push both custom images first:

```bash
cd acs-deployment

docker build --no-cache -t ndg12/dms-alfresco:25.3.0 ./docker-alfresco
docker build --no-cache -t ndg12/dms-share:25.3.0 ./docker-share

docker push ndg12/dms-alfresco:25.3.0
docker push ndg12/dms-share:25.3.0
```

> If your registry is private, create a Docker registry secret in your namespace and set `imagePullSecrets` in `values.yaml`.

---

## 2. Deploy on Kubernetes

### Option A: With Ingress (`ingress-nginx` + domain name)

Edit `values.yaml` (or pass `--set`):
- Set `public.protocol`, `public.host`, `public.port` (for example `http`, `dms.example.com`, `"80"` — or `https` and `"443"` if TLS is enabled; note that `docker-share/branding/share-config-custom.xml.template` currently uses `http://${PUBLIC_HOST}:${PUBLIC_PORT}`, so update the scheme in that template if you use HTTPS).
- Set `ingress.hosts[0].host` to match `public.host`.

```bash
helm upgrade --install dms ./dms-chart \
  --namespace dms --create-namespace \
  --set public.host=dms.example.com \
  --set public.port="80" \
  --set ingress.hosts[0].host=dms.example.com
```

### Option B: Without Ingress (using NodePort IP + port, like Docker Compose)

Enable the built-in `proxy` service and disable `ingress`:

```bash
helm upgrade --install dms ./dms-chart \
  --namespace dms --create-namespace \
  --set ingress.enabled=false \
  --set proxy.enabled=true \
  --set proxy.service.type=NodePort \
  --set proxy.service.nodePort=30080 \
  --set public.host=<SERVER_IP> \
  --set public.port="30080"
```

Then access Share at `http://<SERVER_IP>:30080/share` and Repository at `http://<SERVER_IP>:30080/alfresco`.

---

## 3. Useful Commands

```bash
# Validate / render templates before installing
helm lint ./dms-chart
helm template dms ./dms-chart

# Package into a .tgz archive if needed
helm package ./dms-chart

# Watch startup (first boot takes ~1-2 minutes)
kubectl get pods -n dms -w
```
