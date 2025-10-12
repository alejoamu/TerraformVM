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
│   ├── resource_group/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── network/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── compute/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── terraform.tfvars.example    # Ejemplo de variables
└── README.md                   # Documentación
```

## Prerrequisitos

- Terraform >= 1.0
- Azure CLI (`az login` con la suscripción correcta)
- Permisos para crear recursos en Azure

## Variables (root)

| Variable | Descripción | Default | Requerida |
|----------|-------------|---------|-----------|
| `resource_group_name` | Nombre del Resource Group | `example-resources` | No |
| `location` | Región de Azure | `West Europe` | No |
| `admin_username` | Usuario admin de la VM | - | Sí |
| `admin_password` | Contraseña admin (si usas password) | - | Sí/No según autenticación |
| `allowed_source_cidr` | CIDR que puede acceder por SSH | `0.0.0.0/0` | No |

Nota: puedes cambiar a autenticación por claves SSH estableciendo `disable_password_authentication = true` en `module.compute` y proveyendo una clave pública (extensión no incluida por defecto).

## Cómo usar

1) Clonar e inicializar
```bash
terraform init
```

2) Configurar variables
Crear `terraform.tfvars` basado en `terraform.tfvars.example`:
```hcl
admin_username      = "tu_usuario"
admin_password      = "tu_contraseña_segura" # O usa SSH keys y elimina esta línea
resource_group_name = "rg-linuxvm-dev"
location            = "West Europe"
allowed_source_cidr = "X.X.X.X/32" # tu IP pública
```

3) Revisar el plan
```bash
terraform plan
```

4) Aplicar
```bash
terraform apply
```

5) Obtener outputs
```bash
terraform output
```

Ejemplo de salida:
```
admin_username = "alejo"
public_ip_address = "51.137.92.31"
resource_group_name = "rg-linuxvm-dev"
ssh_connection_command = "ssh alejo@51.137.92.31"
```

6) Conectarse por SSH
```bash
ssh <admin_username>@<public_ip_address>
```

## Funcionamiento interno (resumen)

- `main.tf` define `locals` de nombres (`<project>-<env>-*`) y `tags` estándar, invoca los módulos en orden lógico: primero `resource_group`, luego `network` y finalmente `compute` (que consume `subnet_id`).
- Los NSG se asocian a la Subnet (mejor práctica) y la regla SSH permite tráfico desde `allowed_source_cidr`.
- La VM se crea con Ubuntu 22.04 LTS, disco OS tipo `Standard_LRS` y tamaño `Standard_F2` por defecto.

## Comandos útiles

- Formateo: `terraform fmt`
- Validación: `terraform validate`
- Plan: `terraform plan -out=tfplan`
- Aplicar: `terraform apply tfplan` (o `terraform apply`)
- Mostrar estado: `terraform state list`
- Outputs: `terraform output -json`
- Destruir: `terraform destroy`

## Buenas prácticas y opciones avanzadas

- Seguridad SSH: Evita `0.0.0.0/0`. Usa tu IP (`/32`) o Azure Bastion (y elimina la IP pública de la VM).
- Autenticación: Preferible `disable_password_authentication = true` con claves SSH.
- Etiquetado: Usa `locals.tags` para `env`, `project`, `owner`, `managed-by` en todos los recursos.
- Backend remoto: Configura `terraform { backend "azurerm" { ... } }` para almacenar el estado en Azure Storage con locking.
- Múltiples entornos: Usa `terraform workspaces` o carpetas `env/` con `*.tfvars` por ambiente.
- Escaneo: Integra `tflint`, `tfsec`/`checkov` y `terraform validate` en CI.
- Key Vault: Almacena secretos y consúmelos con `data "azurerm_key_vault_secret"`.

## Solución de problemas

- Error de autenticación Azure: ejecuta `az login` y valida la suscripción con `az account show`.
- Conflictos de nombres: ajusta `locals.name_prefix` en `main.tf`.
- Regiones no disponibles: cambia `location` en `terraform.tfvars`.
- SSH no conecta: verifica que `allowed_source_cidr` incluya tu IP y que la IP pública esté asignada.

## Limpieza

Para eliminar la infraestructura:
```bash
terraform destroy
```

## Notas

- La contraseña del administrador no se expone en outputs (variable marcada como `sensitive`).
- La IP pública es SKU Standard. En producción, se recomienda usar Bastion o jumpbox y remover IP pública directa en la VM.
