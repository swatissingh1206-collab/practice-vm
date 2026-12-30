# Set your Azure Subscription ID here, or export ARM_SUBSCRIPTION_ID in your shell
# subscription_id = "00000000-0000-0000-0000-000000000000"

environment = "dev"

common_tags = {
  Project = "practice-vm"
  Owner   = "devops-team"
}

resource_groups = {
  dev_rg = {
    name     = "rg-practice-dev-centralindia"
    location = "Central India"
    tags = {
      Tier = "platform"
    }
  }
}

virtual_networks = {
  dev_vnet = {
    name          = "vnet-practice-dev-01"
    rg_key        = "dev_rg"
    address_space = ["10.0.0.0/16"]
  }
}

subnets = {
  app_snet = {
    name             = "snet-app-01"
    rg_key           = "dev_rg"
    vnet_key         = "dev_vnet"
    address_prefixes = ["10.0.1.0/24"]
  }
}

virtual_machines = {
  linux_vm_01 = {
    name             = "vm-linux-dev-01"
    rg_key           = "dev_rg"
    subnet_key       = "app_snet"
    vm_size          = "Standard_B1s"
    admin_username   = "azureuser"
    os_disk_type     = "StandardSSD_LRS"
    create_public_ip = false # Best practice: keep false unless public SSH is required
    tags = {
      Role = "app"
    }
  }
}

# admin_passwords is intentionally omitted here so Azure DevOps can inject it
# via TF_VAR_admin_passwords (secret variable VM_ADMIN_PASSWORD).
# For local runs, put admin_passwords in a gitignored dev.secret.tfvars file and run:
#   terraform plan -var-file="dev.secret.tfvars"
# Azure requires 12-72 chars with at least 3 of: uppercase, lowercase, digit, special char.
