// A linguagem groovy, é utilizada no jenkinsfile, o qual não possui extensão de arquivo
pipeline {
  agent any

  environment {
    HOP_PROJECT = 'data_speed'
    PROJECT_HOME = '/usr/local/tomcat/webapps/ROOT/project/'
    HOP_RUN = '/usr/local/tomcat/webapps/ROOT/hop-run.sh'
    HOP_CONTAINER = 'dfs-hop'
    DBT_CONTAINER = 'dfs-dbt'
    DBT_PROJECT_DIR = '/dbt/dbt_project_data_speed'
  }

  stages {
    stage('Detectar pipelines modificados') {
      steps {
        script {
          def arquivos = sh(script: "git diff --name-only HEAD~1 HEAD", returnStdout: true).trim().split('\n')
          def hopFiles = arquivos.findAll { it.endsWith('.hpl') || it.endsWith('.hwf') }

          if (hopFiles.size() == 0) {
            echo "Nenhum pipeline .hpl ou workflow .hwf modificado. Nada será executado."
          } else {
            hopFiles.each { filePath ->
              def tipo = filePath.endsWith('.hpl') ? 'Pipelines' : 'Workflows'
              def nome = filePath.tokenize('/').last().replace('.hpl', '').replace('.hwf', '')
              def relativePath = filePath.replace('projeto_hop/', '')

              def ambientes = env.BRANCH_NAME == 'main' ? ['prd'] : env.BRANCH_NAME == 'dev' ? ['dev'] : ['qa']

              ambientes.each { ambiente ->
                def hopAmbiente = ambiente.toLowerCase()
                def dbtTarget = ambiente.toLowerCase()

                if (ambiente == 'prd') {
                  stage("Aprovação para PRD - ${nome}") {
                    input message: "Deseja executar ${tipo} '${nome}' em PRD?"
                  }
                }

                stage("Hop - ${hopAmbiente} - ${nome}") {
                  echo "Executando ${tipo} ${nome} no ambiente ${hopAmbiente}"
                  sh """
                    docker exec ${HOP_CONTAINER} bash -c "${HOP_RUN} \\
                      -p ${HOP_PROJECT} \\
                      -f ${PROJECT_HOME}${relativePath} \\
                      -e ${hopAmbiente} \\
                      -r local"
                  """
                }

                stage("DBT Test - Bronze - ${hopAmbiente}") {
                  echo "Executando dbt test nos sources Bronze (${dbtTarget})"
                  sh """
                    docker exec ${DBT_CONTAINER} dbt test \\
                      --project-dir ${DBT_PROJECT_DIR} \\
                      --target ${dbtTarget} \\
                      --select source:fonte_bronze
                  """
                }

                stage("DBT Run - Silver - ${hopAmbiente}") {
                  echo "Executando dbt run nos modelos Silver (${dbtTarget})"
                  sh """
                    docker exec ${DBT_CONTAINER} dbt run \\
                      --project-dir ${DBT_PROJECT_DIR} \\
                      --target ${dbtTarget} \\
                      --select path:models/silver
                  """
                }

                stage("DBT Test - Silver - ${hopAmbiente}") {
                  echo "Executando dbt test nos modelos Silver (${dbtTarget})"
                  sh """
                    docker exec ${DBT_CONTAINER} dbt test \\
                      --project-dir ${DBT_PROJECT_DIR} \\
                      --target ${dbtTarget} \\
                      --select path:models/silver
                  """
                }

                stage("DBT Test - Tests - ${hopAmbiente}") {
                  echo "Executando dbt test nos pasta Tests (${dbtTarget})"
                  sh """
                    docker exec ${DBT_CONTAINER} dbt test \\
                      --project-dir ${DBT_PROJECT_DIR} \\
                      --target ${dbtTarget} \\
                      --select path:tests/
                  """
                }


                stage("DBT Docs Generate - ${hopAmbiente}") {
                  echo "Gerando documentação atualizada do dbt para o ambiente ${dbtTarget}"
                  sh """
                    docker exec ${DBT_CONTAINER} dbt docs generate \\
                      --project-dir ${DBT_PROJECT_DIR} \\
                      --target ${dbtTarget}
                  """
                }
              }
            }
          }
        }
      }
    }
  }
}
