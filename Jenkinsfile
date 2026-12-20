@Library('shared') _
pipeline {
    agent { label "sunita" }
     
    stages {
        stage("hello"){
            steps{
                script{
                    hello()
                }
            }
        }
        stage("Code") {
            steps {
                script{
                clone("https://github.com/sunitaparjapat16/django-notes-app.git", "main")
                }
            }   
        }

        stage("Build") {
            steps {
                script{
                Docker_build("notes-app","latest","sunitaparjapat977")
                }
            }  
        }

        stage("Push to Docker Hub") {
            steps {
                   script{_
                    Docker_build("notes-app","latest","sunitaparjapat977")
                   }
            }
        }

        stage("Deploy") {
            steps {
                echo "This is deploying the code"
                sh "docker compose up -d"
            }
        }
    }
}
