pipeline {
    agent any

    environment {
        IMAGE_NAME = "demo-ci-dimension"
        CONTAINER_NAME = "demo-ci-web"
        HOST_PORT = "8085"
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                sh "docker build -t ${IMAGE_NAME}:${BUILD_NUMBER} -t ${IMAGE_NAME}:latest ."
            }
        }

        stage('Deploy Container') {
            steps {
                sh """
                    docker rm -f ${CONTAINER_NAME} || true
                    docker run -d --name ${CONTAINER_NAME} --restart unless-stopped -p ${HOST_PORT}:80 ${IMAGE_NAME}:latest
                """
            }
        }

        stage('Verify') {
            steps {
                sh "curl -fsSI http://127.0.0.1:${HOST_PORT}/ | head -n 5"
            }
        }
    }
}
