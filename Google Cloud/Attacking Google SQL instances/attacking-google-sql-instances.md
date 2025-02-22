# Attacking Google SQL Instance

## Introduction

Google Cloud SQL is a fully managed relational database service on Google Cloud Platform (GCP) that supports MySQL, PostgreSQL, and SQL Server. It handles database provisioning, backups, replication, updates, and scaling with minimal user management.

Key Features:
Automated Backups & Maintenance
High Availability & Replication
Scalability & Performance Tuning
Built-in Security with IAM & Encryption
Seamless Integration with GCP services like BigQuery, Cloud Run, and Kubernetes

## What are we going to cover?
We will cover on how to create a google SQL instance in our Google cloud account, using enumeration tools and identify publically hosted SQL instance and then gain access to sensitive information

## Steps to set up the Lab
1. Navigate to the folder folder-name `<folder-name>`

2. Export the PROJECT_ID variable by typing the below command in the terminal:<br>
`export PROJECT_ID="project-id"`

3. Next configure the gcloud to use the project by typing the below command in the shell<br>
`gcloud config set project $PROJECT_ID`

4. Next enable the Cloud SQL Admin API by typing the below command in the shell<br>
`gcloud services enable sqladmin.googleapis.com`

5. Next initialize the terraform by typing the below command in the shell<br>
`terraform init`

6. Next apply the terraform by typing the below command in the shell<br>
`terraform apply -auto-approve -var project-id=$PROJECT_ID`

7. Once it is done note the ip-address of the SQL Instance from the terraform output.

## Steps to attack
Google SQL allows developers to set up the database without any hassle by default the database can be accessed only within the authorized network but during debugging the database sometimes the user may open the database to the public for easy debugging In this Scenario the attacker gets to know to about the public-facing SQL Instance

### I want your ideas on how to approach the attack in this scenario
<!--
1. Run the nmap scan by typing the below command in the shell<br>
`nmap -Pn <SQL INSTANCE IP>`

2. Running Nmap Scan on the IP reveals that MySQL service was running on the given instance<br>
`mysql -u root -p -h <ip> --ssl-verify-server-cert=off`

3. Enter `\q or exit` to exit the database

-->

## Clean up

To clean up the lab type the below command in the terminal

`terraform destroy -auto-approve -var project-id=$PROJECT_ID`
