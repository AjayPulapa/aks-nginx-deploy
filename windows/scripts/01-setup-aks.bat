@echo off

set RESOURCE_GROUP=rg-nginx-dev
set LOCATION=centralindia
set AKS_CLUSTER=aks-nginx-dev

echo =======================================
echo Creating Resource Group
echo =======================================

az group create ^
  --name %RESOURCE_GROUP% ^
  --location %LOCATION%

echo.
echo =======================================
echo Creating AKS Cluster
echo Please wait...
echo This can take 10-20 minutes
echo =======================================

az aks create ^
  --resource-group %RESOURCE_GROUP% ^
  --name %AKS_CLUSTER% ^
  --node-count 1 ^
  --enable-addons monitoring ^
  --generate-ssh-keys ^
  --verbose

echo.
echo =======================================
echo Connecting kubectl to AKS
echo =======================================

az aks get-credentials ^
  --resource-group %RESOURCE_GROUP% ^
  --name %AKS_CLUSTER%

echo.
echo =======================================
echo Kubernetes Nodes
echo =======================================

kubectl get nodes

pause