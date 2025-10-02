# DevOps Homework - Hello World Application

A simple Node.js Hello World application with complete DevOps setup including containerization, Kubernetes deployment, and infrastructure as code examples.

## Project Structure



```
devops-homework/
├── app.js                 # Node.js Express application
├── Dockerfile            # Container image definition
├── package.json          # Node.js dependencies and scripts
├── helm/                 # Helm charts for Kubernetes deployment
│   └── helloworld/       # Helm chart for the application
└── terraform/            # Infrastructure as Code (IaC) examples for GCP
    ├── modules/          # Reusable Terraform modules
    └── environments/     # Environment-specific configurations
```

## Application Overview

The application is a simple Node.js Express server that:
- Responds with "Hello World" on the root endpoint (`/`)
- Runs on port 3000 by default
- Implements graceful shutdown handling

## Build and Deployment Instructions

### Prerequisites

1. Deploy using Helm:

   ```sh##

   helm install helloworld ./helm/helloworld


2. To uninstall:

   ```sh## 

   helm uninstall helloworld


### Terraform Modules (GCP Sample)- Docker Desktop with Kubernetes enabled

- Node.js 18+ (for local development)

Terraform modules are provided in the `terraform/modules` directory as examples of how infrastructure could be provisioned on Google Cloud Platform (GCP). **Note:** These modules are samples only and are not used for the current Docker Desktop deployment. They illustrate how you would approach cloud infrastructure provisioning if deploying to GCP.- Helm 3.x

- kubectl configured for your local cluster

### Local Development

1. **Install dependencies:**
   ```bash
   npm install
   ```

2. **Run locally:**
   ```bash
   npm start
   ```

3. **Test the application:**
   ```bash
   curl http://localhost:3000          # Hello World
   ```

### Docker Build and Run

1. **Build the Docker image:**
   ```bash
   docker build -t hello-world:local .
   ```

2. **Run the container:**
   ```bash
   docker run -p 3000:3000 hello-world:local
   ```

3. **Test the containerized application:**
   ```bash
   curl http://localhost:3000
   ```

### Kubernetes Deployment using Docker Desktop

**Note:** The provided Terraform modules are for demonstration purposes and are not integrated with the current Docker Desktop deployment. For a real cloud deployment, you would adapt these modules and configure backends, variables, and secrets as described above.
- Enable Kubernetes in Docker Desktop settings
- Ensure kubectl context points to `docker-desktop`

#### Deploy using Helm

1. **Verify Kubernetes context:**
   ```bash
   kubectl config current-context  # Should show: docker-desktop
   ```

2. **Load the Docker image into Docker Desktop:**
   ```bash
   # The image should already be available if built locally
   docker images | grep hello-world
   ```

3. **Deploy using Helm:**
   ```bash
   cd helm
   helm upgrade --install helloworld ./helloworld \
     --set image.repository=hello-world \
     --set image.tag=local \
   ```

4. **Verify deployment:**
   ```bash
   kubectl get pods
   kubectl get services
   ```

5. **Access the application:**
   ```bash
   kubectl port-forward service/helloworld 8080:80
   curl http://localhost:8080
   ```

6. **Scale the deployment:**
   ```bash
   helm upgrade helloworld ./helloworld \
     --set replicaCount=3 \
     --reuse-values
   ```

#### Cleanup

```bash
helm uninstall helloworld
```

### Terraform Infrastructure Examples (GCP)

**Important:** The Terraform modules in this repository are **sample implementations** demonstrating how this application would be deployed to Google Cloud Platform. They are not used for the actual homework deployment, which uses Docker Desktop.

The Terraform setup includes:
- **Network Module**: Creates VPC, subnets, and firewall rules
- **Compute Module**: Provisions GKE cluster with node pools
- **Load Balancer Module**: Sets up ingress and load balancing
- **Environment Configurations**: Separate configs for dev, staging, and production

These modules demonstrate infrastructure as code best practices and would be used in a real-world cloud deployment scenario.

## 5. Terraform State Management for Multiple Environments

### Current Architecture

The Terraform setup demonstrates a multi-environment approach with separate state files:

```
terraform/
├── modules/              # Reusable infrastructure components
└── environments/
    ├── dev/             # Development environment
    ├── stg/             # Staging environment  
    └── prd/             # Production environment
```

### State File Management Strategy

#### 1. Remote State Storage
Each environment uses Terraform CLOUD for state management. 

```hcl
## 5. Managing Terraform State Files

For managing state files across multiple environments (stage, prod, demo), we use:

1. **Terraform Cloud as Remote Backend**
   ```hcl
   terraform {
     backend "remote" {
       hostname     = "app.terraform.io"
       organization = "DevopsHomework"
       workspaces {
         name = "compute-${environment}"  # environment: dev, stg, prd
       }
     }
   }
   ```

This approach provides:
- Centralized state management
- State locking to prevent concurrent modifications
- Audit trail of all state changes
- Secure storage of sensitive data

## 6. Managing Terraform Variables and Secrets

There are multiple solutions for this. From local encrytion using Ansible-Vault or SOPS, to use GCP or AWS secrets manager, or Hashicorp Vault.

For variables and secrets management:

1. **Environment Variables**
   - Use `.tfvars` files for environment-specific, non-sensitive variables
   - Use `TF_VAR_` environment variables for sensitive values
   - Never commit sensitive values to version control IMPORTANT

2. **Secret Management**
   - Store secrets in HashiCorp Vault or cloud provider's secret manager
   - Use data sources to fetch secrets during deployment:
   ```hcl
   data "vault_generic_secret" "db_creds" {
     path = "secret/database-${var.environment}"
   }
   ```
