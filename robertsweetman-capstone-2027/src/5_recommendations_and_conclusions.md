# Recommendations and Conclusions

*[What worked well]*

## What worked well

New service development teams did indeed manage to get off the ground and deploying code within 24 hrs of filling out a service request for an environment. This achieved the main goal of the project.

The addition of pipeline security checks (Trivy) in the code templates means that inexperienced developers aren't able to deploy miss-configured objects. 

<!--
From the project proposal:

[Project Summary > Implementation Plan > Timescales and Success Measures]

Success will be measured by time to first deployment, teams onboarded and security findings resolved. Benchmarks must confirm that no application deploys with a High or Critical vulnerability. A rollout review will capture what worked, why, and recommendations for future projects. (S18, S22)

[Research Needs > Research methods (K18)]

- **Review of vendor documentation and industry literature**, for breadth and established good practice
- **Developer interviews**, to ground requirements in real user needs
- **Proof-of-concept benchmarks**, where the documentary evidence is inconclusive

I chose this mix rather than relying on a single source to reduce bias. I will evaluate how well each method worked in the final report.
-->

*[Did you manage to complete everything you set out to do?]*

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

*[What would you change in the future?]*

<!--
From the project proposal:

[Project Summary > Implementation Plan > Analysis and Business Case]

A stakeholder workshop and user-story mapping will identify requirements; MoSCoW prioritisation targets project set-up within one working day. I will compare build, hire and buy options using capability mapping and a weighted decision matrix with stakeholder-agreed criteria, including security by default and avoiding vendor lock-in, then evaluate the decision method. (S18, K2)

The business case will compare costs, benefits, payback and risks, and I will assess it against a cost-only comparison. The proposal will use digital tools and standard approaches described in Research Needs. Staff and supplier day rates and story points will inform estimates, with 10% contingency per phase. Azure DevOps and Cost Management will track actuals; MoSCoW trade-offs will address overruns, and estimates will be re-baselined after demos. (K4, K5, K15, S5)
-->

*[What’s next for the project?]*

## Future Enhancement

### Increased use of AI in the scaffolding of the application repositories

(REF: Jake Van Clief - ICM framework repo link goes here)

### Replace Owner on the application deployment identities with a custom role

(REF: https://learn.microsoft.com/en-us/azure/governance/policy/overview)

Prevent Layer 2 managed identities and users from deploying certain object types, for example prohibit the application layer subscriptions from having VNet's created there because architecturally this would go against the 'platform' owning & managing these.

We create a custom role with Owner-like rights, but add `NotActions` for `Microsoft.Network/virtualNetworks/write` and `/delete`. Creating subnets (virtualNetworks/subnets/write) and joining them (subnets/join/action) are separate permissions, so the app team keeps control of its own subnets

### Replace the CAB with PR's and code review

A key feature that's not being utilised within ADO is bringing non-programmers into the IaC deployment process. This means key architectural decisions are duplicated in order to go through the organisations Change Advisory Board (CAB) which introduces delays for the development teams attempting to progress service delivery.

Changes to IaC should be done via pull requests on the actual codebase where people can comment and not some external bi-weekly meeting. (REF: https://dora.dev/capabilities/streamlining-change-approval/#common-pitfalls-in-change-approval-processes)