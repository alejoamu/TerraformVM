# 🚀 Despliegue modular de Ubuntu VM en Azure con Terraform

## ¿Qué hace este proyecto?

Infraestructura modular en Azure para desplegar una Máquina Virtual Ubuntu 22.04 LTS, junto con red virtual, subred, NSG y recursos de red asociados. El código está organizado en módulos reutilizables (`resource_group`, `network`, `compute`) para facilitar mantenibilidad, escalabilidad y buenas prácticas.

## Arquitectura y módulos

- **modules/resource_group**: Crea el `Resource Group` base.
- **modules/network**: Crea `Virtual Network`, `Subnet`, `Network Security Group` y su asociación a la subred. Expone `subnet_id`.
- **modules/compute**: Crea `Public IP`, `Network Interface` y la `Linux Virtual Machine`.

Recursos principales creados:
- VM Linux Ubuntu 22.04 LTS (tamaño por defecto `Standard_F2`).
- VNet `10.0.0.0/16`, Subnet `10.0.2.0/24`.
- NSG con regla SSH (22/TCP) parametrizable por CIDR.
- IP pública SKU Standard, NIC asociada a la Subnet y a la IP.

## Estructura del repositorio

```
├── main.tf                     # Invoca módulos y define locals/tags
├── variables.tf                # Variables de entrada al root module
├── outputs.tf                  # Outputs del root (compuestos de módulos)
├── providers.tf                # Provider azurerm y versiones
├── modules/
Azure VM Terraform Project

Pablo Fernando Pineda P. - A00395831

This project provides a modular Terraform configuration for deploying Linux virtual machines on Microsoft Azure. The project follows DevOps best practices with a modular architecture, environment-specific configurations, and enhanced security.

🏗️ Architecture
The project is organized into reusable modules:

- `modules/resource_group/` - Azure Resource Group management
- `modules/network/` - Virtual Network, Subnet, NSG, and Public IP
- `modules/compute/` - Virtual Machine and Network Interface

📁 Project Structure
```
vm-terraform/
├── main.tf                     # Main entry point. Loads modules and connects global variables.
├── variables.tf                # Declares global input variables for the root module and environments.
├── outputs.tf                  # Declares global output values (VM IP, resource names, etc.).
├── .gitignore                  # Specifies files and folders to exclude from version control.
├── README.md                   # Main documentation and usage guide for the project.
├── versions.tf                 # Specifies required Terraform and provider versions for reproducibility.
├── modules/                    # Contains reusable infrastructure modules.
│   ├── resource-group/         # Module for creating and managing Azure Resource Groups.
│   │   ├── main.tf             # Resource definitions for the resource group.
│   │   ├── variables.tf        # Input variables required by the resource group module.
│   │   ├── outputs.tf          # Output values from the resource group module.
│   ├── network/                # Module for networking components (VNet, Subnet, NSG, Public IP).
│   │   ├── main.tf             # Resource definitions for networking and security.
│   │   ├── variables.tf        # Input variables for networking configuration.
│   │   ├── outputs.tf          # Output values from the networking module.
│   └── compute/                # Module for virtual machine and network interface resources.
│       ├── main.tf             # Resource definitions for VM and NIC.
│       ├── variables.tf        # Input variables for VM configuration (user, password, size, image, etc.).
│       ├── outputs.tf          # Output values from the compute module (VM ID, IP, SSH keys).
└── environments/               # Environment-specific configuration directories.
	├── dev/                    # Development environment configuration.
	│   ├── terraform.tfvars    # Concrete variable values for development deployments.
	├── staging/                # Staging/test environment configuration.
	│   ├── terraform.tfvars    # Concrete variable values for staging deployments.
	└── prod/                   # Production environment configuration.
		├── terraform.tfvars    # Concrete variable values for production deployments.
```

🚀 Quick Start

Initialize Terraform

```bash
terraform init
```

Plan the deployment

```bash
terraform plan -var-file="environments/dev/terraform.tfvars"
```

Apply the deployment

```bash
terraform apply -var-file="environments/dev/terraform.tfvars"
```

Check that it has worked correctly

4.1 Verify in Azure Portal

Open the Azure Portal and navigate to the Resource Group you used (`example-resources`). Verify the Virtual Network, Public IP and Virtual Machine are present and in `Running` state.

![alt text](<Imagen de WhatsApp 2025-10-12 a las 12.50.56_0b5dc6f0.jpg>)


![alt text](image.png)


4.2 Connect to the VM

```bash
ssh <admin_username>@<public_ip_address>
```

![alt text](<Imagen de WhatsApp 2025-10-12 a las 12.42.50_91603c20.jpg>)

(Optional) Destroy the deployment

```bash
terraform destroy -var-file="environments/dev/terraform.tfvars"
```

Notes
- Use `terraform.tfvars` files inside `environments/` to keep environment config separate and not committed with secrets.
- Keep `terraform.tfstate` local or configure a remote backend for team collaboration (Azure Storage Account backend).

If you want, I can also add example `environments/dev/terraform.tfvars` and `versions.tf` to the repo.
- Formateo: `terraform fmt`
