
pipeline {
    agent any

    tools {
        jdk 'JDK17'
        maven 'Maven-3.9.12'
    }

    environment {
        DOCKER_IMAGE = 'mrtechreddy/javawebcalculator'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('SonarQube') {
            steps {
                withSonarQubeEnv('SonarQube') {
                    sh '''
                        mvn org.sonarsource.scanner.maven:sonar-maven-plugin:sonar \
                        -Dsonar.projectKey=JavaWebCalculator
                    '''
                }
            }
        }

        stage('Quality Gate') {
            steps {
                timeout(time: 5, unit: 'MINUTES') {
                    waitForQualityGate abortPipeline: true
                }
            }
        }

        stage('Docker Build & Push') {
            steps {
                script {
                    docker.withRegistry(
                        'https://index.docker.io/v1/',
                        'dockerhub-creds'
                    ) {
                        def image = docker.build(
                            "${DOCKER_IMAGE}:${BUILD_NUMBER}"
                        )

                        image.push()
                        image.push('latest')
                    }
                }
            }
        }
    }
}
