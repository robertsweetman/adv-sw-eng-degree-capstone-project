# Research and Findings

*[Include any further research and findings that you use to support the project goals]*

## Azure DevOps Integration

ADO pipelines can be run in multiple ways (REF: https://prcode.co.uk/2026/02/11/choosing-azure-devops-agents/): -

**Microsoft-hosted agents** couldn't be granted persistent network access to Azure keyvault so in order to pull secrets from these the pipeline _very briefly_ disabled individual keyvault's firewalls via the az command line, read the values and re-enabled it.

In another project a **self hosted runner** had been created inside the subscriptions VNet/subnect but the VM wasn't being patched or updated. It was also only accessible via a bastion host (REF: what is bastion) incurring an additional (REF: cost) per month just to get on one machine

**Managed DevOps pools** (REF: https://learn.microsoft.com/en-us/azure/devops/managed-devops-pools/overview?view=azure-devops#benefits) were added to the Platform IaC because these can be included in a subnet, given access to keyvaults via private endpoints and they're ephemeral so don't need managing or purchasing of minutes to run them.

Imortantly these also use Workload Identity Federation (WIF) not service connections for authentication so we wouldn't have the overhead of managing service principals & their certificates, futher increasing security.

Managed DevOps pools were chosen as the most secure, flexible option with the least management overhead.

## VNet Management

An issue occurred earlier in the discovery phase where an application owner requested some VNet's be created manually in Azure for a project. Unfortunately these IP ranges conflicted with legacy 'on-prem' VM's so network traffic wasn't getting routed to the correct destination.

To avoid this in future all IaC ownership of VNet ranges was rolled into the 'Platform' layer so that each subscription picked from a large conceptual 'dev/tst/prd/dr' IP range that was pre-selected by the networking team.

Terraform validation was added so that VNets can't be created in code outside these allowed ranges.

## Issues with Private Endpoint Resolution

At the initial stage of the overall client engagement Private Endpoints (PE's) used to connect securely to resources in Azure didn't work properly. We discovered this was because the client was using a Custom DNS approach combining Azure DNS with "on-prem" DNS servers that din't have the necessary forwarders to allow private endpoints for certain resources to resolve... A Change Request was raised to add the necessary conditional forwarders to the domain controllers which fixed this problem. 

## Application Security groups all manually created

This is a huge issue for any sort of disaster recovery because while resources could be stood up easily from IaC being re-deployed each apps permission structure has previously been created "as needed" by hand.

It took a while to discover a way to extend the service connection's (deployers) managed identity permission to create security groups without giving it overly broad scope permissions like `Application.ReadWrite.All`.

By granting permissions only to the apps the deployer managed identity is owner of in a particular subscription it can't be used to make changes "horizontally" over applications elsewhere in the Azure tenant.

<!--
From the project proposal:

[Project Summary > Implementation Plan > Delivery and Technical Implementation]

I will compare the design and evaluation methods with alternatives documented in Research Needs. The innovation is ephemeral self-hosted Azure DevOps runners using OpenID Connect federation, evaluated against fixed runners and stored secrets for security, provisioning time, cost and complexity. (K18, S14)

[Research Needs > Research topics]

- Microsoft's Well-Architected Framework and Cloud Adoption Framework, as the primary guides for implementation
- Azure landing zones and shared responsibility boundaries
- Terraform state management and module design
- Layered security, least privilege and anything else that improves the solution's overall security posture
- Ephemeral self-hosted runners and OpenID Connect federated credentials for CI/CD (S14)

[Research Needs > Comparing alternatives (K18)]

I will compare the chosen platform design with alternatives such as Azure Verified Modules, Bicep and per-team bespoke builds, using the weighted decision matrix agreed with stakeholders.

[Research Needs > Research methods (K18)]

- **Review of vendor documentation and industry literature**, for breadth and established good practice
- **Developer interviews**, to ground requirements in real user needs
- **Proof-of-concept benchmarks**, where the documentary evidence is inconclusive

I chose this mix rather than relying on a single source to reduce bias. I will evaluate how well each method worked in the final report.

[NOTE - S14]

The S14 tag above uses the proposal's wording. The report template's wording takes precedence:

- Report template: "Analyse a business problem to identify the role of digital and technology solutions."
- Proposal: "Research, investigate, and evaluate innovative technologies or approaches in the development of a digital and technology solution."

Don't rely on this extract for S14. Evidence S14 through the business problem analysis in Introduction, Project Scope, and Planning and Analysis.
-->

*[Include any additional software, tools, documentation or ways of working that you had to take into consideration to complete the project]*

<!--
From the project proposal:

[Research Needs > Solution proposal tools and approaches (K5)]

- C4 architecture diagrams in draw.io
- Well-Architected Framework assessments
- Architecture Decision Records (ADRs)
- `terraform plan` outputs from a proof-of-concept
- Azure Pricing Calculator for running-cost estimates (K4)
-->
