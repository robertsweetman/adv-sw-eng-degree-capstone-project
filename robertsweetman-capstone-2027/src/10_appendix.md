# Appendix

<!--
Appendices don't count towards the word count.

Give each example a short fixed ID so links keep working if the title changes:

### Code 1 - Terraform module {#code-1}

Then link to it from the report:

See [Code 1](./10_appendix.md#code-1).
-->

## Code Examples

3_4_research_and_findings VNET conceptual ranges

```terraform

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

## Glossary

ADO - Azure DevOps (link?)
IaC - Infrastructure as Code (Definition?)
