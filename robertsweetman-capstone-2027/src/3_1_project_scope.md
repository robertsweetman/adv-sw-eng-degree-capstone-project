# Project Scope

*[What is your project focus?]*

The core business deliverable is an IaC 'Platform' layer responsible for automated delivery of the following: -

- A new ADO project (Azure DevOps) per service
- Establishes which users are admins of the ADO project
- An Azure cloud subscription per service environment (i.e. ?-dev/tst/prd)
- Azure DevOps service connections per subscription
- A Managed DevOps pool per service environment
  - Changes are scoped to a single environment from a single pipeline
- Terraform CI/CD pipelines are provided ready to use from templates
  - Includes automated configuration checking security tools
- Terraform back-end state file per service environment
  - So application teams can work on application infrastructure safely
- Virtual Network per service environment
  - Created at the Platform level to avoid network issues and conflicts

With this in place an Application Team can be handed a 'ready to use' environment into which they can deliver their service _without_ having to re-invent the same approach.

Each new team not only saves 4 weeks in 'getting started' but also inherits a best practice approach with clear boundaries as to what is and isn't their responsibility to create or manage.

TODO: Note about networking issues previously and now that VNet peering needs to go through the hub and out through the firewall it's subject to networking and security scrutiny where this wasn't necessarily the case before.

<!--
From the project proposal:

[Project Summary > Scope]

This project will provide a consistent, secure internal development platform for the client's application services. The organisation aims to become cloud native, but teams lack a shared approach and repeat decisions about deployment, CI/CD, repositories, naming, permissions and identity. (S1, S3, S16)

[Project Summary > Business Impact]

Reusable scaffolding, Azure DevOps templates, scoped CI/CD pipelines and Terraform modules adapted from existing infrastructure will give teams a secure starting point. Guardrails will cover networking, naming, access, managed identities and security; pipelines will run SonarQube static analysis and Trivy vulnerability scans. (K1, K25, K26, S5, B3)

[NOTE - S14]

The report template's wording takes precedence over the proposal's:

- Report template: "Analyse a business problem to identify the role of digital and technology solutions."
- Proposal: "Research, investigate, and evaluate innovative technologies or approaches in the development of a digital and technology solution."

The template's S14 is the same as S1, so the business problem analysis above is evidence for both. Tag it S1 and S14.
-->

*[How were these focuses agreed upon?]*

<!--
From the project proposal:

[Project Summary > Implementation Plan > Analysis and Business Case]

A stakeholder workshop and user-story mapping will identify requirements; MoSCoW prioritisation targets project set-up within one working day. I will compare build, hire and buy options using capability mapping and a weighted decision matrix with stakeholder-agreed criteria, including security by default and avoiding vendor lock-in, then evaluate the decision method. (S18, K2)
-->

*[How will you measure its success? What are the Key Performance Indicators and success criteria?]*

<!--
From the project proposal:

[Project Summary > Business Impact]

Self-service reuse should reduce set-up time, cost and security risk versus bespoke builds. I will compare set-up effort and time to first deployment before and after adoption. (K1, K25)

[Project Summary > Implementation Plan > Timescales and Success Measures]

Success will be measured by time to first deployment, teams onboarded and security findings resolved. Benchmarks must confirm that no application deploys with a High or Critical vulnerability. A rollout review will capture what worked, why, and recommendations for future projects. (S18, S22)

[Stakeholder Specification > Functional Requirements]

- Apps must not deploy with High or Critical vulnerabilities

[Stakeholder Specification > Non-functional Requirements]

New projects should be able to be stood up within a day of receiving a requirements template.
-->

*[What is out of scope for the project?]*

## Out of Scope

### Manually deployed Azure resources.

There was a discussion about using the 'strangler pattern' (REF: https://learn.microsoft.com/en-us/azure/architecture/patterns/strangler-fig) to slowly absorb legacy resources into IaC but we couldn't accomodate this effort into the time available.
