# Azure AKS NGINX Deployment — Windows CMD Version

This project deploys an NGINX application into Azure Kubernetes Service (AKS) using Kubernetes manifests and Windows CMD batch scripts.

---

# Project Structure

```text
azure-aks-nginx-cmd/
│
├── scripts/
│   ├── 01-setup-aks.bat
│   ├── 02-deploy-nginx.bat
│   └── 03-cleanup.bat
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

Install the following tools before running the project.

---

# 1. Install Azure CLI

Download:

https://learn.microsoft.com/en-us/cli/azure/install-azure-cli

Verify installation:

```cmd
az version
```

---

# 2. Install kubectl

Download:

https://kubernetes.io/docs/tasks/tools/

Verify installation:

```cmd
kubectl version --client
```

---

# 3. Verify Azure Login

Run:

```cmd
az login
```

This opens the browser and authenticates your Azure account.

---

# Run Complete Flow

---

# Step 1 — Open Windows CMD

Open:

```text
Command Prompt (CMD)
```

---

# Step 2 — Navigate to Project

```cmd
cd C:\projects\azure-aks-nginx-cmd
```

---

# Step 3 — Navigate to Scripts Folder

```cmd
cd scripts
```

---

# Step 4 — Create AKS Cluster

Run:

```cmd
01-setup-aks.bat
```

This script performs:

* Azure Login
* Resource Group Creation
* AKS Cluster Creation
* kubectl Configuration
* Kubernetes Node Verification

---

# Step 5 — Verify AKS Nodes

Run:

```cmd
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

```cmd
02-deploy-nginx.bat
```

This script performs:

* Namespace Creation
* NGINX Deployment
* Service Creation
* Azure LoadBalancer Creation

---

# Step 7 — Verify Namespace

Run:

```cmd
kubectl get namespaces
```

Expected:

```text
NAME          STATUS   AGE
nginx-dev     Active   1m
```

---

# Step 8 — Verify Kubernetes Resources

Run:

```cmd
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

```cmd
kubectl get svc -n nginx-dev
```

Expected output:

```text
NAME                 TYPE           CLUSTER-IP      EXTERNAL-IP
nginx-web-service    LoadBalancer   10.0.120.201   20.xx.xx.xx
```

---

# Step 10 — Access Application

Open browser:

```text
http://20.xx.xx.xx
```

You should see:

```text
Welcome to nginx!
```

---

# Cleanup Resources

To remove all Azure and Kubernetes resources:

```cmd
03-cleanup.bat
```

This deletes:

* Kubernetes Namespace
* AKS Cluster
* Azure Resource Group

---

# Kubernetes Files

---

# Namespace File

Location:

```text
k8s\namespace.yaml
```

Purpose:

* Creates isolated namespace
* Separates environment resources

---

# Deployment File

Location:

```text
k8s\nginx-deployment.yaml
```

Purpose:

* Deploys NGINX containers
* Maintains pod replicas

---

# Service File

Location:

```text
k8s\nginx-service.yaml
```

Purpose:

* Exposes application externally
* Creates Azure LoadBalancer
* Generates Public IP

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

# Useful Kubernetes Commands

---

# Get Pods

```cmd
kubectl get pods -n nginx-dev
```

---

# Get Services

```cmd
kubectl get svc -n nginx-dev
```

---

# Get Deployments

```cmd
kubectl get deployments -n nginx-dev
```

---

# Describe Pod

```cmd
kubectl describe pod <pod-name> -n nginx-dev
```

---

# View Logs

```cmd
kubectl logs <pod-name> -n nginx-dev
```

---

# AKS Architecture Flow

```text
Windows CMD
      ↓
Azure CLI
      ↓
AKS Cluster
      ↓
Namespace
      ↓
NGINX Deployment
      ↓
Azure LoadBalancer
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
* Azure LoadBalancer exposes the application publicly
* kubectl manages Kubernetes resources

---

# Troubleshooting

---

# kubectl Not Found

Verify installation:

```cmd
kubectl version --client
```

If not installed:

https://kubernetes.io/docs/tasks/tools/

---

# Azure CLI Not Found

Verify installation:

```cmd
az version
```

If not installed:

https://learn.microsoft.com/en-us/cli/azure/install-azure-cli

---

# External IP Pending

Azure LoadBalancer provisioning may take 2–5 minutes.

Recheck:

```cmd
kubectl get svc -n nginx-dev
```

---

# Verify AKS Connection

Run:

```cmd
kubectl cluster-info
```

---

# Future Enhancements

You can extend this project with:

* Helm Charts
* Ingress Controller
* HTTPS TLS
* GitHub Actions CI/CD
* Azure Container Registry
* Monitoring using Prometheus & Grafana
* ArgoCD GitOps

---

# Official Documentation

Azure AKS:

https://learn.microsoft.com/en-us/azure/aks/

Kubernetes:

https://kubernetes.io/docs/home/

NGINX Docker Image:

https://hub.docker.com/_/nginx

---

# Author

Azure AKS Kubernetes Deployment Demo
