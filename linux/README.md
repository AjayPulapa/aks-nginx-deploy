# Azure AKS NGINX Deployment

This project deploys an NGINX application into Azure Kubernetes Service (AKS) using Kubernetes manifests and shell scripts.

---

# Project Structure

```text
azure-aks-nginx/
│
├── scripts/
│   ├── 01-setup-aks.sh
│   ├── 02-deploy-nginx.sh
│   └── 03-cleanup.sh
│
├── k8s/
│   ├── namespace.yaml
│   ├── nginx-deployment.yaml
│   └── nginx-service.yaml
│
└── README.md
```

---

# Prerequisites

Install the following tools before running the project:

* Azure CLI
* kubectl
* Docker (Optional)

---

# Install Azure CLI

Documentation:

https://learn.microsoft.com/en-us/cli/azure/install-azure-cli

Verify installation:

```bash
az version
```

---

# Install kubectl

Documentation:

https://kubernetes.io/docs/tasks/tools/

Verify installation:

```bash
kubectl version --client
```

---

# Step 1 — Clone Project

```bash
git clone <repository-url>

cd azure-aks-nginx
```

---

# Step 2 — Login to Azure

Run:

```bash
az login
```

This opens the browser and authenticates your Azure account.

---

# Step 3 — Give Execute Permissions

Run from project root:

```bash
chmod +x scripts/01-setup-aks.sh
chmod +x scripts/02-deploy-nginx.sh
chmod +x scripts/03-cleanup.sh
```

---

# Step 4 — Setup AKS Cluster

Move into scripts folder:

```bash
cd scripts
```

Run setup script:

```bash
./01-setup-aks.sh
```

This script performs:

* Azure login validation
* Resource Group creation
* AKS cluster creation
* kubectl configuration
* Kubernetes node verification

---

# Step 5 — Verify AKS Nodes

Run:

```bash
kubectl get nodes
```

Expected output:

```text
NAME                                STATUS   ROLES   AGE   VERSION
aks-nodepool1-xxxxxxxx-vmss000000  Ready    agent   5m    v1.xx.x
```

---

# Step 6 — Deploy NGINX Application

Run:

```bash
./02-deploy-nginx.sh
```

This script performs:

* Namespace creation
* Deployment creation
* Service creation
* LoadBalancer exposure
* Kubernetes resource verification

---

# Step 7 — Verify Namespace

Run:

```bash
kubectl get namespaces
```

Expected output:

```text
NAME          STATUS   AGE
nginx-dev     Active   1m
```

---

# Step 8 — Verify Kubernetes Resources

Run:

```bash
kubectl get all -n nginx-dev
```

Expected resources:

* Pods
* Deployment
* ReplicaSet
* Service

Example:

```text
NAME                                           READY   STATUS    RESTARTS   AGE
pod/nginx-web-deployment-xxxxx-yyyyy           1/1     Running   0          2m

NAME                         TYPE           CLUSTER-IP      EXTERNAL-IP
service/nginx-web-service    LoadBalancer   10.x.x.x        20.x.x.x

NAME                                      READY   UP-TO-DATE   AVAILABLE
deployment.apps/nginx-web-deployment      2/2     2            2
```

---

# Step 9 — Get External IP

Run:

```bash
kubectl get svc -n nginx-dev
```

Expected output:

```text
NAME                 TYPE           CLUSTER-IP      EXTERNAL-IP
nginx-web-service    LoadBalancer   10.0.120.201   20.xx.xx.xx
```

---

# Step 10 — Access Application

Open in browser:

```text
http://20.xx.xx.xx
```

You should see:

```text
Welcome to nginx!
```

---

# Useful Kubernetes Commands

## Get Pods

```bash
kubectl get pods -n nginx-dev
```

---

## Get Services

```bash
kubectl get svc -n nginx-dev
```

---

## Get Deployments

```bash
kubectl get deployments -n nginx-dev
```

---

## Describe Pod

```bash
kubectl describe pod <pod-name> -n nginx-dev
```

---

## View Logs

```bash
kubectl logs <pod-name> -n nginx-dev
```

---

# Cleanup Resources

To remove all resources:

```bash
./03-cleanup.sh
```

This deletes:

* Kubernetes Namespace
* AKS Cluster
* Resource Group

---

# Kubernetes Files

## Namespace

File:

```text
k8s/namespace.yaml
```

Purpose:

* Creates isolated Kubernetes namespace
* Separates resources by environment

---

## Deployment

File:

```text
k8s/nginx-deployment.yaml
```

Purpose:

* Deploys NGINX containers
* Maintains replicas
* Handles pod lifecycle

---

## Service

File:

```text
k8s/nginx-service.yaml
```

Purpose:

* Exposes application externally
* Creates Azure LoadBalancer
* Provides public IP

---

# Enterprise Naming Standards

| Resource Type  | Name                 |
| -------------- | -------------------- |
| Resource Group | rg-nginx-dev         |
| AKS Cluster    | aks-nginx-dev        |
| Namespace      | nginx-dev            |
| Deployment     | nginx-web-deployment |
| Service        | nginx-web-service    |
| Container      | nginx-container      |

---

# Architecture Flow

```text
Developer Machine
       ↓
Azure CLI
       ↓
Azure AKS Cluster
       ↓
Kubernetes Namespace
       ↓
NGINX Deployment
       ↓
LoadBalancer Service
       ↓
Public External IP
       ↓
Browser Access
```

---

# Important Notes

* AKS automatically creates worker node VMs
* No manual VM creation required
* Namespace isolation is implemented
* Azure LoadBalancer exposes the application
* kubectl manages Kubernetes resources
* Scripts automate deployment process

---

# Troubleshooting

## Pods Not Running

Check pod details:

```bash
kubectl describe pod <pod-name> -n nginx-dev
```

---

## Service External IP Pending

Sometimes Azure takes a few minutes to provision the LoadBalancer.

Recheck:

```bash
kubectl get svc -n nginx-dev
```

---

## Verify AKS Connection

Run:

```bash
kubectl cluster-info
```

---

# Future Enhancements

You can extend this project with:

* Helm Charts
* Ingress Controller
* HTTPS TLS
* Horizontal Pod Autoscaler
* Azure Container Registry
* GitHub Actions CI/CD
* Monitoring using Prometheus & Grafana
* ArgoCD GitOps

---

# Official Documentation

## Azure AKS

https://learn.microsoft.com/en-us/azure/aks/

---

## Kubernetes

https://kubernetes.io/docs/home/

---

## NGINX Docker Image

https://hub.docker.com/_/nginx

---

# Author

Azure AKS Kubernetes Deployment Demo
