# 🚀 Despliegue de Máquina Virtual Ubuntu en Azure con Terraform

## ¿Qué hace este proyecto?

Este proyecto despliega una infraestructura completa en Azure que incluye una máquina virtual Ubuntu con todas las configuraciones necesarias para acceso remoto mediante usuario y contraseña.

## 📦 Recursos creados

- **Máquina Virtual Linux**: Ubuntu 22.04 LTS con tamaño Standard_F2
- **Red Virtual**: Red privada con rango de direcciones 10.0.0.0/16
- **Subred**: Subred interna con rango 10.0.2.0/24
- **IP Pública**: IP estática SKU Standard para acceso externo a la VM
- **Grupo de Seguridad de Red**: Reglas de firewall que permiten acceso SSH (puerto 22)
- **Interfaz de Red**: Conecta la VM a la red virtual y asocia la IP pública
- **Grupo de Recursos**: Contenedor que organiza todos los recursos

## ✨ Características principales

- **Sistema Operativo**: Ubuntu Server 22.04 LTS
- **Autenticación**: Por contraseña (sin necesidad de claves SSH)
- **Conectividad**: Acceso SSH habilitado desde cualquier IP
- **Almacenamiento**: Disco del SO con almacenamiento estándar LRS
- **Tamaño de VM**: Standard_F2 (2 vCPUs, 4 GB RAM) - ideal para desarrollo y pruebas
- **SKU IP Pública**: Standard (evita limitaciones de IPs básicas)

## ⚙️ Variables configurables

| Variable | Descripción | Valor por defecto | Requerida |
|----------|-------------|-------------------|-----------|
| `resource_group_name` | Nombre del grupo de recursos | `example-resources` | No |
| `location` | Región de Azure donde crear los recursos | `West Europe` | No |
| `admin_username` | Usuario administrador de la VM | - | **Sí** |
| `admin_password` | Contraseña para el usuario administrador | - | **Sí** |
| `allowed_source_cidr` | CIDR autorizado para acceso SSH | `0.0.0.0/0` | No |

## 🔐 Requisitos de contraseña

La contraseña debe cumplir con los requisitos mínimos de Azure:
- Mínimo 6 caracteres
- No puede ser igual al nombre de usuario
- No puede contener palabras comunes como "password", "admin", etc.

**Ejemplos válidos**: `123456`, `abc123`, `MiClave2024`

## 📋 Outputs

El proyecto proporciona la siguiente información después del despliegue:

- **resource_group_name**: Nombre del grupo de recursos creado
- **public_ip_address**: Dirección IP pública de la VM
- **admin_username**: Usuario administrador configurado
- **ssh_connection_command**: Comando completo para conectarse via SSH

## 🚀 Demostración del Despliegue

### Paso 1: Configurar variables
Crear un archivo `terraform.tfvars` con las credenciales:

```hcl
admin_username = "tu_usuario"
admin_password = "tu_contraseña"
```

### Paso 2: Inicialización de Terraform
```bash
terraform init
```

### Paso 3: Planificación del Despliegue
```bash
terraform plan
```

### Paso 4: Aplicación de la Infraestructura
```bash
terraform apply
```

### Paso 5: Obtener información de conexión
```bash
terraform output
```

**Salida esperada:**
```
admin_username = "alejo"
public_ip_address = "51.137.92.31"
resource_group_name = "example-resources"
ssh_connection_command = "ssh alejo@51.137.92.31"
```

### Paso 6: Conexión SSH a la VM
```bash
ssh alejo@51.137.92.31
```

## 📁 Estructura del proyecto

```
├── main.tf                     # Recursos principales (VM, red, IP, etc.)
├── variables.tf               # Definición de variables
├── outputs.tf                 # Valores de salida
├── providers.tf               # Configuración de providers
├── terraform.tfvars.example   # Ejemplo de variables
└── README.md                  # Este archivo
```

## 🛠️ Requisitos

- **Terraform**: >= 1.0
- **Azure CLI**: Instalado y autenticado (`az login`)
- **Suscripción de Azure**: Con permisos para crear recursos

## 🧹 Limpieza

Para eliminar todos los recursos creados:
```bash
terraform destroy
```

## ⚠️ Notas importantes

- La VM utiliza **SKU Standard** para la IP pública para evitar limitaciones de suscripciones gratuitas
- El acceso SSH está habilitado **desde cualquier IP** por defecto
- Los recursos se crean en **West Europe** por defecto
- La contraseña del administrador **no se almacena** en los outputs por seguridad

## Verificación

**Maquina virtual creada en el azure portal**
<img width="1854" height="873" alt="image" src="https://github.com/user-attachments/assets/7ac5cab9-38a0-4bdf-8ba3-eea09551c3df" />

**Conexión SSH a la maquina**

<img width="733" height="772" alt="image" src="https://github.com/user-attachments/assets/0e0dcd1e-e0fe-4798-aa2a-ee3737021eaf" />
