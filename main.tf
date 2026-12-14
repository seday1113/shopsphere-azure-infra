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
