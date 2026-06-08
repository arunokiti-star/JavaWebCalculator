pipeline {
agent none
stages {

    stage('Checkout') {
        agent { label 'build' }
        steps {
            git(
                branch: 'master',
                url: 'https://github.com/mrtechreddy/JavaWebCalculator.git'
            )
        }
    }

    stage('Build') {
        agent { label 'build' }
        steps {
            sh 'pwd'
            sh 'ls -la'
            sh 'mvn clean package'

            stash(
                includes: 'target/*.war',
                name: 'warfile'
            )
        }
    }

    stage('Deploy') {
        agent { label 'deploy' }
        steps {
            unstash 'warfile'

            sh '''
                cp target/*.war /opt/tomcat/webapps/ROOT.war
            '''
        }
    }
}

}
