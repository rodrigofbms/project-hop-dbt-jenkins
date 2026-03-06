# Guia de Acesso aos Serviços - Data Speed Multicloud

Este documento descreve como acessar cada serviço disponível no ambiente Data Speed Multicloud.

## Pre-requisitos

Certifique-se de que todos os containers estão em execução:

```bash
docker compose up -d
```

Para verificar o status dos containers:

```bash
docker compose ps
```

---

## Serviços Disponíveis

### 1. Apache Hop Web

**Descrição:** Interface web do Apache Hop para criação e execução de pipelines e workflows de ETL.

- **URL de Acesso:** http://localhost:8085
- **Container:** `dfs-hop`
- **Credenciais:**
  - Usuário: `apachehop`
  - Senha: `password`
- **Informações Adicionais:**
  - Projeto: `data_speed`
  - Ambiente: `data_speed_dev` (Development)
  - Configuração: Arquivos em `./config_hop`
  - Projetos: Arquivos em `./projeto_hop`

**Como usar:**
1. Acesse http://localhost:8085 no navegador
2. Faça login com as credenciais:
   - Usuário: `apachehop`
   - Senha: `password`
3. Navegue pelos pipelines e workflows disponíveis no projeto

---

### 2. Jenkins

**Descrição:** Servidor de automação Jenkins para CI/CD e orquestração de jobs.

- **URL de Acesso:** http://localhost:8095
- **Container:** `dfs-jenkins`
- **Porta de Agents:** `50000`
- **Senha Inicial:** Localizada em `./jenkins_home/jenkins/secrets/initialAdminPassword`
- **Informações Adicionais:**
  - Configuração: Arquivos em `./jenkins_home/jenkins`
  - Acesso ao Docker: Container tem acesso ao Docker host

**Como usar:**
1. Acesse http://localhost:8095 no navegador
2. Na primeira execução, use a senha inicial do arquivo mencionado acima
3. Complete o wizard de configuração inicial se necessário
4. Configure e execute seus jobs

**Para obter a senha inicial:**
```bash
docker exec dfs-jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

Ou diretamente:
```bash
cat jenkins_home/jenkins/secrets/initialAdminPassword
```

---

### 3. DBT (Data Build Tool)

**Descrição:** Container DBT para transformação de dados e gestão de modelos analíticos.

- **URL de Acesso:** N/A (Container CLI)
- **Container:** `dfs-dbt`
- **Porta Exposta:** `8098` (se aplicável)
- **Informações Adicionais:**
  - Projetos DBT: `./projeto_dbt/dbt`
  - Profiles: `./projeto_dbt/profiles`

**Como usar:**

Execute comandos DBT diretamente no container:

```bash
# Acessar o shell do container
docker exec -it dfs-dbt bash

# Executar modelos DBT
docker exec dfs-dbt dbt run

# Executar testes
docker exec dfs-dbt dbt test

# Gerar documentação
docker exec dfs-dbt dbt docs generate
docker exec dfs-dbt dbt docs serve
```

---

### 4. PostgreSQL - Adventure (Banco de Origem)

**Descrição:** Banco de dados PostgreSQL com dados de origem (Adventure).

- **Host:** `localhost`
- **Porta:** `5437`
- **Container:** `dfs-postgres-src`
- **Credenciais:**
  - Usuário: `postgres`
  - Senha: `postgres`
- **Informações Adicionais:**
  - Dados: `./postgres-adventure/db_data`
  - Scripts de instalação: `./postgres-adventure/install.sql`

**Strings de Conexão:**

```bash
# PostgreSQL CLI
psql -h localhost -p 5437 -U postgres

# String de conexão JDBC
jdbc:postgresql://localhost:5437/<database>

# String de conexão Python (psycopg2)
postgresql://postgres:postgres@localhost:5437/<database>
```

**Ferramentas de Cliente:**
- DBeaver
- pgAdmin

---

### 5. TimescaleDB - Data Warehouse (Banco de Destino)

**Descrição:** Banco de dados TimescaleDB (PostgreSQL otimizado para séries temporais) usado como Data Warehouse.

- **Host:** `localhost`
- **Porta:** `5444`
- **Container:** `dfs-postgres-dw`
- **Versão:** PostgreSQL 16 com TimescaleDB
- **Credenciais:**
  - Usuário: `postgres`
  - Senha: `postgres`
- **Informações Adicionais:**
  - Dados: `./postgres_dw/db_data_dw`

**Strings de Conexão:**

```bash
# PostgreSQL CLI
psql -h localhost -p 5444 -U postgres

# String de conexão JDBC
jdbc:postgresql://localhost:5444/<database>

# String de conexão Python (psycopg2)
postgresql://postgres:postgres@localhost:5444/<database>
```

**Funcionalidades TimescaleDB:**
- Hypertables para otimização de séries temporais
- Compressão automática
- Consultas contínuas (Continuous Aggregates)

---

## Comandos Úteis

### Gerenciamento de Containers

```bash
# Iniciar todos os serviços
docker compose up -d

# Parar todos os serviços
docker compose down

# Ver logs de um serviço específico
docker compose logs -f <nome-do-serviço>

# Reiniciar um serviço específico
docker compose restart <nome-do-serviço>

# Ver status dos containers
docker compose ps
```

### Acesso aos Logs

```bash
# Hop Web
docker logs -f dfs-hop

# Jenkins
docker logs -f dfs-jenkins

# DBT
docker logs -f dfs-dbt

# PostgreSQL Adventure
docker logs -f dfs-postgres-src

# PostgreSQL DW
docker logs -f dfs-postgres-dw
```

---

## Rede

Todos os serviços estão conectados à rede Docker externa `dfs-network`. 

Para criar a rede (se ainda não existir):

```bash
docker network create dfs-network
```

Os containers podem se comunicar entre si usando os nomes dos serviços como hostname:
- `hop-web`
- `jenkins`
- `dbt`
- `db_adventure`
- `db_dw`

---

## Notas Importantes

1. **Segurança:** As credenciais padrão (`postgres/postgres`) são adequadas apenas para desenvolvimento. Em produção, utilize credenciais fortes e armazene-as de forma segura.

2. **Volumes:** Todos os dados são persistidos em volumes locais. Faça backup regular dos diretórios de dados.

3. **Cloud Providers:** O ambiente está preparado para integração com AWS e GCP. Configure as credenciais apropriadas nos volumes mapeados:
   - AWS: `~/.aws`
   - GCP: `~/.gcp/poc`

4. **Portas:** Certifique-se de que as portas não estejam em uso por outros serviços:
   - 8085 (Hop Web)
   - 8095 (Jenkins)
   - 8098 (DBT)
   - 5437 (PostgreSQL Adventure)
   - 5444 (TimescaleDB DW)
   - 50000 (Jenkins Agents)

---

## Troubleshooting

### Container não inicia

```bash
# Verificar logs do container
docker logs <nome-do-container>

# Recriar o container
docker compose up -d --force-recreate <nome-do-serviço>
```

### Porta já em uso

```bash
# Windows - Verificar qual processo está usando a porta
netstat -ano | findstr :<porta>

# Parar processo ou alterar a porta no docker-compose.yml
```

### Problemas de permissão

```bash
# Verificar permissões dos volumes
# Alguns serviços podem precisar de permissões específicas nos diretórios mapeados
```

---

## Referências

Para questões ou problemas, consulte a documentação oficial de cada ferramenta:
- [Apache Hop](https://hop.apache.org/)
- [Jenkins](https://www.jenkins.io/doc/)
- [DBT](https://docs.getdbt.com/)
- [PostgreSQL](https://www.postgresql.org/docs/)
- [TimescaleDB](https://docs.timescale.com/)
