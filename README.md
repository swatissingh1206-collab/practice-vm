<div align="center">

# 🚀 Azure Linux VM — Terraform Practice Lab

**Modular, multi-environment Azure infrastructure built with Terraform (`for_each` + `map(object(...))`) and Azure DevOps YAML CI/CD** ☁️✨

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D%201.5.0-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Azure](https://img.shields.io/badge/AzureRM-%7E%3E%204.0-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://registry.terraform.io/providers/hashicorp/azurerm/latest)
[![Azure DevOps](https://img.shields.io/badge/Azure%20DevOps-YAML%20Pipeline-0078D7?style=for-the-badge&logo=azuredevops&logoColor=white)](https://azure.microsoft.com/en-us/products/devops)
[![Ubuntu](https://img.shields.io/badge/OS-Ubuntu%2022.04%20LTS-E95420?style=for-the-badge&logo=ubuntu&logoColor=white)](https://ubuntu.com/)
[![Environments](https://img.shields.io/badge/Envs-DEV%20%7C%20QAT%20%7C%20PROD-2EA44F?style=for-the-badge)](#environments)

---

</div>

## ✨ Highlights

- 🧩 **Reusable Child Modules** — Resource Group, VNet, Subnet, and Linux VM (NIC + optional Standard Public IP)
- 🔁 **`for_each` + `map(object(...))`** — Add or scale resources straight from `terraform.tfvars` with `optional()` defaults
- 🔗 **Key-Based References** — Uses `rg_key`, `vnet_key`, and `subnet_key` for clean implicit dependencies (no brittle `depends_on`)
- 🌍 **Multi-Environment Ready** — Isolated `dev`, `qat`, and `prod` configurations with non-overlapping CIDRs
- 🔐 **Password Sensitivity Split** — Keeps `admin_passwords` in a separate `sensitive = true` map so `for_each` keys stay valid
- 🤖 **CI/CD Automation** — 2-stage Azure DevOps YAML pipeline (`ValidateAndPlan` → `Apply`) powered by `TerraformTask@5`

---

## 🏗️ Architecture

```mermaid
flowchart LR
    GH["🐙 GitHub Push / PR (main)"] --> ADO["🤖 Azure DevOps Pipeline (pipeline.yml)"]
    ADO --> Plan["🔍 Validate, Format & Plan"]
    Plan --> Apply["🚀 Apply Saved tfplan (dev)"]

    subgraph Envs["🌍 Environments"]
        DEV["🧪 dev (10.0.0.0/16)"]
        QAT["🔬 qat (10.1.0.0/16)"]
        PROD["🏢 prod (10.2.0.0/16)"]
    end

    Apply --> DEV

    subgraph Modules["🧩 Child Modules (for_each)"]
        RG["📦 azurerm_rg"]
        VNET["🌐 azurerm_vnet"]
        SNET["🧱 azurerm_snet"]
        VM["🖥️ azurerm_vm (NIC + Optional PIP + Linux VM)"]
    end

    DEV --> RG
    QAT --> RG
    PROD --> RG
    RG --> VNET --> SNET --> VM
```

---

## 📂 Folder Structure

```text
practice-vm/
├── .gitignore                 # 🙈 Ignores .terraform/, *.tfstate, *.secret.tfvars
├── pipeline.yml               # 🤖 Azure DevOps YAML pipeline (dev)
├── README.md                  # 📖 You are here!
├── environment/
│   ├── dev/                   # 🧪 Development environment
│   │   ├── main.tf
│   │   ├── outputs.tf
│   │   ├── providers.tf
│   │   ├── terraform.tfvars
│   │   └── variables.tf
│   ├── qat/                   # 🔬 QA / Testing environment
│   │   └── ...
│   └── prod/                  # 🏢 Production environment
│       └── ...
└── modules/
    ├── azurerm_rg/            # 📦 Resource Group module (for_each)
    ├── azurerm_vnet/          # 🌐 Virtual Network module (for_each)
    ├── azurerm_snet/          # 🧱 Subnet module (for_each)
    └── azurerm_vm/            # 🖥️ Linux VM + NIC + Optional Public IP (for_each)
```

---

## 🌍 Environments

| Setting | 🧪 `dev` | 🔬 `qat` | 🏢 `prod` |
| :--- | :--- | :--- | :--- |
| **Resource Group** | `rg-practice-dev-eastasia` | `rg-practice-qat-eastasia` | `rg-practice-prod-eastasia` |
| **VNet / CIDR** | `vnet-practice-dev-01` (`10.0.0.0/16`) | `vnet-practice-qat-01` (`10.1.0.0/16`) | `vnet-practice-prod-01` (`10.2.0.0/16`) |
| **Subnet / CIDR** | `snet-app-01` (`10.0.1.0/24`) | `snet-app-01` (`10.1.1.0/24`) | `snet-app-01` (`10.2.1.0/24`) |
| **VM Name** | `vm-linux-dev-01` | `vm-linux-qat-01` | `vm-linux-prod-01` |
| **VM Size** | `Standard_B2ats_v2` | `Standard_B2s` | `Standard_D2s_v3` |
| **OS Disk Type** | `StandardSSD_LRS` | `StandardSSD_LRS` | `Premium_LRS` |
| **OS Image** | Ubuntu 22.04 LTS Gen2 | Ubuntu 22.04 LTS Gen2 | Ubuntu 22.04 LTS Gen2 |
| **Public IP** | `false` 🔒 | `false` 🔒 | `false` 🔒 |

---

## ⚡ Quick Start (Local — PowerShell)

### 1️⃣ Prerequisites
- ✅ [Terraform](https://developer.hashicorp.com/terraform/downloads) `>= 1.5.0`
- ✅ [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) logged in (`az login`)
- ✅ An active Azure Subscription

### 2️⃣ Configure Subscription & Password
Set your subscription ID via environment variable (or uncomment `subscription_id` in `terraform.tfvars`):

```powershell
$env:ARM_SUBSCRIPTION_ID = "<your-subscription-id>"
```

Put your real VM password in a gitignored secret file (e.g., `environment\dev\dev.secret.tfvars`):

```hcl
admin_passwords = {
  linux_vm_01 = "YourStrong#Pass2026!"
}
```

> 📏 **Azure Password Policy:** 12–72 characters, meeting at least 3 of 4 rules: lowercase, uppercase, digit, special character (other than `_`).

### 3️⃣ Deploy an Environment

```powershell
cd environment\dev   # or environment\qat / environment\prod

terraform init
terraform fmt -check -recursive ..\..
terraform validate
terraform plan -var-file="dev.secret.tfvars"
terraform apply -var-file="dev.secret.tfvars"
```

### 4️⃣ Clean Up 🧹

```powershell
terraform destroy -var-file="dev.secret.tfvars"
```

---

## 🤖 Azure DevOps CI/CD

### Separate CI & CD Pipelines
- **CI ([azure-pipelines-ci.yml](azure-pipelines-ci.yml))**: Triggers on push to `main` and `feature/*`. Runs `terraform fmt -check`, `terraform validate`, `npm ci`, `npm test`, and publishes `app-drop` (`app.zip`).
- **CD ([azure-pipelines-cd.yml](azure-pipelines-cd.yml))**: Triggers after CI succeeds on `main`. Runs `terraform init` (using existing remote state `nextopsaccstorage/tfstate`), `terraform plan`, waits for **manual approval** on the `dev` Environment, runs `terraform apply`, deploys `app.zip` to Azure Linux App Service, and verifies `/health`.

### Legacy Single Pipeline
- [pipeline.yml](pipeline.yml) is kept for reference.

### Required Secret Variables in Azure DevOps
Configure these in **Pipelines → Variables** (mark secrets) or a Variable Group before running CD:
- `VM_ADMIN_PASSWORD`
- `DATABASE_ADMIN_USERNAME` (`[ADD_DATABASE_USERNAME]`)
- `DATABASE_ADMIN_PASSWORD` (`[ADD_DATABASE_PASSWORD]`)
- Replace `[ADD_SERVICE_CONNECTION_NAME]` in `azure-pipelines-cd.yml` with your service connection (e.g. `nextops-azure-connection`).

### App Service + PostgreSQL (DEV)
- **App Service Plan**: `azurerm_service_plan` (`Linux`, `B1`) in [environment/dev/app_service.tf](environment/dev/app_service.tf)
- **Web App**: `azurerm_linux_web_app` (`NODE|20-lts`) connected via `DATABASE_URL` app setting
- **Database**: `azurerm_postgresql_flexible_server` (`v16`, `B_Standard_B1ms`) + `appdb` + `AllowAzureServices` firewall rule in [environment/dev/postgres.tf](environment/dev/postgres.tf)
- **App**: Simple Node.js + Express + PostgreSQL CRUD app in [app/](app/) (`GET /health`, `GET/POST/PUT/DELETE /api/items`)

---

## 🛡️ Security Best Practices

> [!WARNING]
> **Never commit real passwords or `.tfstate` files to Git!**
> - Keep `admin_passwords` in gitignored `*.secret.tfvars` files locally and secret variables in Azure DevOps.
> - For production, prefer **SSH key authentication** or **Azure Key Vault** over plaintext passwords.
> - Keep `create_public_ip = false` and use **Azure Bastion** or an **NSG** with locked-down rules when remote access is needed.
> - Restrict access to published `tfplan` artifacts since saved plans contain sensitive values.

---

<div align="center">

### 🌟 Built with ❤️ for Terraform & Azure DevOps Practice

![Made with Terraform](https://img.shields.io/badge/Made%20with-Terraform%20%26%20Coffee%20%E2%98%95-7B42BC?style=flat-square)
![Keep Learning](https://img.shields.io/badge/Status-Learning%20%26%20Building%20%F0%9F%9A%80-success?style=flat-square)

</div>
