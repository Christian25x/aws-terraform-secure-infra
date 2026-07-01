# AWS Secure Web Infrastructure using Terraform 🚀☁️

Este repositorio contiene el código de **Infraestructura como Código (IaC)** para desplegar de forma automatizada y segura un servidor web en Amazon Web Services (AWS) utilizando **Terraform**.

El diseño está alineado con las mejores prácticas del *AWS Well-Architected Framework*, aplicando controles estrictos de ciberseguridad a nivel de red y aprovisionamiento.

## 🛠️ Componentes de la Arquitectura

- **Provider:** Configurado para AWS en la región altamente disponible `us-east-1`.
- **Seguridad perimetral (Stateful Firewall):** Implementación de un `aws_security_group` bajo el principio de mínimo privilegio, restringiendo el tráfico entrante (`Ingress`) exclusivamente al puerto estándar HTTP (80) y permitiendo tráfico saliente controlado (`Egress`).
- **Capa de Cómputo (Hardening):** Instancia EC2 (`t2.micro` sujeta a capa gratuita) basada en *Amazon Linux 2023*, garantizando parches de seguridad actualizados.
- **Bootstrapping (User Data):** Script automatizado en Bash para el aprovisionamiento automático, actualización de paquetes críticos (`dnf update`) e instalación del servidor web Apache de manera inmutable.

## 🚀 Instrucciones de Despliegue

Para replicar esta infraestructura en un entorno de pruebas, se deben seguir los siguientes comandos en la terminal de Terraform:

```bash
# 1. Inicializar el directorio y descargar los providers oficiales de AWS
terraform init

# 2. Generar y revisar la ejecución del plan de infraestructura (Dry-run)
terraform plan

# 3. Aplicar los cambios y desplegar los recursos en la nube de AWS
terraform apply