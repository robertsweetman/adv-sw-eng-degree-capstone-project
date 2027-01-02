# Testing

*[Explain how your code was tested - mention unit, integration and end-to-end testing]*

Terraform code has a test framework via `terraform test` (REF: https://developer.hashicorp.com/terraform/language/tests) from which unit tests run to ensure new resources are created with the right settings.

```hcl
# locals/tests/address_plan.tftest.hcl
run "address_plan_is_valid" {
  command = plan

  assert {
    condition     = length(local.network_errors) == 0
    error_message = "Address plan errors: ${join(", ", local.network_errors)}"
  }

  assert {
    condition     = output.application_networks["ais-dev"].vnet_name == "vnet-uks-dev-ais-01"
    error_message = "Spoke VNet name doesn't follow the naming convention"
  }
}
```

Figure : offline test to check naming based on the incoming locals.tf file examples s

There's also a lot of static checking going on via `terraform fmt`, `terraform validate`, `TFLint`, `Trivy` and `Checkov` which look for security miss-configurations.

Integration tests are really what a `terraform plan` outputs which are all reviewed before approval in the pre-deployment stage. (TODO: add a plan output here)

![Terraform Plan output](images/tfplan_output.png)
Figure: Plan output shows resources is changing as an additional tag is added

The end-to-end test is really making sure that, once the Iac pipeline has run, the application team can access the Azure DevOps project and run a terraform plan without having to make any further changes. This proves their own internal development platform instance is working.

Terraform doesn't have coverage reports.

<!-- TODO: Implemet unit tests in the code add coverage report here -->

<!--
From the project proposal:

[Project Summary > Implementation Plan > Delivery and Technical Implementation]

Architecture diagrams, Terraform state and plan diffs, scan reports and pipeline logs will inform changes. I will document decisions in Architecture Decision Records and pull requests, validate updated diagrams and Terraform module tests, and apply reviews and branch policies throughout. Performance and security benchmarks will verify requirements. (K27, S19, S18)
-->

*[Describe the testing framework used]*

*[Did you use any performance testing or security testing tools?]*

<!--
From the project proposal:

[Project Summary > Business Impact]

Reusable scaffolding, Azure DevOps templates, scoped CI/CD pipelines and Terraform modules adapted from existing infrastructure will give teams a secure starting point. Guardrails will cover networking, naming, access, managed identities and security; pipelines will run SonarQube static analysis and Trivy vulnerability scans. (K1, K25, K26, S5, B3)

[Project Summary > Implementation Plan > Timescales and Success Measures]

Success will be measured by time to first deployment, teams onboarded and security findings resolved. Benchmarks must confirm that no application deploys with a High or Critical vulnerability. A rollout review will capture what worked, why, and recommendations for future projects. (S18, S22)

[Stakeholder Specification > Functional Requirements]

- Apps must not deploy with High or Critical vulnerabilities
-->

*[Add code snippets of your tests and coverage reports]*
