# MCP Infra - ECS Fargate Deployment

This project provisions the cloud infrastructure to deploy a Docker-based **MCP (Model Context Protocol)** service on **AWS ECS Fargate**, using **Terraform**.

The MCP service receives environmental sensor data (temperature, humidity, light, noise) from a microcontroller, queries **Gemini AI** to evaluate study conditions, and stores results in **Firebase**.

---

## 🚀 What This Infrastructure Includes

| Resource                  | Purpose                                              |
|---------------------------|------------------------------------------------------|
| **VPC + Subnet + IGW**    | Enables network communication and internet access    |
| **Security Group**        | Allows inbound traffic to port 8080                  |
| **ECS Cluster**           | Manages container tasks                              |
| **IAM Role**              | Grants Fargate permission to run containers          |
| **ECS Task Definition**   | Describes how to run the MCP container               |
| **ECS Service**           | Keeps the container running continuously             |

---

## 🐳 MCP Container

The container image is pulled directly from **Docker Hub**:
**dylalva/contentratec-api**

This image already contains the Firebase and Gemini configuration and logic.

---

## ✅ Requirements

- [Terraform](https://www.terraform.io/) >= 1.0
- An [AWS account](https://aws.amazon.com/)
- Docker (optional, for local testing)

---

## 📁 File Structure

MCP-INFRA/
├── main.tf # Main infrastructure definitions
├── variables.tf # Input variables
├── terraform.tfvars # Variable values (excluded via .gitignore)
├── outputs.tf # Useful outputs
└── .gitignore # Ignore sensitive and generated files


---

## 🛠️ Usage

### 1. Clone the repo

```bash
git clone https://github.com/LUI5DA/MCP-INFRA.git
cd mcp-infra/infra

terraform init
terraform plan
terraform apply

```

🌐 Accessing the MCP Service

After deployment:

    Go to the ECS Console → mcp-cluster

    Click the mcp-service → View the running task

    Get the public IP from the ENI

    Send a test request to the MCP:

```bash
curl -X POST http://<PUBLIC_IP>:8080/evaluar \
  -H "Content-Type: application/json" \
  -d '{"temperatura": 24, "humedad": 40, "luz": 300, "ruido": 20}'
```

📌 Notes

    This project is Free Tier-compatible: it uses 0.25 vCPU and 0.5 GB RAM on Fargate.

    All logic for Firebase and Gemini integration is baked into the container.

    For production, consider using:

        AWS Secrets Manager to externalize API keys

        CloudWatch Logs for container output

        ALB or API Gateway for a stable URL endpoint

