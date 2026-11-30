// Pipeline multibranch : Jenkins récupère lui-même la branche (checkout scm), inutile de cloner ici.
// Agent Windows : PHP (XAMPP), Composer, Node et Git doivent être dans le PATH système.
pipeline {
    agent any

    options {
        timeout(time: 30, unit: 'MINUTES')
        disableConcurrentBuilds()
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
    }

    post {
        success { echo 'Build OK : tests backend et frontend passés.' }
        failure { echo 'Build en échec : voir l\'étape en rouge.' }
    }
}
