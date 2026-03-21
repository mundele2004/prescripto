pipeline {
    agent {
      label 'prescripto'
    }

    stages {
        stage("Installation") {
            steps {
                sh "sudo chmod +x install.sh"
                sh "./install.sh"
            }
        }
        stage('Clone Code') {
            steps {
                sh '''
                if [ -d "prescripto" ]; then
                    echo "Pulling latest code..."
                    git pull origin dev
                else
                    echo "Cloning repo..."
                    git clone -b dev https://github.com/the-sahilsuman/prescripto.git
                fi
                '''
            }
        }

        stage('Build and Run Docker Image') {
            steps {
                sh '''
                cd prescripto
                sudo docker-compose down || true
                // echo "force clean if needed..."
                // docker rm -f $(docker ps -aq) || true
                sudo docker system prune -af
                sudo docker compose build --no-cache
                sudo docker compose up -d
                echo Deployment completed successfully!
                echo frontend:- user.thesahilsuman.online
                echo admin:- admin.thesailsuman.online
                '''
            }
        }

        stage("Reverse proxy & ssl setup") {
            steps {
                sh '''
                cd prescripto
                sudo chmod +x deploy.sh
                ./deploy.sh
                '''
            }
        }
    }
}
