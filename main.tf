module "resource_group" {
  source = "./modules/resource-group"

  name     = "rg-${local.name_prefix}"
  location = var.location
  tags     = local.common_tags
}

module "networking" {
  source = "./modules/networking"

  name                = "vnet-${local.name_prefix}"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location

  address_space = ["10.20.0.0/16"]

  subnets = {
    "snet-aks-shared" = {
      address_prefixes = ["10.20.2.0/24"]
    }
  }

  tags = local.common_tags
}

module "nsg" {
  source = "./modules/nsg"

  name                = "nsg-${local.name_prefix}"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  subnet_id           = module.networking.subnet_ids["snet-aks-shared"]

  security_rules = {}

  tags = local.common_tags
}

module "acr" {
  source = "./modules/acr"

  name                = "acrshopsphereshared2612"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location

  sku           = "Basic"
  admin_enabled = false

  tags = local.common_tags
}

module "managed_identity" {
  source = "./modules/managed-identity"

  name                = "id-${local.name_prefix}"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location

  tags = local.common_tags
}

data "azurerm_client_config" "current" {}

module "key_vault" {
  source = "./modules/key-vault"

  name                = "kv-shopsphere-shared2612"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  tenant_id           = data.azurerm_client_config.current.tenant_id

  sku_name                   = "standard"
  soft_delete_retention_days = 7
  purge_protection_enabled   = false

  tags = local.common_tags
}
