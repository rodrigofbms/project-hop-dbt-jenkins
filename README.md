# End-to-End Data Engineering Pipeline

## 📌 Overview
This project demonstrates the development of a complete **end-to-end data pipeline**, covering the main stages of a modern data architecture: **data ingestion, transformation, orchestration, CI/CD, and data visualization**.

The objective of this project was to simulate a real-world data engineering workflow by integrating different tools used in modern data stacks and applying best practices for **data modeling, automation, and version control**.



## 🏛️ Architecture
The pipeline follows a layered architecture composed of the following stages:

1. **Data Ingestion**
2. **Raw Data Storage**
3. **Data Transformation & Modeling**
4. **Pipeline Orchestration**
5. **CI/CD Automation**
6. **Data Visualization**


## 💻 Technologies Used

- **Apache Hop** → Data ingestion and ETL pipelines  
- **PostgreSQL** → Raw and transformed data storage  
- **dbt (Data Build Tool)** → Data transformation and modeling  
- **Jenkins** → Pipeline orchestration and CI/CD automation  
- **Git** → Version control  
- **GitHub** → Code repository and project publishing  
- **Power BI** → Data visualization and dashboards  


## 📋 DW Data Modeling
[modelagem-DW.pdf](https://github.com/user-attachments/files/25801150/modelagem-DW.pdf)



## 🔁 Data Pipeline Flow

### 1. Data Ingestion
Data ingestion is performed using **Apache Hop**, responsible for extracting and loading the data into the initial storage layer.
#### Workflow:
<img width="1721" height="440" alt="workflow" src="https://github.com/user-attachments/assets/782b491d-8400-4975-9154-e8877ca2a07f" />


### 2. Raw Data Storage
The ingested data is stored in a **PostgreSQL database**, acting as the bronze data layer.

### 3. Data Transformation and Modeling
Data transformations are implemented using **dbt**, where the data is cleaned, structured, and modeled as the silver data layer.

#### Silver and Gold layers:
<img width="290" height="569" alt="dbt" src="https://github.com/user-attachments/assets/f37f5f47-ad25-48f9-ae68-ca75a5564b02" />

The processed data is then loaded into a **new PostgreSQL database**, optimized for analytics and reporting.

### 4. Pipeline Orchestration
**Jenkins** is used to orchestrate the execution of the data pipeline, ensuring that each stage runs in the correct order.

### 5. CI/CD Implementation
A **CI/CD workflow** was implemented using Jenkins to automate the pipeline execution and maintain consistency between code changes and data processes.
#### Jenkins Stage View:
<img width="1344" height="680" alt="jenkins" src="https://github.com/user-attachments/assets/9eb11ede-e6ea-412f-9493-c2bf33eff271" />


### 6. Version Control
All code and configurations are versioned using **Git** and published in this **GitHub repository**, ensuring transparency and reproducibility.

### 7. Data Visualization
Finally, the processed data is connected to **Power BI**, where dashboards were created to explore and visualize the results.



## 📂 Project Structure

project-hop-dbt-jenkins/  
│  
├── Docs/                   # SQL scripts, Data Warehouse architecture and raw database architecture  
├── projeto_hop/            # Apache Hop pipelines for data ingestion  
├── projeto_dbt/            # Dbt models and transformations  
├── jenkins_home/           # Jenkins pipeline configuration  
├── postgres-adventure/     # Raw database structure  
├── postgres_dw/            # Data Warehouse structure  
├── power_bi/               # Power BI dashboard file  
└── README.md


## 📊 Dashboard
The final data is visualized using **Power BI dashboards**, enabling business insights and data exploration.

### Dashboard Sales
<img width="1311" height="735" alt="dashboard1" src="https://github.com/user-attachments/assets/d186e65c-776a-44c2-910e-25431ef477d2" />

### Dashboard Products
<img width="1313" height="738" alt="dashboard2" src="https://github.com/user-attachments/assets/3e2b82d7-5574-4d6d-9d29-85e5a47f14ff" />



## 🗝️ Key Concepts Applied

- End-to-end data pipeline development  
- Data modeling for analytics  
- Data transformation using dbt  
- Workflow orchestration  
- CI/CD for data pipelines  
- Version control for data engineering projects  


## 👨‍💻 Author
Rodrigo Maturino 
Data Engineer Junior | Software Engineer
