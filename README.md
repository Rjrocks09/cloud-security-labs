# Aujas Cloud Security Training

**Objective:** This training covers various cloud security topics across AWS, Google Cloud, and Azure. The hands-on labs focus on identifying and exploiting vulnerabilities, with a strong emphasis on understanding potential risks and implementing best practices.

## Training Content

This repository contains the materials for the Aujas Cloud Security Training.

### AWS

* **Attacking AWS IAM:**
    * Learn how to identify and exploit IAM misconfigurations.
    * Includes Terraform scripts (`main.tf`) for lab setup.
* **Attacking Serverless Lambda Endpoints:**
    * Explore common vulnerabilities in AWS Lambda functions.
    * Includes Python code (`app.py`), requirements (`requirements.txt`), and deployment scripts (`deploy-awslambda`).
* **Bypassing the AWS WAF Protection:**
    * Understand how to bypass AWS WAF rules and filters.
    * Includes detailed documentation (`aws-waf-8kb-size-bypass.md`) and supporting images.
* **Discovering and Pillaging EBS:**
    * Learn how to access and extract sensitive information from EBS volumes.
    * Includes documentation (`discovering-and-pillaging-ebs.md`).
* **Exploiting EC2 Metadata via SSRF:**
    * Learn how to exploit EC2 metadata services using SSRF vulnerabilities.
    * Includes Terraform scripts (`attacker.tf`, `main.tf`) and setup scripts (`install_app.sh`).

### Google Cloud

* **Attacking Google Kubernetes Engine:**
    * Explore security vulnerabilities in Google Kubernetes Engine (GKE).
    * Includes documentation (`attacking-google-kubernetes-engine.md`).
* **Attacking Google SQL Instances:**
    * Learn how to exploit vulnerabilities in Google SQL instances.
    * Includes Terraform scripts (`main.tf`, `random.tf`).
* **Attacking Google Cloud Storage:**
    * Understand how to identify and exploit misconfigurations in Google Cloud Storage.
    * Includes Terraform scripts (`main.tf`) and sample data (AWS keys, documents).

### Azure

* **Exploiting Azure Managed Identity:**
    * Learn how to exploit vulnerabilities in Azure Managed Identity.
    * Includes Terraform scripts (`main.tf`).

## Getting Started

1.  **Clone the repository:**

    ```bash
    git clone <repository-url>
    cd <repository-directory>
    ```

2.  **Navigate to the specific lab directory:**

    ```bash
    cd AWS/Attacking AWS IAM
    ```

3.  **Follow the instructions in the corresponding Markdown file (e.g., `attacking-aws-iam.md`).**

## Files and Directories

* **Markdown Files (`.md`):** Contains the lab instructions and documentation.
* **Terraform Files (`.tf`):** Contains infrastructure as code for lab setups.
* **Python Files (`.py`):** Contains code for Lambda function exploitation.
* **Images:** Contains supporting images for documentation.
* **Sample Data:** Contains sample data for Google Cloud Storage labs.
* **Presentation:** `Aujas-NuSummit Cloud security training - draft.pptx` contains the training presentation.

## Prerequisites

To fully participate in this cloud security training, you will need the following:

* **Cloud Accounts:**
    * Active AWS account with sufficient permissions to create IAM users, roles, policies, and Lambda functions.
    * Active Google Cloud Platform (GCP) account with necessary permissions to create and manage GKE clusters, SQL instances, and Cloud Storage buckets.
    * Active Azure account with permissions to create and manage resources, including Managed Identities.
* **Command-Line Tools:**
    * AWS CLI installed and configured with your AWS credentials.
    * gcloud CLI installed and configured with your GCP credentials.
    * Azure CLI installed and configured with your Azure credentials.
* **Infrastructure as Code:**
    * Terraform installed and configured (if you plan to use the provided Terraform scripts).
* **Programming Environment:**
    * Python 3.x installed (if you plan to work with the AWS Lambda labs).
    * Basic familiarity with Python programming.
* **General IT Knowledge:**
    * Basic understanding of cloud computing concepts.
    * Familiarity with command-line interfaces.
    * Understanding of networking and security principles.
* **Location Specific:**
    * Reliable internet connection suitable for downloading large files and accessing cloud resources
* **Operating System:**
    * Linux, macOS, or Windows operating system with necessary permissions to install software and run command-line tools.

**Note:** Ensure that you have the necessary permissions within your cloud accounts to perform the actions outlined in the lab instructions. If you are unsure, please consult with your cloud administrator.

## Contact

For questions or support, please contact:

* [Rohit Jadav]
* [rohit.jadav@aujas.com]

