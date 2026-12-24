<div align="center">

# Azure Resource Group Module
### Terraform • AzureRM • Reusable Infrastructure Components

[![Terraform](https://img.shields.io/badge/Terraform-IaC-7B42BC?logo=terraform&logoColor=white)](https://developer.hashicorp.com/terraform)
[![AzureRM](https://img.shields.io/badge/AzureRM-Provider-0078D4?logo=microsoftazure&logoColor=white)](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
[![Module](https://img.shields.io/badge/Pattern-Parent%20%2F%20Child-0F766E)](#module-design)

**A focused Terraform module example for consistent Azure Resource Group provisioning.**

</div>

## Overview

This repository demonstrates a small parent/child Terraform module pattern. The child module creates multiple Azure Resource Groups from a map input using `for_each`; the parent module passes the configuration into the child module.

**Intended use case:** standardize resource-group creation and tagging inputs across small Azure environments and reusable infrastructure compositions.

## Module design

```mermaid
flowchart TD
  INPUT[Environment Variables] --> ROOT[Parent Module]
  ROOT --> CHILD[Resource Group Child Module]
  CHILD --> LOOP[for_each over Resource Group Map]
  LOOP --> RG1[Azure Resource Group A]
  LOOP --> RG2[Azure Resource Group B]
  LOOP --> RGN[Azure Resource Group N]
```

## Repository structure

```text
.
├── child_module/
│   └── azurerm_resource_group/
│       ├── main.tf
│       └── variable.tf
├── parent_module/
│   ├── main.tf
│   ├── provider.tf
│   └── variable.tf
├── README.md
└── LICENSE
```

## Input model

The child module expects a map of resource-group definitions. The exact required object attributes are defined in `child_module/azurerm_resource_group/variable.tf`.

Example shape:

```hcl
rg = {
  development = {
    name     = "rg-example-dev"
    location = "centralindia"
  }
  test = {
    name     = "rg-example-test"
    location = "centralindia"
  }
}
```

Use globally unique, organization-approved naming conventions and add common tags such as environment, owner, application and cost center where required by your governance standard.

## Validate locally

Prerequisites: Terraform CLI, AzureRM provider access and Azure authentication for planning against a real subscription.

```bash
cd parent_module
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
terraform plan
```

The backend-free initialization and validation commands do not create Azure resources. A real plan requires the correct provider authentication and subscription context.

## Production engineering backlog

- [ ] Add explicit Terraform and AzureRM provider version constraints.
- [ ] Add descriptions, type constraints and validation rules to all inputs.
- [ ] Add configurable common tags and merge behavior.
- [ ] Add outputs for resource IDs, names and locations.
- [ ] Add module-level examples and automated validation tests.
- [ ] Add CI for fmt, validate, TFLint and Checkov.
- [ ] Add remote state guidance and secure identity setup.
- [ ] Add naming, policy and allowed-region governance.
- [ ] Add a versioned module release process before cross-team consumption.

## Security and operations

- Do not commit credentials, populated tfvars, state files or plan artifacts.
- Use workload identity federation or managed identity for CI authentication.
- Grant only the Azure permissions required to create the target resource groups.
- Review Terraform plans before any apply.
- Keep state in a secured remote backend for team use.

## Project maturity

**Classification:** Foundational Terraform module / learning reference.  
**Not yet evidenced:** module test suite, release versioning, policy integration or production deployment verification.

## Maintainer

[rahulsharma582](https://github.com/rahulsharma582) · Azure Infrastructure · Terraform Modules
