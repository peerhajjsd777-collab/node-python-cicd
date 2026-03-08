pipeline {

agent any

stages {

stage('Clone Code') {
steps {
git 'https://github.com/yourrepo/node-python-cicd.git'
}
}

stage('Install Dependencies') {
steps {
sh '''
cd node
npm install
'''
}
}

stage('Build Docker Image') {
steps {
sh '''
eval $(minikube docker-env)
docker build -t node-python-app .
'''
}
}

stage('Deploy to Kubernetes') {
steps {
sh '''
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
'''
}
}

}

}
