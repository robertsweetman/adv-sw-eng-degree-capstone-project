# Deployment

*[Explain how your code was pushed live/to a test environment]*

Using the Azure DevOps Service Connection which relied on the User Assigned Managed Identity, each environment (subscription) got it's own scoped deployment pipeline using Terraform.

Terraform is Hashicorp's declarative language (REF: link to Terraform) a domain specific language for IaC. 

## Continuous Integration

Terraform pipelines have several ways to check what's being proposed: -

- Trivy, security checking and miss-configuration versus best practice (REF: link to Trivy here)
- TFLint, linter for terraform code and style (formatting checks)
- Terraform.Test, runs tests using mocks to check output is correct without actual deployment
- Terraform Plan, produces a human readable plan of what's about to happen at the 'apply' stage.

Terraform Plan output's a view of what resources will be changed (and how), whether any of them will be deleted or provides a list of new resources with their configuration.

## Continuous Deployment

The 'deployment' part of a Terraform pipeline creates a plan for review, has an environmental 'stage gate' in ADO to prevent deploying un-reviewed changes into the Azure subscription and a final 'apply' stage - the Deployment part.

The 'deployment' stage is at the end of the CI/CD chain and cannot be reached if the security checking (Trivy) stage of the pipeline returns a High or Critical miss-configuration issue.


<!--
From the project proposal:

[Project Summary > Implementation Plan > Timescales and Success Measures]

The project will take ten weeks: two for research, options appraisal and sign-off; six for implementation in Scrum sprints; and two for rollout, feedback and lessons learned. (K15)
-->

*[Were any CI/CD processes used?]*

<!--
From the project proposal:

[Project Summary > Business Impact]

Reusable scaffolding, Azure DevOps templates, scoped CI/CD pipelines and Terraform modules adapted from existing infrastructure will give teams a secure starting point. Guardrails will cover networking, naming, access, managed identities and security; pipelines will run SonarQube static analysis and Trivy vulnerability scans. (K1, K25, K26, S5, B3)

[Project Summary > Implementation Plan > Delivery and Technical Implementation]

I will compare the design and evaluation methods with alternatives documented in Research Needs. The innovation is ephemeral self-hosted Azure DevOps runners using OpenID Connect federation, evaluated against fixed runners and stored secrets for security, provisioning time, cost and complexity. (K18, S14)

[Stakeholder Specification > Functional Requirements]

- Apps must not deploy with High or Critical vulnerabilities

[NOTE - S14]

The S14 tag above uses the proposal's wording. The report template's wording takes precedence:

- Report template: "Analyse a business problem to identify the role of digital and technology solutions."
- Proposal: "Research, investigate, and evaluate innovative technologies or approaches in the development of a digital and technology solution."

Don't rely on this extract for S14. Evidence S14 through the business problem analysis in Introduction, Project Scope, and Planning and Analysis.
-->
