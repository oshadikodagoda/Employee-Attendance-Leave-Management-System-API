pipeline {
  agent { label 'rootless-docker' }
  environment {
    DOCKERHUB_USER = 'attendeaseruhuna'
    TAG = "${BUILD_NUMBER}"
  }
  stages {
    stage('Build images') {
      steps {
        sh '''
          docker build -t $DOCKERHUB_USER/attendease-backend:$TAG -t $DOCKERHUB_USER/attendease-backend:latest ./backend
          docker build -t $DOCKERHUB_USER/attendease-frontend:$TAG -t $DOCKERHUB_USER/attendease-frontend:latest ./frontend
        '''
      }
    }
    stage('Push to Docker Hub') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', usernameVariable: 'U', passwordVariable: 'P')]) {
          sh '''
            echo "$P" | docker login -u "$U" --password-stdin
            docker push $DOCKERHUB_USER/attendease-backend:$TAG
            docker push $DOCKERHUB_USER/attendease-backend:latest
            docker push $DOCKERHUB_USER/attendease-frontend:$TAG
            docker push $DOCKERHUB_USER/attendease-frontend:latest
          '''
        }
      }
    }
  }
  post {
    always { sh 'docker logout || true' }
  }
}
