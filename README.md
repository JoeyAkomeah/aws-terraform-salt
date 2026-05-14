# AWS Infrastructure Automation Platform (Terraform + SaltStack)

Automated provisioning and configuration of AWS infrastructure using Terraform and SaltStack, including deployment of a full web application.

---

## Architecture

![Architecture](images/architectural design.png)

---

## Live Demo

![Web Deployment](images/fireworks composer screenshot.png)

---

## Skills Demonstrated

- Infrastructure as Code (Terraform)
- AWS EC2 provisioning
- Configuration management (SaltStack)
- Application deployment automation
- Linux system administration
- Troubleshooting cloud networking issues (Security Groups)
- Cost optimization via infrastructure teardown

---

## Project Highlights

- Provisioned EC2 instances using Terraform
- Configured Salt Master and Minion in AWS
- Automated deployment of a full website template
- Resolved real-world issues:
  - Salt communication failure due to blocked ports
  - Salt state configuration errors
- Implemented cost control using `terraform destroy`

---

## Quick Start

```bash
terraform init
terraform apply
