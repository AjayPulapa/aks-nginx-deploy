@echo off

set NAMESPACE=nginx-dev

echo =======================================
echo Creating Namespace
echo =======================================

kubectl apply -f ..\k8s\namespace.yaml

echo =======================================
echo Deploying NGINX
echo =======================================

kubectl apply -f ..\k8s\nginx-deployment.yaml

echo =======================================
echo Creating Service
echo =======================================

kubectl apply -f ..\k8s\nginx-service.yaml

echo =======================================
echo Kubernetes Resources
echo =======================================

kubectl get all -n %NAMESPACE%

echo =======================================
echo Waiting for External IP
echo =======================================

timeout /t 30

kubectl get svc -n %NAMESPACE%

pause
