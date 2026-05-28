#!/bin/bash

NAMESPACE="nginx-dev"

echo "Creating Namespace..."

kubectl apply -f ../k8s/namespace.yaml

echo "Deploying NGINX..."

kubectl apply -f ../k8s/nginx-deployment.yaml

echo "Creating Service..."

kubectl apply -f ../k8s/nginx-service.yaml

echo "Resources in Namespace"

kubectl get all -n $NAMESPACE

echo "Waiting for External IP..."

sleep 30

kubectl get svc -n $NAMESPACE
