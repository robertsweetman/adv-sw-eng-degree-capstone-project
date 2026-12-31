# Summary <!-- 500 word summary -->

This project will provide a consistent, secure internal development platform for the client's application services. The organisation aims to become cloud native, but teams lack a shared approach and repeat decisions about deployment, CI/CD, repositories, naming, permissions and identity. (S1, S3, S16)

## Business Impact

Reusable scaffolding, Azure DevOps templates, scoped CI/CD pipelines and Terraform modules adapted from existing infrastructure will give teams a secure starting point. Guardrails will cover networking, naming, access, managed identities and security; pipelines will run SonarQube static analysis and Trivy vulnerability scans. (K1, K25, K26, S5, B3)

Self-service reuse should reduce set-up time, cost and security risk versus bespoke builds. I will compare set-up effort and time to first deployment before and after adoption. (K1, K25)

## Implementation Plan

A platform approach removes duplicated work and makes security the default. (S17)

### Timescales and Success Measures

The project will take ten weeks: two for research, options appraisal and sign-off; six for implementation in Scrum sprints; and two for rollout, feedback and lessons learned. (K15)

Success will be measured by time to first deployment, teams onboarded and security findings resolved. Benchmarks must confirm that no application deploys with a High or Critical vulnerability. A rollout review will capture what worked, why, and recommendations for future projects. (S18, S22)

<!--
From the project proposal:

[Project Summary > Scope]

This project will provide a consistent, secure internal development platform for the client's application services. The organisation aims to become cloud native, but teams lack a shared approach and repeat decisions about deployment, CI/CD, repositories, naming, permissions and identity. (S1, S3, S16)

[Project Summary > Business Impact]

Reusable scaffolding, Azure DevOps templates, scoped CI/CD pipelines and Terraform modules adapted from existing infrastructure will give teams a secure starting point. Guardrails will cover networking, naming, access, managed identities and security; pipelines will run SonarQube static analysis and Trivy vulnerability scans. (K1, K25, K26, S5, B3)

Self-service reuse should reduce set-up time, cost and security risk versus bespoke builds. I will compare set-up effort and time to first deployment before and after adoption. (K1, K25)

[Project Summary > Implementation Plan]

A platform approach removes duplicated work and makes security the default. (S17)

[Project Summary > Implementation Plan > Timescales and Success Measures]

The project will take ten weeks: two for research, options appraisal and sign-off; six for implementation in Scrum sprints; and two for rollout, feedback and lessons learned. (K15)

Success will be measured by time to first deployment, teams onboarded and security findings resolved. Benchmarks must confirm that no application deploys with a High or Critical vulnerability. A rollout review will capture what worked, why, and recommendations for future projects. (S18, S22)

[NOTE - S14]

The report template's wording takes precedence over the proposal's:

- Report template: "Analyse a business problem to identify the role of digital and technology solutions."
- Proposal: "Research, investigate, and evaluate innovative technologies or approaches in the development of a digital and technology solution."

The template's S14 is the same as S1, so the business problem analysis above is evidence for both. Tag it S1 and S14.
-->
