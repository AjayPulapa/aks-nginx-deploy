```text
azure-aks-nginx/
│
├── scripts/
│   ├── 01-setup-aks.ps1
│   ├── 02-deploy-nginx.ps1
│   └── 03-cleanup.ps1
│
├── k8s/
│   ├── namespace.yaml
│   ├── nginx-deployment.yaml
│   └── nginx-service.yaml
│
└── README.md
```

---

# Step 1 — Open PowerShell

Run PowerShell as Administrator.

---

# Step 2 — Allow Script Execution

Run:

```powershell
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

Type:

```text
Y
```

---

# Step 3 — Navigate to Project

```powershell
cd C:\projects\azure-aks-nginx
```

---

# Step 4 — Run AKS Setup Script

```powershell
cd scripts

.\01-setup-aks.ps1
```

---

# Step 5 — Deploy NGINX

```powershell
.\02-deploy-nginx.ps1
```

---

# Step 6 — Verify Resources

```powershell
kubectl get all -n nginx-dev
```

---

# Step 7 — Get External IP

```powershell
kubectl get svc -n nginx-dev
```

---

# Step 8 — Open Application

```text
http://20.xx.xx.xx
```

---

# PowerShell Script — 01-setup-aks.ps1

```powershell
$RESOURCE_GROUP="rg-nginx-dev"
$LOCATION="centralindia"
$AKS_CLUSTER="aks-nginx-dev"

Write-Host "Azure Login"

az login

Write-Host "Creating Resource Group"

az group create `
  --name $RESOURCE_GROUP `
  --location $LOCATION

Write-Host "Creating AKS Cluster"

az aks create `
  --resource-group $RESOURCE_GROUP `
  --name $AKS_CLUSTER `
  --node-count 1 `
  --enable-addons monitoring `
  --generate-ssh-keys

Write-Host "Connecting to AKS"

az aks get-credentials `
  --resource-group $RESOURCE_GROUP `
  --name $AKS_CLUSTER

kubectl get nodes
```

---

# PowerShell Script — 02-deploy-nginx.ps1

```powershell
$NAMESPACE="nginx-dev"

Write-Host "Creating Namespace"

kubectl apply -f ../k8s/namespace.yaml

Write-Host "Deploying NGINX"

kubectl apply -f ../k8s/nginx-deployment.yaml

Write-Host "Creating Service"

kubectl apply -f ../k8s/nginx-service.yaml

Write-Host "Checking Resources"

kubectl get all -n $NAMESPACE

Start-Sleep -Seconds 30

kubectl get svc -n $NAMESPACE
```

---

# PowerShell Script — 03-cleanup.ps1

```powershell
$RESOURCE_GROUP="rg-nginx-dev"

Write-Host "Deleting Namespace"

kubectl delete namespace nginx-dev

Write-Host "Deleting AKS Cluster"

az aks delete `
  --resource-group $RESOURCE_GROUP `
  --name aks-nginx-dev `
  --yes `
  --no-wait

Write-Host "Deleting Resource Group"

az group delete `
  --name $RESOURCE_GROUP `
  --yes `
  --no-wait
```
