# Analysis and Problem Solving

*[Outline the potential challenges that you that have been raised/will encounter undertaking the project]*

## Organisational Change

Before embarking on any organisational change we first need to understand its current state. As this is a DevOps led change we can use the DevOps maturity model to understand the client's starting point.
(REF: https://spacelift.io/blog/devops-maturity-model)

Analysing the existing processes and automation we discovered: -

- Application workloads, virtual machine and infrastructure deployed manually
  - Infrastructure as Code is a foreign concept
- CI/CD pipelines don't exist
  - No automated checking or security analysis carried out before resources are deployed
- The organisational change process follows ITIL v3 from the early 2010's which seeks to manage change, rather than facilitate it like ITIL v4 (REF: https://www.itil.org.uk/blog/itil-v3-itil-v4)
  - Heavyweight change process introduces delays into all new initiatives (REF: https://octopus.com/blog/change-advisory-boards-dont-work)

This puts the organisation firmly in the Inital level (1) of the DevOps Maturity model. We aim to get the organisation to Defined (Level 3) for any new service requirements.

The challenge will be to educate the business as to the benefits of Infrastructure as Code, modern DevOps practices and automated deployment checks. Overall we have to implement the 5 pillars of change (REF: https://changespecialists.co.uk/5-pillars-you-need-to-create-lasting-change/) via these methods

1. Leadership commitment - Senior Team need to support the initiative by publically stating their commitment in public and private. Leadership are the escalation path for team members who do not follow the new process
2. Employee Engagement - Those implementing the platform need to carry out education and training sessions with the client time and internal teams
3. Effective Communication - Ensure that all stakeholders understand the business benefits as they're being rolled out and why it helps them
4. Integrated Change Management - rolling the Infrastructure as Code (IaC) process 




<!--
From the project proposal:

[Project Summary > Scope]

Inconsistent practices cause duplicated effort, slow starts and security risks. Built-in guardrails will support NIST compliance and protect personal data through least-privilege access and data residency controls. (K3, S2, B3)

[Project Summary > Implementation Plan > Analysis and Business Case]

The sprint-reviewed risk log will score likelihood and impact, assign owners and mitigations, and cover adoption (early adopters, guides), security (policy-as-code, scanning) and delays (contingency, scope trade-offs). Reusable modules and automation are opportunities. (K3, S2)
-->

*[How will you approach those challenges?]*

<!--
From the project proposal:

[Project Summary > Implementation Plan > Analysis and Business Case]

A stakeholder workshop and user-story mapping will identify requirements; MoSCoW prioritisation targets project set-up within one working day. I will compare build, hire and buy options using capability mapping and a weighted decision matrix with stakeholder-agreed criteria, including security by default and avoiding vendor lock-in, then evaluate the decision method. (S18, K2)

The business case will compare costs, benefits, payback and risks, and I will assess it against a cost-only comparison. The proposal will use digital tools and standard approaches described in Research Needs. Staff and supplier day rates and story points will inform estimates, with 10% contingency per phase. Azure DevOps and Cost Management will track actuals; MoSCoW trade-offs will address overruns, and estimates will be re-baselined after demos. (K4, K5, K15, S5)
-->

## Business Case analysis

### Methodology

#### Build

Client builds the solution themselves

#### Hire

Hire in the expertise (consultancy) approach

#### Buy

Not particularly an option due to the nature of the solution requirements

## Costs

One engineer full time for three months at £650 per day works out at £13,000. Ongoing maintenance would need a couple of days per week so annually that's ?? Pull this from the SOW and de-reference/anonymise it in the appendix/references

## Benefits

## Payback

Average of 8 new services being delivered every year.

Average team size per project is 8 people at an average cost of £500 per day so if each team needed to wait 4 weeks for scaffolding to be erected that's a 20 day delay or a sunk cost of £10K per project - assuming they get things right first time.

The project pays back in less than two projects so the client already sees the benefit within 2 months

## Risks & Mitigations

- Legacy software
- Internal change control is too onerous
- 
