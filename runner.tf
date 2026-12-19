module "runner_resource_group" {
  source = "./modules/resource-group"

  name     = "rg-shopsphere-runner"
  location = "eastus"

  tags = merge(local.common_tags, {
    Role = "GitHub-Actions-Runner"
  })
}

module "runner_networking" {
  source = "./modules/networking"

  name                = "vnet-shopsphere-runner"
  resource_group_name = module.runner_resource_group.name
  location            = module.runner_resource_group.location

  address_space = ["10.40.0.0/16"]

  subnets = {
    "snet-runner" = {
      address_prefixes = ["10.40.1.0/24"]
    }
  }

  tags = merge(local.common_tags, {
    Role = "GitHub-Actions-Runner"
  })
}

module "runner_nsg" {
  source = "./modules/nsg"

  name                = "nsg-shopsphere-runner"
  resource_group_name = module.runner_resource_group.name
  location            = module.runner_resource_group.location
  subnet_id           = module.runner_networking.subnet_ids["snet-runner"]

  security_rules = {
    "Allow-SSH-Management" = {
      priority                   = 1000
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = var.management_ssh_cidr
      destination_address_prefix = "*"
    }

    "Deny-Other-SSH" = {
      priority                   = 1100
      direction                  = "Inbound"
      access                     = "Deny"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  }

  tags = merge(local.common_tags, {
    Role = "GitHub-Actions-Runner"
  })
}

module "runner_vm" {
  source = "./modules/linux-vm"

  name                = "shopsphere-runner"
  resource_group_name = module.runner_resource_group.name
  location            = module.runner_resource_group.location

  vm_size        = "Standard_D2as_v7"
  subnet_id      = module.runner_networking.subnet_ids["snet-runner"]
  admin_username = "azureuser"

  ssh_public_key = file(pathexpand("~/.ssh/shopsphere-runner.pub"))

  os_disk_size_gb              = 64
  os_disk_storage_account_type = "StandardSSD_LRS"

  enable_public_ip = true

  tags = merge(local.common_tags, {
    Role     = "GitHub-Actions-Runner"
    Platform = "CI-CD"
  })

  depends_on = [module.runner_nsg]
}

resource "azurerm_dev_test_global_vm_shutdown_schedule" "runner" {
  virtual_machine_id = module.runner_vm.vm_id
  location           = module.runner_resource_group.location

  enabled = true

  daily_recurrence_time = "2300"
  timezone              = "Central Standard Time"

  notification_settings {
    enabled = false
  }

  tags = merge(local.common_tags, {
    Role = "GitHub-Actions-Runner"
  })
}

output "runner_vm_public_ip" {
  description = "Public IP address of GitHub Actions Runner VM"
  value       = module.runner_vm.public_ip_address
}

output "runner_vm_private_ip" {
  description = "Private IP address of GitHub Actions Runner VM"
  value       = module.runner_vm.private_ip_address
}

output "runner_vm_name" {
  description = "GitHub Actions Runner VM name"
  value       = module.runner_vm.vm_name
}
