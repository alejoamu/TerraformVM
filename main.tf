locals {
  project     = "linuxvm"
  environment = "dev"
  # original prefix-based names were creating resources like "linuxvm-dev-vnet" etc.
  # Use the existing resource names in Azure to avoid destructive replacements.
  name_prefix = "${local.project}-${local.environment}"

  vnet_name   = "LinuxVm"                 # existing VNet name in Azure
  subnet_name = "internal"                # existing subnet name
  nsg_name    = "${local.name_prefix}-nsg" # NSG will be created if missing
  public_ip_name = "example-public-ip"    # existing public IP
  nic_name       = "example-nic"          # existing NIC
  vm_name        = "ubuntu-vm"            # existing VM

  tags = {
    project     = local.project
    environment = local.environment
    managed-by  = "terraform"
  }
}

module "resource_group" {
  source              = "./modules/resource_group"
  resource_group_name = var.resource_group_name
  location            = var.location
}

module "network" {
  source              = "./modules/network"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  vnet_name           = local.vnet_name
  vnet_address_space  = ["10.0.0.0/16"]
  subnet_name         = local.subnet_name
  subnet_cidr         = "10.0.2.0/24"
  nsg_name            = local.nsg_name
  allowed_source_cidr = var.allowed_source_cidr
  tags                = local.tags
}

module "compute" {
  source                          = "./modules/compute"
  resource_group_name             = module.resource_group.name
  location                        = module.resource_group.location
  subnet_id                       = module.network.subnet_id
  public_ip_name                  = local.public_ip_name
  nic_name                        = local.nic_name
  vm_name                         = local.vm_name
  vm_size                         = "Standard_F2"
  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false
  os_disk_storage_account_type    = "Standard_LRS"
  tags                            = local.tags
}