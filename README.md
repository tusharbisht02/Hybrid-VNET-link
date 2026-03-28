# Hybrid VNET Link - Azure Terraform Reference Architecture

## Overview
This project implements a production-grade Azure hybrid networking architecture using Terraform modules and environment separation. It provisions resources at organization-level with a secure, reusable module design.

### Provisioned infrastructure
- Resource Group
- Virtual Network (10.200.0.0/16)
- Subnets:
  - Application subnet
  - GatewaySubnet (required for VPN gateway)
- VPN gateway (Route-based, VpnGw1)
- Public IP for VPN gateway
- Local Network Gateway (on-prem simulation 192.168.1.0/24)
- Site-to-Site VPN connection with shared key
- Network Security Group with DB traffic rules (1433/5432)
- Optional: Private DNS zone + VNet link
- Optional: Container Apps environment

## Structure
- `modules/` - reusable module code
  - `network/`
  - `vpn_gateway/`
  - `security/`
  - `dns/`
  - `containerapps/` (optional)
- `environments/dev`, `environments/staging`, `environments/prod` - tfvars for each environment
- `main.tf`, `variables.tf`, `outputs.tf`, `providers.tf`, `backend.tf` at root

## Backend
Remote state is configured in `backend.tf` with `azurerm` backend. Update the placeholders:

- `resource_group_name` for state
- `storage_account_name` for tfstate container
- `container_name` (e.g., `tfstate`)
- `key` name for workspace state

## Usage
1. Install Terraform v1.5+ and `azurerm` provider.
2. Authenticate with Azure CLI:
   - `az login`
   - `az account set --subscription <id>`
3. Configure backend settings in `backend.tf`.
4. Initialize:
   - `terraform init`
5. Select environment and apply:
   - `terraform workspace new dev  || terraform workspace select dev`
   - `terraform plan -var-file=environments/dev/dev.tfvars`
   - `terraform apply -var-file=environments/dev/dev.tfvars`

## Best practices
- Keep secrets out of git, e.g., reuse Key Vault or environment variables for shared secrets.
- Use separate subscription or management groups for environments in production.
- Enable policy and RBAC guardrails.
- Use `terraform fmt` and `terraform validate` in CI.

## Outputs
- `resource_group_name`
- `vnet_id`
- `vpn_gateway_public_ip`
- `vpn_connection_status`
- `private_dns_zone_id` (if enabled)

## Tags and naming convention
- Prefix + environment in names (e.g., `acme-prod-vnet`)
- Tags include `cost_center`, `environment`, `owner`, `component`, `prefix`
