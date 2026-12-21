
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/Samyu009/TaskDOC.git'
            }
        }

        stage('Validate') {
            steps {
                sh 'ls -l'
                sh 'test -f sam.html'
                sh 'test -f Dockerfile'
            }
        }

        stage('Compile') {
            steps {
                echo 'HTML does not require compilation'
            }
        }

        stage('Test') {
            steps {
                echo 'Testing website files'
            }
        }

        stage('Package') {
            steps {
                echo 'Preparing website package'
            }
        }

        stage('Install') {
            steps {
                sh 'docker build --no-cache -t samyuktha-website .'
            }
        }

        stage('Deploy') {
            steps {
                 sh 'docker rm -f usam || true'
                sh 'docker run -d -p 8010:80 --name usam samyuktha-website'
            }
        }

    }
}


        
