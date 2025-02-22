# Attacking Google Kubernetes Engine

## Introduction

Google Kubernetes Engine (GKE) is a managed Kubernetes service provided by Google Cloud that simplifies the deployment, management, and scaling of containerized applications. It offers a fully automated environment for running Kubernetes clusters, reducing the operational burden of managing infrastructure.

Key Features:
Managed Kubernetes – Google handles cluster provisioning, upgrades, and patching.<br>
Auto-Scaling – Supports horizontal pod autoscaling (HPA) and cluster autoscaler for optimal resource usage.<br>
Multi-Zone & Regional Clusters – High availability with automatic failover.<br>
Integrated Security – Workload Identity, RBAC, IAM integration, and network policies for secure deployments.<br>
Observability & Monitoring – Built-in logging (Cloud Logging) and monitoring (Cloud Monitoring) for cluster insights.<br>
Load Balancing & Networking – Supports internal & external load balancers, VPC-native networking, and service mesh integration.<br>
Hybrid & Multi-Cloud Support – Works with Anthos for on-premise and multi-cloud Kubernetes management.<br>
CI/CD Integration – Supports Cloud Build, ArgoCD, and GitOps workflows.<br>

## What are we going to cover?
We will cover on how to create a Google Kubernetes cluster in our Google cloud account, using web penetration experties identify vulerabilities and then gain access to sensitive information

## Steps to set up the Lab
1. Navigate to the folder folder-name `<folder-name>`

2. Export the PROJECT_ID variable by typing the below command in the terminal:<br>
`export PROJECT_ID="project-id"`

3. Next configure the gcloud to use the project by typing the below command in the shell<br>
`gcloud config set project $PROJECT_ID`

4. Next deploy the k8s cluster using the below command<br>
`gcloud beta container --project "<your-project-name>" clusters create-auto "<your-cluster-name>" --region "asia-south1" --release-channel "regular" --tier "standard" --enable-ip-access --no-enable-google-cloud-access --network "projects/<your-project-name>/global/networks/default" --subnetwork "projects/<your-project-name>/regions/asia-south1/subnetworks/default" --cluster-ipv4-cidr "/17" --binauthz-evaluation-mode=DISABLED`

5. Now configure the `kubectl` to use the cluster by typing the below command<br>
`gcloud  container clusters get-credentials gcp-goat-cluster --zone "asia-south-1"`

6. Once it is done create the namespace and kubernetes service account by typing the below command<br>
`kubectl create namespace test`<br>
`kubectl create serviceaccount k8s-sa --namespace test`

7. Deploy the necessary resources by typing the below command.
`terraform init`<br>
`terraform apply -auto-approve -var project-id=$PROJECT_ID -var project_number=$PROJECT_NUMBER`

8. Once it is done update the annotations of the k8s-sa service account by typing the below command<br>
`kubectl annotate serviceaccount --namespace test k8s-sa iam.gke.io gcp-service-account=gcp-goat@$PROJECT_ID.iam.gserviceaccount.com`

9. Deploy the application using the below command
`kubectl apply -f app.yaml -n test `

## Steps to attack
In this scenario, we will deploy a vulnerable application to a Kubernetes cluster that has Workload Identity enabled. We will then exploit a vulnerability in the application and get the shell in the container, from there we will use the service account associated with the pod to perform the privilege escalation

The application we were deployed is exposed via the node port on the port 30003

1. First find the ip address of the node in order to access the application via nodeport by typing the below command<br>
`kubectl get nodes -o wide`<br>
Note the ip address of the node

2. Try to access the application by accessing the below url in the browser<br>
`http://<node-ip>:30003/page`

3. The application that we deployed is vulnerable to Server Side Template Injection, your task is to expoloit the vulnerability and gain reverse shell of the container on which the application is hosted. And then gain access to the internal cloud storage<br>

<!--
1. Clone the STImap repo using the below command<br>
`git clone https://github.com/vladko312/SSTImap.git`

2. Run the below command and exploit the vulnerability<br>
`python3 sstimap.py -u http://<node-ip>:30003/page?name=John --os-shell`

-->

## Clean up

To clean up the lab type the below command in the terminal

`gcloud container clusters delete <your-cluster-name> --zone asia-south1`

`terraform destroy -auto-approve -var project-id=$PROJECT_ID -var project_number=$PROJECT_NUMBER`
