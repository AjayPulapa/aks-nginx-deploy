@echo off

set RESOURCE_GROUP=rg-nginx-dev

echo =======================================
echo Deleting Namespace
echo =======================================

kubectl delete namespace nginx-dev

echo =======================================
echo Deleting AKS Cluster
echo =======================================

az aks delete ^
  --resource-group %RESOURCE_GROUP% ^
  --name aks-nginx-dev ^
  --yes ^
  --no-wait

echo =======================================
echo Deleting Resource Group
echo =======================================

az group delete ^
  --name %RESOURCE_GROUP% ^
  --yes ^
  --no-wait

pause
