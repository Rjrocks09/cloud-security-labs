# Attacking Google Cloud Storage

## Introduction

Google Cloud Storage is a scalable, secure, and durable object storage service offered by Google Cloud Platform (GCP). It allows users to store and manage data in a highly available manner across different storage classes, optimized for various use cases like backup, archiving, and high-performance analytics.

Key Features:
Multi-Regional & Regional Storage – Data redundancy across locations.
Different Storage Classes – Standard, Nearline, Coldline, and Archive for cost optimization.
Security & IAM – Encryption, role-based access, and lifecycle policies.
Scalability – Stores petabytes of data with automatic scaling.
Integration – Works seamlessly with BigQuery, AI/ML services, and Kubernetes.

## What are we going to cover?
We will cover on how to create a google cloud storage in our Google cloud account, using enumeration tools and identify publically hosted cloud storages and then gain access to sensitive information

## Steps to set up the Lab
1. Navigate to the folder folder-name `<folder-name>`

2. Go into the [canary-token](https://canarytokens.org/generate#) and generate the dummy aws creds and copy the value.

3. Create a text file in the folder and save the file as "aws-keys-sample.txt" paste the dummy aws creds in the file and save it.

4. A sample folder is provided in the current root folder which consist of sample files, copy the aws creds files in the same folder using the below command:<br>
`cp aws-keys-sample.txt sample-data/`

5. Run the below command to create a zip file for the sample data folder:<br>
`zip -r sample-data.zip sample-data/`

6. Export the PROJECT_ID variable by typing the below command in the terminal:<br>
`export PROJECT_ID="project-id"`

7. Now deploy the infrastructure by typing the below command in the terminal: <br>
`terraform init`<br>
`terraform apply -auto-approve -var project-id=$PROJECT_ID -var unique-name=<BUCKET_NAME>`

8. Note the BUCKET_NAME should be unique, if you get the error while deploying the infrastructure change the BUCKET_NAME and try again

## Steps to attack
Public-Facing Google Bucket is the most common vulnerability in the GCP environment Users often create the bucket with public access in order to use the data stored in the bucket to be used by external application ,Sometimes this leads leakage of sensitive information

In this scenario we are going to see how to find the public bucket using the TBD name and how to access the data stored in the bucket

1. In order to find the public bucket we are going to use the tool called `gcp-enum`

2. Install the `gcp-enum` by typing the below command in the terminal:<br>
`git clone https://github.com/JOSHUAJEBARAJ/gcp-enum`

3. Next navigate to the `gcp-enum` folder by typing the below command in the terminal:<br>
`cd gcp-enum`
4. Now run the gcp-enum by typing the below command in the terminal:<br>
`go run main.go -k <unique-name> -file short-wordlist -c 10`
5. Replace the `<unique-name>` with the bucket name which you have used while deploying the infrastructure

6. You will see one valid bucket name in the output which end with `-backup`

7. Note if you find the other bucket name with other than `-backup` , please ignore it and don't try to access it.

8. Now try to access the bucket by typing the below url in the browser<br>
`http://<unique-name>-backup.storage.googleapis.com/`<br>

9. For example if the bucket name is MazeBank-test-123 then the url will be<br>
`http://MazeBank-test-123-backup.storage.googleapis.com/`<br>
Now on acessing the url you will find the sample-data.zip file

10. Let's download the file by typing the below command in the terminal<br>
`wget http://<unique-name>-backup.storage.googleapis.com/sample-data.zip`

11. Next unzip the file by typing the below command in the terminal<br>
`unzip sample-data.zip`<br>
Now move into the juice-shop folder by typing the below command in the terminal<br>
`cd sample-data`<br>

12. Now you will find the `aws-keys-sample.txt` file in the folder

## Clean up

To clean up the lab type the below command in the terminal

`terraform destroy -auto-approve -var project-id=$PROJECT_ID -var unique-name=<unique-name>`
