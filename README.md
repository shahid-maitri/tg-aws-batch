# AWS Batch Demo (Terragrunt + Modular Terraform)

## 📌 Overview

This project demonstrates a complete **batch processing pipeline on AWS** using a clean, production-style **Terragrunt + Terraform module structure**.

It shows how to:

* Build and push Docker images
* Run batch jobs on AWS
* Store and retrieve data from S3
* Organize infrastructure using reusable modules

Core services used:

* AWS Batch
* Amazon Elastic Container Registry
* Amazon S3
* Amazon CloudWatch

---

## 🧱 Architecture

```text
S3 (input file)
   ↓
Batch Job (Fargate container)
   ↓
CloudWatch Logs
```

---

## ⚙️ What This Project Does

* A Python script (`app.py`) reads a file from S3 (`sample.txt`)
* The script is containerized using Docker
* The image is pushed to ECR
* AWS Batch runs the container as a job
* Output is logged to CloudWatch

---

## 📁 Project Structure

```text
.
├── _envcommon/        # Shared Terragrunt configurations
├── app/               # Application (Docker + Python)
├── dev/               # Dev environment
├── prod/              # Prod environment (partial)
├── modules/           # Reusable Terraform modules
└── root.hcl           # Root Terragrunt config
```

---

## 📂 Detailed Structure

### 🔹 `_envcommon/`

Shared configurations reused across environments:

* `vpc.hcl` → networking config
* `s3.hcl` → S3 config
* `ecr.hcl` → container registry
* `batch.hcl` → batch setup
* `ec2.hcl` → compute config

---

### 🔹 `app/`

Application code and Docker setup:

```text
app/
├── Dockerfile
├── app.py        # Main script
├── sample.txt    # Input file
└── script.sh     # Build & push to ECR
```

---

### 🔹 `dev/`

Environment-specific configuration:

```text
dev/
  environment.hcl
  us-east-1/
    applications/demo-app/
```

#### Inside `demo-app`:

* **base-infra/**

  * VPC
  * S3

* **shared/**

  * ECR

* **etl/**

  * Batch

* **compute/**

  * EC2 (not used for Batch Fargate, but available)

---

### 🔹 `modules/`

Reusable Terraform modules:

| Module    | Purpose                |
| --------- | ---------------------- |
| `network` | VPC, subnets           |
| `s3`      | S3 bucket              |
| `ecr`     | Container registry     |
| `batch`   | AWS Batch infra        |
| `ec2`     | EC2 (optional compute) |

---

## 🔐 IAM Roles

Two roles are used in Batch:

### Execution Role

* Pulls images from ECR
* Sends logs to CloudWatch

### Job Role

* Used by container
* Accesses S3

---

## 🐳 Docker Workflow

Inside `app/script.sh`:

```bash
./script.sh
```

Steps:

1. Build Docker image
2. Authenticate to ECR
3. Tag image
4. Push image

---

## 📦 Infrastructure Deployment

Deploy everything using Terragrunt:

```bash
terragrunt run --all apply
```

This creates:

* VPC
* S3 bucket
* ECR repository
* AWS Batch:

  * Compute Environment (Fargate)
  * Job Queue
  * Job Definition

---

## ▶️ Running the Job

1. Push Docker image
2. Go to AWS Batch console
3. Submit a job using the Job Definition

Optional command override:

```json
["sample.txt"]
```

---

## 📊 Logs

Check logs in:

* Amazon CloudWatch
* Log group: `/aws/batch/dev/sk-demo`

---

## 🧠 Key Concepts

* Infrastructure as Code with Terragrunt
* Modular Terraform design
* Separation of environments (dev vs prod)
* Container-based batch processing
* IAM roles (Execution vs Job role)
* Cloud logging and debugging

---

## 🧹 Cleanup

Destroy all resources:

```bash
terragrunt run --all destroy
```


