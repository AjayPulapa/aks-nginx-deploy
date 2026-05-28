#!/bin/bash

RESOURCE_GROUP="rg-nginx-dev"
LOCATION="centralindia"
AKS_CLUSTER="aks-nginx-dev"

echo "Creating Resource Group..."

az login

az group create   --name $RESOURCE_GROUP   --location $LOCATION

echo "Creating AKS Cluster..."

az aks create   --resource-group $RESOURCE_GROUP   --name $AKS_CLUSTER   --node-count 1   --enable-addons monitoring   --generate-ssh-keys

echo "Connecting kubectl to AKS..."

az aks get-credentials   --resource-group $RESOURCE_GROUP   --name $AKS_CLUSTER

kubectl get nodes
