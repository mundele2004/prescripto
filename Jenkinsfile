pipeline {
    agent {
      label 'prescripto'
    }

    stages {
        stage("Installation") {
            steps {
                git 'https://github.com/your-repo/app.git'
            }
        }
        stage('Clone Code') {
            steps {
                git 'https://github.com/your-repo/app.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t my-app .'
            }
        }

        stage('Run Container') {
            steps {
                sh 'docker run -d -p 3000:3000 my-app'
            }
        }
    }
}
