# Terraform Module: Azure Infrastructure (VNet + NSG + VM + Managed Identity)

This production-grade Terraform module provisions core Azure infrastructure components, including a **Resource Group**, **Virtual Network (VNet)**, **Subnet**, **Network Security Group (NSG)**, **Public IP**, **Network Interface (NIC)**, **Virtual Machine (VM)**, and **Managed Identity**. It follows best practices for security, modularity, and automation.

---

## 📌 Table of Contents

- [Overview](#-overview)
- [Features](#-features)
- [Usage](#-usage)
- [Inputs](#-inputs)
- [Outputs](#-outputs)
- [Requirements](#-requirements)
- [Providers](#-providers)
- [Resources](#-resources)
- [Security & Best Practices](#-security--best-practices)
- [License](#-license)
- [Acknowledgments](#-acknowledgments)

---

## 📝 Overview

This module automates the creation of a secure, production-ready Azure environment:

- **Resource Group** for logical grouping.
- **Virtual Network (VNet)** and **Subnet** for network isolation.
- **Network Security Group (NSG)** with customizable rules.
- **Public IP** and **Network Interface (NIC)** for connectivity.
- **Virtual Machine (VM)** with a **System-Assigned Managed Identity** for secure, passwordless access to Azure services.
- **Role Assignment** to grant the VM's managed identity access to other Azure resources (e.g., Storage, Key Vault).

---

## ✨ Features

- **Production-Ready Structure:** Modular, reusable, and easy to integrate.
- **Managed Identity:** VM is provisioned with a system-assigned managed identity for secure Azure service access.
- **RBAC Integration:** Role assignment for least-privilege access.
- **Tagging:** All resources support custom tags for cost and ownership tracking.
- **Security:** No hardcoded secrets; supports secure password injection and Key Vault integration.
- **Extensible:** Easily add storage, diagnostics, or monitoring.

---

## 🚀 Usage

### Optional: Assign the managed identity access to a storage account
storage_account_id = azurerm_storage_account.example.id



---

## 📥 Inputs

| Name                  | Description                                         | Type     | Default         | Required |
|-----------------------|-----------------------------------------------------|----------|-----------------|----------|
| `resource_group_name` | Name of the resource group                          | string   | n/a             | ✅ Yes   |
| `location`            | Azure region for resources                          | string   | "East US"       | ❌ No    |
| `vnet_cidr`           | CIDR block for the VNet                             | string   | "10.0.0.0/16"   | ❌ No    |
| `subnet_cidr`         | CIDR block for the Subnet                           | string   | "10.0.1.0/24"   | ❌ No    |
| `vm_size`             | Size of the VM                                      | string   | "Standard_B2s"  | ❌ No    |
| `admin_username`      | Admin username for the VM                           | string   | n/a             | ✅ Yes   |
| `admin_password`      | Admin password for the VM                           | string   | n/a             | ✅ Yes   |
| `tags`                | Map of tags to apply to all resources               | map      | `{}`            | ❌ No    |
| `storage_account_id`  | (Optional) Storage Account ID for role assignment   | string   | `null`          | ❌ No    |

> ✅ = Required, ❌ = Optional  
> 💡 **Tip:** Use `terraform.tfvars` or environment variables for secrets like passwords!

---

## 📤 Outputs

| Name         | Description                                   |
|--------------|-----------------------------------------------|
| `vnet_id`    | The ID of the created Virtual Network         |
| `subnet_id`  | The ID of the created Subnet                  |
| `nsg_id`     | The ID of the created Network Security Group  |
| `vm_id`      | The ID of the created Virtual Machine         |
| `public_ip`  | The public IP address of the Virtual Machine  |
| `identity_id`| The principal ID of the VM's managed identity |

---

## ✅ Requirements

| Name      | Version         |
|-----------|-----------------|
| Terraform | >= 1.0          |
| Provider  | `azurerm` >= 3.0|

---

## 🌐 Providers

```
provider "azurerm" {
features {}
}
```


---

## 🛠️ Resources Created

- `azurerm_resource_group`
- `azurerm_virtual_network`
- `azurerm_subnet`
- `azurerm_network_security_group`
- `azurerm_network_interface`
- `azurerm_public_ip`
- `azurerm_linux_virtual_machine` or `azurerm_windows_virtual_machine`
- `azurerm_role_assignment` (for managed identity RBAC)

---

## 🔒 Security & Best Practices

- **Managed Identity:**  
  The VM is provisioned with a system-assigned managed identity, enabling secure, passwordless access to Azure services (e.g., Storage, Key Vault) via Azure AD authentication[12][15].
- **Role Assignment:**  
  The module can automatically assign the `Storage Blob Data Contributor` or other roles to the VM's managed identity for least-privilege access.
- **No Hardcoded Secrets:**  
  Use environment variables, Key Vault, or CI/CD secrets management for sensitive data[26].
- **Tagging:**  
  All resources support custom tags for cost, environment, and ownership tracking.
- **Extensible:**  
  Add diagnostics, monitoring, or additional role assignments as needed.
- **State Security:**  
  Store Terraform state securely (e.g., in Azure Storage with encryption and access controls)[23].
- **CI/CD Integration:**  
  Use automated pipelines for plan/apply, with code review and policy enforcement.

---

## 📄 License

This project is licensed under the **MIT License** – see the [LICENSE](LICENSE) file for details.

---

## 🙌 Acknowledgments

- [Terraform by HashiCorp](https://terraform.io)
- [Azure Provider Docs](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Azure Architecture Center](https://learn.microsoft.com/en-us/azure/architecture/)
- [Terraform Security Best Practices][23]
- [Azure Managed Identities Documentation][15]

---

> **References:**  
> [12]: https://learn.microsoft.com/en-us/azure/developer/terraform/authenticate-to-azure-with-managed-identity-for-azure-services  
> [15]: https://learn.microsoft.com/en-us/entra/identity/managed-identities-azure-resources/overview  
> [23]: https://www.freecodecamp.org/news/terraform-security-best-practices/  
> [26]: https://dev.to/ranjan_devto/building-secure-and-reusable-terraform-modules-for-azure-38cd

