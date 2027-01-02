# Design

*[Add a sequence diagram showing key flows between parts of the system to help the assessor understand what the system does]*

## Service request flow

<!-- create a mermaid diagram illustrating the flows from receiving a request for a new set of environments and an ADO project, including what terraform files need updating and what pipelines run when -->

```mermaid
sequenceDiagram
    autonumber
    actor Req as Requester (app team)
    actor PE as Platform engineer
    participant Repo as az-platform-core-sub-iac
    participant PD as platform-deploy.yml
    participant AD as applications-deploy.yml
    participant Az as Azure and ADO
    participant App as Application repo
    participant Hub as az-core-hub-iac

    Req->>PE: Subscription request form

    Note over PE,Az: New ADO project and repository
    PE->>Repo: PR: locals/projects-platform.tf, locals/repos-platform.tf<br/>(locals/main.tf only if a new management group is needed)
    Repo->>PD: Merge, then run manually
    PD->>PD: Validate: init, validate, plan
    PD->>Az: Deploy: approval (platform-core), then apply
    Az-->>PD: ADO project, repository, branch policies, management group

    Note over PE,Az: New environments
    PE->>Repo: PR: locals/subscription-applications.tf<br/>and regenerated subscriptions.generated.tf
    Repo->>AD: Merge, then run manually (runScaffold, scaffoldSubKey)
    AD->>Az: Validate: generate, init, validate,<br/>create missing subscriptions, plan
    AD->>AD: Security scan: Trivy
    AD->>Az: Deploy: approval (platform-applications), then apply
    Az-->>AD: Identities, state storage, OIDC service connections,<br/>spoke VNets, Managed DevOps Pools
    AD->>App: Scaffold: auto-completing PR with backend.tf,<br/>providers.tf, main.tf and pipelines

    Note over Hub,Az: Network connection (SDWAN team)
    Hub->>Repo: Read spoke_networks output
    Hub->>Az: Hub connection, DNS servers, firewall rules

    Note over Req,App: Team starts building
    Req->>App: PR: validation pipeline runs init, validate, plan
    App->>Az: Merge to main: fmt, TFLint, Checkov, plan,<br/>approval, then apply
```

Figure: 

## Code patterns

The whole repo is basically a **factory pattern** that takes a single input and delivers a range of resources all based on templates.

Terraform uses 'modules' (REF: https://developer.hashicorp.com/terraform/language/modules) which can be thought of as libraries or functions in other languages. This ensures infrastructure resources are created in the same way.

Microsoft also publish `Azure Verified Modules` (REF: https://azure.github.io/Azure-Verified-Modules/) with the goal of setting the standards for what a good Infrastructure-as-Code module looks like. We've encouraged developers to use there where appropriate, rather than re-inventing their own wheel.

<!--
From the project proposal:

[Project Summary > Implementation Plan > Delivery and Technical Implementation]

I will compare the design and evaluation methods with alternatives documented in Research Needs. The innovation is ephemeral self-hosted Azure DevOps runners using OpenID Connect federation, evaluated against fixed runners and stored secrets for security, provisioning time, cost and complexity. (K18, S14)

Architecture diagrams, Terraform state and plan diffs, scan reports and pipeline logs will inform changes. I will document decisions in Architecture Decision Records and pull requests, validate updated diagrams and Terraform module tests, and apply reviews and branch policies throughout. Performance and security benchmarks will verify requirements. (K27, S19, S18)

[Research Needs > Solution proposal tools and approaches (K5)]

- C4 architecture diagrams in draw.io
- Well-Architected Framework assessments
- Architecture Decision Records (ADRs)
- `terraform plan` outputs from a proof-of-concept
- Azure Pricing Calculator for running-cost estimates (K4)

[NOTE - S14]

The S14 tag above uses the proposal's wording. The report template's wording takes precedence:

- Report template: "Analyse a business problem to identify the role of digital and technology solutions."
- Proposal: "Research, investigate, and evaluate innovative technologies or approaches in the development of a digital and technology solution."

Don't rely on this extract for S14. Evidence S14 through the business problem analysis in Introduction, Project Scope, and Planning and Analysis.
-->

*[Explain any [design patterns](https://medium.com/educative/the-7-most-important-software-design-patterns-d60e546afb0e) that were followed]*

<!--
From the project proposal:

[Project Summary > Business Impact]

Reusable scaffolding, Azure DevOps templates, scoped CI/CD pipelines and Terraform modules adapted from existing infrastructure will give teams a secure starting point. Guardrails will cover networking, naming, access, managed identities and security; pipelines will run SonarQube static analysis and Trivy vulnerability scans. (K1, K25, K26, S5, B3)
-->

*[Add wireframes for User Interfaces]*

*[For UIs - how did you ensure this design did not exclude users with disabilities (met [accessibility standards](https://www.w3.org/WAI/videos/standards-and-benefits/))?]*
