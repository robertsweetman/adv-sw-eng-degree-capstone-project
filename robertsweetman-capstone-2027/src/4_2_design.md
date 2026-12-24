# Design

*[Add a sequence diagram showing key flows between parts of the system to help the assessor understand what the system does]*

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
