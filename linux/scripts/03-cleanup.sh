#!/bin/bash

RESOURCE_GROUP="rg-nginx-dev"

echo "Deleting Namespace..."

kubectl delete namespace nginx-dev

echo "Deleting AKS Cluster..."

az aks delete   --resource-group $RESOURCE_GROUP   --name aks-nginx-dev   --yes   --no-wait

echo "Deleting Resource Group..."

az group delete   --name $RESOURCE_GROUP   --yes   --no-wait
