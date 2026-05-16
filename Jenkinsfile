pipeline {
    agent any

    environment {
        DOCKER_IMAGE = "assawti/devops-project-06"
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build') {
            steps {
                echo "Building Maven project..."
                sh 'mvn clean package -DskipTests'
            }
        }

        stage('Test') {
            steps {
                echo "Running unit tests..."
                sh 'mvn test'
            }
        }

        stage('Docker Build') {
            steps {
                echo "Building Docker image..."

                sh """
                docker build \
                -t $DOCKER_IMAGE:${BUILD_NUMBER} \
                -t $DOCKER_IMAGE:latest \
                -f containers/docker/Dockerfile .
                """
            }
        }

        stage('Docker Login & Push') {
            steps {

                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {

                    sh """
                    echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin

                    docker push $DOCKER_IMAGE:${BUILD_NUMBER}
                    docker push $DOCKER_IMAGE:latest
                    """
                }
            }
        }

        stage('Deploy to Kubernetes (EKS)') {
            steps {

                echo "Deploying application to EKS cluster..."

                sh """
                kubectl apply -f deployment/k8s/

                kubectl rollout status deployment/devops-app
                """
            }
        }
    }

    post {

        success {
            echo 'Pipeline executed successfully.'
        }

        failure {
            echo 'Pipeline execution failed.'
        }

        always {
            cleanWs()
        }
    }
}
