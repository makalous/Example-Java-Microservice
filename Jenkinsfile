pipeline {
    agent any
    parameters {
        string(name: 'BRANCH', defaultValue: 'rhel', description: 'Branch to build')
    }
    options {
        timestamps()
        disableConcurrentBuilds()
        buildDiscarder(logRotator(numToKeepStr: '10'))
    }
    triggers { pollSCM('H/5 * * * *') }
    environment {
        JAVA_HOME   = '/usr/lib/jvm/java-21-openjdk-amd64'
        PATH        = "${JAVA_HOME}/bin:${env.PATH}"
        GRADLE_OPTS = '-Xmx512m'
    }
    stages {
        stage('Checkout') {
            steps {
                git branch: (params.BRANCH ?: 'rhel'),
                    url: 'https://github.com/makalous/Example-Java-Microservice.git'
            }
        }
        stage('Build') {
            steps { sh './gradlew --no-daemon clean build' }
        }
        stage('Archive') {
            steps { sh 'cp build/libs/app-0.1.jar /srv/dane/artefakty/app-${BUILD_NUMBER}.jar' }
        }
        stage('Deploy') {
            steps { sh 'bash deploy.sh build/libs/app-0.1.jar' }
        }
    }
}