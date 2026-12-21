module "kind_resource_group" {
  source = "./modules/resource-group"

  name     = "rg-shopsphere-kind"
  location = "eastus2"

  tags = merge(local.common_tags, {
    Role = "Kind-Kubernetes"
  })
}

module "kind_networking" {
  source = "./modules/networking"

  name                = "vnet-shopsphere-kind"
  resource_group_name = module.kind_resource_group.name
  location            = module.kind_resource_group.location

  address_space = ["10.30.0.0/16"]

  subnets = {
    "snet-kind" = {
      address_prefixes = ["10.30.1.0/24"]
    }
  }

  tags = merge(local.common_tags, {
    Role = "Kind-Kubernetes"
  })
}

module "kind_nsg" {
  source = "./modules/nsg"

  name                = "nsg-shopsphere-kind"
  resource_group_name = module.kind_resource_group.name
  location            = module.kind_resource_group.location
  subnet_id           = module.kind_networking.subnet_ids["snet-kind"]

  security_rules = merge({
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
    },
    var.enable_http_ingress ? {
      "Allow-HTTP-Ingress" = {
        priority                   = 1100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "Internet"
        destination_address_prefix = "*"
      }
    } : {},
    var.application_access_cidr != null ? {
      "Allow-HTTPS-Ingress" = {
        priority                   = 1200
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = var.application_access_cidr
        destination_address_prefix = "*"
      }
    } : {},
    var.enable_qa_runner_ssh && var.qa_runner_access_cidr != null ? {
      "Allow-SSH-QA-Runner" = {
        priority                   = 1010
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = var.qa_runner_access_cidr
        destination_address_prefix = "*"
      }
    } : {},
    var.qa_runner_access_cidr != null ? {
      "Allow-HTTPS-QA-Runner" = {
        priority                   = 1210
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = var.qa_runner_access_cidr
        destination_address_prefix = "*"
      }
    } : {}
  )

  tags = merge(local.common_tags, {
    Role = "Kind-Kubernetes"
  })
}

module "kind_vm" {
  source = "./modules/linux-vm"

  name                = "shopsphere-kind-server"
  resource_group_name = module.kind_resource_group.name
  location            = module.kind_resource_group.location

  vm_size        = "Standard_D4as_v7"
  subnet_id      = module.kind_networking.subnet_ids["snet-kind"]
  admin_username = "azureuser"

  ssh_public_key = file(pathexpand("~/.ssh/shopsphere-kind.pub"))

  os_disk_size_gb              = 128
  os_disk_storage_account_type = "StandardSSD_LRS"

  enable_public_ip = true

  tags = merge(local.common_tags, {
    Role       = "Kind-Kubernetes"
    Kubernetes = "Kind"
  })

  depends_on = [module.kind_nsg]
}

resource "azurerm_dev_test_global_vm_shutdown_schedule" "kind" {
  virtual_machine_id = module.kind_vm.vm_id
  location           = module.kind_resource_group.location

  enabled = true

  daily_recurrence_time = "2300"
  timezone              = "Central Standard Time"

  notification_settings {
    enabled = false
  }

  tags = merge(local.common_tags, {
    Role = "Kind-Kubernetes"
  })
}
