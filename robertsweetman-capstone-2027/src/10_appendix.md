# Appendix

<!--
Appendices don't count towards the word count.

Give each example a short fixed ID so links keep working if the title changes:

### Code 1 - Terraform module {#code-1}

Then link to it from the report:

See [Code 1](./10_appendix.md#code-1).
-->

## Code Examples

### Code 1 - VNet environment conceptual address ranges {#code-1}

Supports [VNet Management](./3_4_research_and_findings.md#vnet-management).

```hcl

  # address_ranges: the supernet(s) spokes are allocated from these ranges
  network_environments = {
    uks-dev = {
      description    = "UK South Development"
      hub            = "uks"
      location_short = "uks"
      naming_env     = "dev"
      ip_group       = "ipg-uks-dev"
      address_ranges = ["10.50.0.0/16"]
    }
    uks-tst = {
      description    = "UK South Test"
      hub            = "uks"
      location_short = "uks"
      naming_env     = "tst"
      ip_group       = "ipg-uks-tst"
      address_ranges = ["10.60.0.0/16"]
    }
    uks-prd = {
      description    = "UK South Production"
      hub            = "uks"
      location_short = "uks"
      naming_env     = "prd"
      ip_group       = "ipg-uks-prd"
      address_ranges = ["10.70.0.0/16"]
    }
    ukw-dr = {
      description    = "UK West DR (production)"
      hub            = "ukw"
      location_short = "ukw"
      naming_env     = "dr"
      ip_group       = "ipg-ukw-dr"
      address_ranges = ["10.80.0.0/16"]
    }
  }
```

### Code 2 - VNet guardrails {#code-2}

Supports [VNet Management](./3_4_research_and_findings.md#vnet-management).

```hcl

locals {
  # Terraform has no CIDR containment function, so every CIDR is converted to
  # an integer [first, last] range and compared numerically (IPv4 only).
  _cidr_first = {
    for c in local._all_cidrs : c =>
    sum([for i, octet in split(".", cidrhost(c, 0)) : tonumber(octet) * pow(256, 3 - i)])
  }

  _cidr_last = {
    for c in local._all_cidrs : c =>
    local._cidr_first[c] + pow(2, 32 - tonumber(split("/", c)[1])) - 1
  }

  # Only enforced once address_ranges are filled in for the environment.
  _network_outside_environment = [
    for c in local._spoke_cidrs :
    "${c.spoke} address space ${c.cidr} is outside the address ranges of environment ${local.application_networks[c.spoke].environment}"
    if length(local.network_environments[local.application_networks[c.spoke].environment].address_ranges) > 0 &&
    !anytrue([
      for r in local.network_environments[local.application_networks[c.spoke].environment].address_ranges :
      local._cidr_first[r] <= local._cidr_first[c.cidr] && local._cidr_last[c.cidr] <= local._cidr_last[r]
    ])
  ]

  network_errors = concat(
    ...
    local._network_outside_environment,
    ...
  )
}

output "application_networks" {
  value = local.application_networks

  precondition {
    condition     = length(local.network_errors) == 0
    error_message = "Address plan errors:\n${join("\n", local.network_errors)}"
  }
}
```

This converts each CIDR into a numeric range, flags any spokes not fully inside it's environment's range and fails the plan stage if anything is flagged.

## Glossary

ADO - Azure DevOps (link?)
IaC - Infrastructure as Code (Definition?)
PE  - Private Endpoint
