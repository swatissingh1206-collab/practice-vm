# Set your Azure Subscription ID here, or export ARM_SUBSCRIPTION_ID in your shell
# subscription_id = "00000000-0000-0000-0000-000000000000"

environment = "prod"

common_tags = {
  Project = "practice-vm"
  Owner   = "devops-team"
}

resource_groups = {
  prod_rg = {
    name     = "rg-practice-prod-centralindia"
    location = "Central India"
    tags = {
      Tier = "platform"
    }
  }
}

virtual_networks = {
  prod_vnet = {
    name          = "vnet-practice-prod-01"
    rg_key        = "prod_rg"
    address_space = ["10.2.0.0/16"]
  }
}

subnets = {
  app_snet = {
    name             = "snet-app-01"
    rg_key           = "prod_rg"
    vnet_key         = "prod_vnet"
    address_prefixes = ["10.2.1.0/24"]
  }
}

virtual_machines = {
  linux_vm_01 = {
    name             = "vm-linux-prod-01"
    rg_key           = "prod_rg"
    subnet_key       = "app_snet"
    vm_size          = "Standard_D2s_v3"
    admin_username   = "azureuser"
    os_disk_type     = "Premium_LRS"
    create_public_ip = false # Best practice: keep false unless public SSH is required
    tags = {
      Role = "app"
    }
  }
}

# Replace before applying. In prod, prefer SSH keys or Azure Key Vault instead of plaintext
# passwords; for local runs, move admin_passwords into a gitignored prod.secret.tfvars file.
admin_passwords = {
  linux_vm_01 = "Replace#Prod2026!"
}
