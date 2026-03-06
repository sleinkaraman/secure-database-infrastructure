# Secure Database Infrastructure Lab
A cloud-native infrastructure project demonstrating Security-First principles in database management. This lab automates the deployment of an AWS DynamoDB table and securely manages sensitive application credentials using AWS Secrets Manager, all orchestrated via Terraform.

## 🛠 Tech Stack
- Terraform: Infrastructure as Code (IaC) tool for resource lifecycle management.

- LocalStack: Local AWS cloud emulator used to simulate DynamoDB and Secrets Manager.

- AWS DynamoDB: A fully managed NoSQL database service.

- AWS Secrets Manager: Service used to protect secrets needed to access applications and services.

- Docker: Provides the containerized environment for LocalStack.

## 📂 Project Architecture
- `main.tf`: Defines the DynamoDB table schema and the Secret storage logic.

- `provider.tf`: Maps Terraform resources to LocalStack endpoints.

- `variables.tf`: Parameterizes the environment for flexibility and reuse.

- `outputs.tf`: Displays the generated Table Name and Secret ARN for verification.

## 🚀 Deployment & Verification
### 1. Initialize the Environment

Ensure Docker is running and start the local services:
```
docker-compose up -d
```
### 2. Deploy Infrastructure
```
terraform init
terraform apply -auto-approve
```

### 3. Verify the Database (DynamoDB)

Check if the table is successfully created:
```
aws --endpoint-url=http://localhost:4566 dynamodb list-tables
```

### 4. Verify the Secret (Secrets Manager)

Retrieve the stored secret value securely:
```
aws --endpoint-url=http://localhost:4566 secretsmanager get-secret-value --secret-id app-backend-api-key
```
## 🧠 Key Learning Outcomes
- Credential Decoupling: Implemented best practices by separating sensitive credentials from the infrastructure code using Secrets Manager.

- NoSQL Infrastructure: Gained hands-on experience in provisioning and managing DynamoDB tables via IaC.

- State Management: Successfully transitioned from RDS to DynamoDB by managing Terraform's state transitions (Destroy/Create).

- Cloud Observability: Used AWS CLI to interact with and verify decentralized cloud components.










