# Set your Azure Subscription ID here, or export ARM_SUBSCRIPTION_ID in your shell
# subscription_id = "00000000-0000-0000-0000-000000000000"

environment = "qat"

common_tags = {
  Project = "practice-vm"
  Owner   = "devops-team"
}

resource_groups = {
  qat_rg = {
    name     = "rg-practice-qat-centralindia"
    location = "Central India"
    tags = {
      Tier = "platform"
    }
  }
}

virtual_networks = {
  qat_vnet = {
    name          = "vnet-practice-qat-01"
    rg_key        = "qat_rg"
    address_space = ["10.1.0.0/16"]
  }
}

subnets = {
  app_snet = {
    name             = "snet-app-01"
    rg_key           = "qat_rg"
    vnet_key         = "qat_vnet"
    address_prefixes = ["10.1.1.0/24"]
  }
}

virtual_machines = {
  linux_vm_01 = {
    name             = "vm-linux-qat-01"
    rg_key           = "qat_rg"
    subnet_key       = "app_snet"
    vm_size          = "Standard_B2s"
    admin_username   = "azureuser"
    os_disk_type     = "StandardSSD_LRS"
    create_public_ip = false # Best practice: keep false unless public SSH is required
    tags = {
      Role = "app"
    }
  }
}

# Replace before applying. For better security, move admin_passwords into a gitignored
# qat.secret.tfvars file and run: terraform plan -var-file="qat.secret.tfvars"
admin_passwords = {
  linux_vm_01 = "Replace#Qat2026!"
}
