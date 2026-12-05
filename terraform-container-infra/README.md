# 🏗️ Terraform Container Infrastructure (Infrastructure as Code)

## 🚀 Overview
This project demonstrates **Infrastructure as Code (IaC)** using **Terraform** to automatically deploy, configure, and destroy a containerized **Nginx web server**.

Instead of manually typing `docker run` commands or clicking through a cloud dashboard, Terraform lets you define your infrastructure in simple configuration files and spin everything up—or tear it down—with a single command.

*(Note: Modeled after an Azure Container Instances deployment and adapted with the official **Docker Provider** so anyone can run and test the full Terraform lifecycle locally without needing a paid cloud account.)*

---

## 🎯 What This Creates
* **Docker Image (`docker_image.nginx`)** — Automatically pulls the lightweight Nginx Alpine image (`mcr.microsoft.com/oss/nginx/nginx:1.15.5-alpine`).
* **Docker Container (`docker_container.webapp`)** — Provisions and runs the Nginx web server container locally.
* **Port Mapping (`8085 -> 80`)** — Exposes the web application on your machine at `http://localhost:8085`.
* **Terraform State (`terraform.tfstate`)** — Tracks live resource IDs so Terraform can safely update or destroy infrastructure later.

---

## 📋 Prerequisites (What You Need)
Before starting, ensure you have:
* **Linux / Ubuntu Terminal** (or WSL2 on Windows)
* [Docker Desktop / Docker Engine](https://docs.docker.com/get-docker/) installed and running
* [Terraform CLI](https://developer.hashicorp.com/terraform/install) (`v1.x+`) installed

Verify your installation before starting:
```bash
docker --version
terraform -version
```

## 📁 Project Structure (What Each File Does)
```terraform-container-infra/
├── main.tf            # Core blueprint: tells Terraform which provider to use and what resources to build
├── variables.tf       # Input definitions: declares customizable settings (container name & port) with defaults
├── terraform.tfvars   # Personal settings: overrides default variable values (customize this!)
├── outputs.tf         # Runtime info: prints the live URL, container name, and ID after deployment
└── README.md          # Project documentation and step-by-step guide
```
## 🛠️ Step-by-Step Deployment Guide
**1. Clone the Repository & Navigate to the Folder**
```Bash
git clone [https://github.com/susanthika21/my-devops-toolkit-.git](https://github.com/susanthika21/my-devops-toolkit-.git)
cd my-devops-toolkit-/terraform-container-infra
```
**2. Customize Your Deployment (Optional)**
Edit `terraform.tfvars` to personalize your container name or local port:

```Terraform
container_name = "weekend-project-webapp"
external_port  = 8085
```
**3. Initialize Terraform**
Downloads the required **Docker provider plugin** so Terraform knows how to communicate with Docker:

```Bash
terraform init
```
**4. Preview the Execution Plan**
Performs a "dry run" and shows exactly what resources will be created before making any changes:

```Bash
terraform plan
```
**5. Deploy Infrastructure**
Pulls the Nginx image and starts the container automatically:

```Bash
terraform apply -auto-approve
```
**6. Access Your Application & Inspect State**
Check your Terraform outputs and open the printed URL (`http://localhost:8085`) in your browser to see the **Welcome to nginx! page:**

<img width="533" height="160" alt="Screenshot 2026-12-05 233702" src="https://github.com/user-attachments/assets/664ca495-26bc-4070-b7ff-2ecf04c9d42a" />

---
```Bash
terraform state list
terraform output webapp_url
 ```

## 🧹 Cleanup (Tear Down Infrastructure)
When you are finished testing, destroy all created resources cleanly with one command:

```Bash
terraform destroy -auto-approve
```

## 🔧 Troubleshooting & Key Learnings
❌ Port Already Allocated (Bind for 0.0.0.0:8080 failed)
Cause: Another local service or container is already using port 8080.

Solution: Change external_port = 8085 inside terraform.tfvars and re-run terraform apply -auto-approve. This separates environment settings from core infrastructure code.

❌ "Command not found" Error
Solution: Install Terraform from the official HashiCorp repository, restart your terminal, and verify with terraform -version.

❌ Cannot Connect to the Docker Daemon
Solution: Make sure Docker Desktop is running in the background with WSL2 integration enabled, then verify with docker ps.

## 📚 What You've Learned
✅ Used Infrastructure as Code (Terraform) to automate deployments

✅ Separated configuration values from core code using variables.tf and terraform.tfvars

✅ Provisioned containerized infrastructure programmatically

✅ Managed the full infrastructure lifecycle (init, plan, apply, destroy)

✅ Tracked infrastructure resources using terraform.tfstate

## 🔗 Next Steps & Support
-Explore the Terraform Docker Provider Docs

-Review the Terraform Azure Provider Docs for cloud deployments

-Integrate Terraform into a GitHub Actions CI/CD pipeline

---

<div align="center">

**Happy Infrastructure Building! 🎉**

### 🤝 Author
**Susanthika** — [GitHub Profile](https://github.com/susanthika21)

</div>
