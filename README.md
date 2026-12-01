# End-to-End DevOps Automation with Terraform, AWS and GitHub Actions

## Project Overview

This hands-on DevOps project demonstrates infrastructure provisioning, containerization, automated application deployment and infrastructure monitoring on AWS. Terraform manages the infrastructure, while GitHub Actions automates application delivery independently of infrastructure provisioning.

## Technology Stack

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| AWS VPC and EC2 | Networking and application hosting |
| Linux | Server administration |
| Docker and Nginx | Containerized web application |
| Git and GitHub | Version control |
| GitHub Actions | CI/CD automation |
| Docker Hub | Container image registry |
| Prometheus and Node Exporter | Metrics collection |
| Grafana | Infrastructure monitoring dashboards |

## Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions]
    C -->|Build and push image| D[Docker Hub]
    C -->|Deploy via SSH| E
    D -->|Pull image| E
    T[Terraform] -->|Provision infrastructure| V
    subgraph V[AWS VPC]
        subgraph S[Public Subnet]
            E[EC2 Instance] --> F[Docker / Nginx Website]
            E --- N[Node Exporter]
        end
    end
    P[Prometheus] -->|Scrape metrics| N
    G[Grafana] -->|Query metrics| P
```

## 1. Infrastructure Provisioning

Terraform provisions the AWS networking and compute resources required for application hosting. The infrastructure includes a VPC, public subnet, Internet Gateway, route table, security group and EC2 instance.

Typical provisioning commands (run from the Terraform configuration directory):

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

### Terraform execution

![Terraform execution](screenshots/Screenshot%202026-12-01%20154135.png)

### AWS VPC resource map

![AWS VPC](screenshots/Screenshot%202026-12-01%20154238.png)

### AWS EC2 instance

![EC2 instance](screenshots/Screenshot%202026-12-01%20154515.png)

## 2. Application Containerization

The web application is packaged into a Docker image and served using Nginx. Docker provides a consistent runtime environment for application deployment.

The following commands can be used to inspect running containers and available images on the server:

```bash
docker ps
docker images
```

![Docker containers and images](screenshots/Screenshot%202026-12-01%20155632.png)

## 3. CI/CD Pipeline

GitHub Actions automates the application delivery workflow:

1. A code change is pushed to GitHub.
2. The workflow checks out the repository and builds a Docker image.
3. The image is published to Docker Hub.
4. The deployment workflow connects to EC2 and pulls the updated image.
5. The application container is updated on the server.

### GitHub Actions workflow history

![GitHub Actions workflow runs](screenshots/Screenshot%202026-12-01%20155658.png)

### Docker Hub image registry

![Docker Hub image tags](screenshots/Screenshot%202026-12-01%20155800.png)

## 4. Application Deployment

The containerized website is hosted on AWS EC2 and accessible through the web server.

![Deployed website](screenshots/Screenshot%202026-12-01%20155841.png)

## 5. Infrastructure Monitoring

Prometheus collects metrics from configured monitoring targets. Grafana queries Prometheus and displays system metrics through dashboards.

### Prometheus target health

![Prometheus targets](screenshots/Screenshot%202026-12-01%20160120.png)

### Grafana dashboard

The dashboard provides visibility into available system metrics such as CPU, memory, disk and network activity. Some panels may not have data depending on the exporter and configuration.

![Grafana dashboard](screenshots/Screenshot%202026-12-01%20160212.png)

## 6. Continuous Deployment Verification

A change was made to the website and pushed to GitHub. The workflow history and updated website demonstrate the redeployment test.

### Subsequent workflow execution

![Redeployment workflow](screenshots/Screenshot%202026-12-01%20160546.png)

### Updated website

![Updated website](screenshots/Screenshot%202026-12-01%20160554.png)

## Configuration and Security Considerations

- Store Docker Hub access tokens and SSH private keys in GitHub Actions Secrets, never in source code.
- Verify the EC2 SSH host key before deployment.
- Restrict SSH and monitoring ports to authorized sources.
- Exclude Terraform state, sensitive variable files and private keys from Git.
- Update the deployment host configuration if the EC2 public IP changes.

## Infrastructure Cleanup

Review the destruction plan before removing resources managed by Terraform:

```bash
terraform plan -destroy
terraform destroy
```

Check AWS for any remaining billable resources that are not managed by Terraform.

## Learning Outcomes

- Provisioning cloud infrastructure using Infrastructure as Code.
- Configuring AWS networking and EC2 hosting.
- Building and publishing Docker images.
- Automating application deployment with GitHub Actions.
- Monitoring infrastructure with Prometheus and Grafana.
- Validating application changes through repeated deployments.

## Future Improvements

- Kubernetes-based orchestration.
- Terraform modules and remote state management.
- Automated deployment health checks and rollback.
- HTTPS and centralized logging.

## Author

**Jaiman Maheriya** — Aspiring DevOps Engineer, Gujarat University

[GitHub Profile](https://github.com/jaiman8176)
