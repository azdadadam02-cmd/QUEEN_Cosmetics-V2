// Pipeline multibranch : Jenkins récupère lui-même la branche (checkout scm), inutile de cloner ici.
// Agent Windows : PHP (XAMPP), Composer, Node et Git doivent être dans le PATH système.
pipeline {
    agent any

    options {
        timeout(time: 30, unit: 'MINUTES')
        disableConcurrentBuilds()
    }

    environment {
        // shortcut: Docker Desktop est installé pour l'utilisateur adam, pas pour le service Jenkins ; chemins à changer sur une autre machine
        DOCKER_BIN = 'C:\\Users\\adam\\AppData\\Local\\Programs\\DockerDesktop\\resources'
        PATH = "${DOCKER_BIN}\\bin;${env.PATH}"
        DOCKER_CONFIG = "${env.WORKSPACE}\\.docker"   // login Docker Hub gardé dans le workspace, effacé à la fin
        COMPOSE_PROJECT_NAME = 'queen-prod'
        TAG = 'latest'
        API_PORT = '8100'
        FRONT_PORT = '3100'
    }

    stages {
        stage('Backend : installation') {
            steps {
                dir('backend-laravel') {
                    bat 'call composer install --no-interaction --prefer-dist --no-progress'
                    // Pas de .env dans Git : un fichier de test suffit (les tests utilisent SQLite en mémoire)
                    bat 'copy /Y .env.example .env'
                    bat 'php artisan key:generate --force'
                }
            }
        }
        stage('Backend : tests') {
            steps {
                dir('backend-laravel') {
                    bat 'php artisan test'
                }
            }
        }
        stage('Frontend : installation') {
            steps {
                dir('frontend-nextjs') {
                    bat 'call npm ci --no-audit --no-fund'
                }
            }
        }
        stage('Frontend : lint et tests') {
            steps {
                dir('frontend-nextjs') {
                    bat 'call npm run lint'
                    bat 'call npm test'
                }
            }
        }

        // ── CD : seulement sur la branche qui contient les fichiers Docker ──
        stage('CD : images Docker') {
            when { branch 'design/premium' }
            steps {
                // Le service Jenkins ne voit pas les plugins (compose, buildx) de Docker Desktop : on les déclare
                powershell 'New-Item -ItemType Directory -Force $env:DOCKER_CONFIG | Out-Null; @{ cliPluginsExtraDirs = @("$env:DOCKER_BIN\\cli-plugins") } | ConvertTo-Json | Set-Content -Encoding ascii "$env:DOCKER_CONFIG\\config.json"'
                // Réseau lent : Docker Hub répond parfois en retard, on réessaie avant d'échouer
                retry(3) { bat 'docker build -t adeex777/queen-backend:%TAG% -t adeex777/queen-backend:build-%BUILD_NUMBER% backend-laravel' }
                retry(3) { bat 'docker build -t adeex777/queen-frontend:%TAG% -t adeex777/queen-frontend:build-%BUILD_NUMBER% frontend-nextjs' }
            }
        }
        stage('CD : déploiement') {
            when { branch 'design/premium' }
            steps {
                bat 'docker compose -f docker-compose.hub.yml up -d --wait'
                // Le site se construit au démarrage du conteneur : on attend qu'il réponde (5 min max)
                powershell '''
                    foreach ($i in 1..60) {
                        try { if ((Invoke-WebRequest -UseBasicParsing "http://localhost:$env:FRONT_PORT/").StatusCode -eq 200) { "Site en ligne : http://localhost:$env:FRONT_PORT"; exit 0 } } catch {}
                        Start-Sleep 5
                    }
                    docker compose -f docker-compose.hub.yml logs --tail 40 frontend
                    throw "Le site ne répond pas après 5 min"
                '''
            }
        }
        stage('CD : Docker Hub') {
            when { branch 'design/premium' }
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub', usernameVariable: 'DH_USER', passwordVariable: 'DH_TOKEN')]) {
                    bat '@echo %DH_TOKEN%| docker login -u %DH_USER% --password-stdin'
                }
                bat 'docker push adeex777/queen-backend:%TAG% && docker push adeex777/queen-backend:build-%BUILD_NUMBER%'
                bat 'docker push adeex777/queen-frontend:%TAG% && docker push adeex777/queen-frontend:build-%BUILD_NUMBER%'
            }
            post { always { bat 'docker logout' } }
        }
    }

    post {
        success { echo 'Build OK : tests passés (et déploiement fait sur design/premium).' }
        failure { echo 'Build en échec : voir l\'étape en rouge.' }
    }
}
