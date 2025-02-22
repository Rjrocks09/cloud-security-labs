# Resources

## AWS

### Attacking AWS IAM
- [main.tf](AWS/Attacking%20AWS%20IAM/main.tf)

### Attacking Serverless Lambda Endpoints
- [deploy-awslambda shell script](AWS/Attacking%20Serverless%20Lambda%20Endpoints/deploy-awslambda)
	#### Make an md5sum folder and add below files to it
  	- [md5sum/app.py](AWS/Attacking%20Serverless%20Lambda%20Endpoints/md5sum/app.py)
  	- [md5sum/requirements.txt](AWS/Attacking%20Serverless%20Lambda%20Endpoints/md5sum/requirements.txt)

### Exploiting EC2 metadata via SSRF
- [main.tf](AWS/Exploiting%20EC2%20metadata%20via%20SSRF/main.tf)
- [Install App](AWS/Exploiting%20EC2%20metadata%20via%20SSRF/install_app.sh)
	#### Attacker script to be used to make a attacker vm when requried
  	- [Attacker Script](AWS/Exploiting%20EC2%20metadata%20via%20SSRF/attacker/attacker.tf)

## Azure

### Exploiting Azure Managed Identity
- [main.tf](Azure/Exploiting%20Azure%20Managed%20Identity/main.tf)

## Google Cloud

### Attacking Google SQL instances
- [main.tf](Google%20Cloud/Attacking%20Google%20SQL%20instances/main.tf)
- [random.tf](Google%20Cloud/Attacking%20Google%20SQL%20instances/random.tf)

### Attacking Google cloud storage
- [main.tf](Google%20Cloud/Attacking%20Google%20cloud%20storage/main.tf)
	### Make a sample-data folder and save the below files to it
  	- [Sample AWS Keys](Google%20Cloud/Attacking%20Google%20cloud%20storage/sample-data/aws-keys-sample.txt)
  	- [Sample DOCX](Google%20Cloud/Attacking%20Google%20cloud%20storage/sample-data/sample.docx)
  	- [Sample PPT](Google%20Cloud/Attacking%20Google%20cloud%20storage/sample-data/sample.ppt)
  - [Sample XLSX](Google%20Cloud/Attacking%20Google%20cloud%20storage/sample-data/sample.xlsx)
