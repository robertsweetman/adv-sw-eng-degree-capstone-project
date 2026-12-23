# Capstone Project Proposal

## Apprentice Details

### Apprentice name

Robert Sweetman

### Apprentice preferred pronouns

he/him

### Apprentice email

robertsweetman@pm.me

### Apprenticeship start date

06/02/25

## Timeframes

### Dates unavailable

24/12/26 till 03/01/27

### Reasonable adjustments

None required

### Target submission date

## Project Title

Delivering an Internal Development Platform

## Project Summary

### Scope

This project will provide a consistent, secure internal development platform for the client's application services. The organisation aims to become cloud native, but teams lack a shared approach and repeat decisions about deployment, CI/CD, repositories, naming, permissions and identity. (S1, S3, S16)

Inconsistent practices cause duplicated effort, slow starts and security risks. Built-in guardrails will support NIST compliance and protect personal data through least-privilege access and data residency controls. (K3, S2, B3)

### Business Impact

Reusable scaffolding, Azure DevOps templates, scoped CI/CD pipelines and Terraform modules adapted from existing infrastructure will give teams a secure starting point. Guardrails will cover networking, naming, access, managed identities and security; pipelines will run SonarQube static analysis and Trivy vulnerability scans. (K1, K25, K26, S5, B3)

Self-service reuse should reduce set-up time, cost and security risk versus bespoke builds. I will compare set-up effort and time to first deployment before and after adoption. (K1, K25)

### Implementation Plan

A platform approach removes duplicated work and makes security the default. (S17)

#### Analysis and Business Case

A stakeholder workshop and user-story mapping will identify requirements; MoSCoW prioritisation targets project set-up within one working day. I will compare build, hire and buy options using capability mapping and a weighted decision matrix with stakeholder-agreed criteria, including security by default and avoiding vendor lock-in, then evaluate the decision method. (S18, K2)

The business case will compare costs, benefits, payback and risks, and I will assess it against a cost-only comparison. The proposal will use digital tools and standard approaches described in Research Needs. Staff and supplier day rates and story points will inform estimates, with 10% contingency per phase. Azure DevOps and Cost Management will track actuals; MoSCoW trade-offs will address overruns, and estimates will be re-baselined after demos. (K4, K5, K15, S5)

The sprint-reviewed risk log will score likelihood and impact, assign owners and mitigations, and cover adoption (early adopters, guides), security (policy-as-code, scanning) and delays (contingency, scope trade-offs). Reusable modules and automation are opportunities. (K3, S2)

#### Delivery and Technical Implementation

Scrum supports iterative delivery and early team feedback. Azure DevOps will track work; backlog reprioritisation will handle deviations. Sprint demos and plain-language milestone reports will keep technical and non-technical stakeholders informed. (S5, S6, K17, S13, B5)

I will compare the design and evaluation methods with alternatives documented in Research Needs. The innovation is ephemeral self-hosted Azure DevOps runners using OpenID Connect federation, evaluated against fixed runners and stored secrets for security, provisioning time, cost and complexity. (K18, S14)

Architecture diagrams, Terraform state and plan diffs, scan reports and pipeline logs will inform changes. I will document decisions in Architecture Decision Records and pull requests, validate updated diagrams and Terraform module tests, and apply reviews and branch policies throughout. Performance and security benchmarks will verify requirements. (K27, S19, S18)

#### Timescales and Success Measures

The project will take ten weeks: two for research, options appraisal and sign-off; six for implementation in Scrum sprints; and two for rollout, feedback and lessons learned. (K15)

Success will be measured by time to first deployment, teams onboarded and security findings resolved. Benchmarks must confirm that no application deploys with a High or Critical vulnerability. A rollout review will capture what worked, why, and recommendations for future projects. (S18, S22)

## Stakeholder Specification

### User stories

#### Business Stakeholders

- CTO
- Cybersecurity Manager
- Client Services Manager

#### Technical Stakeholders

- Business Technical architects
- Application Developers

### Functional Requirements

- Apps must not deploy with High or Critical vulnerabilities

### Non-functional Requirements

New projects should be able to be stood up within a day of receiving a requirements template.

## Research Needs

### Research topics

- Microsoft's Well-Architected Framework and Cloud Adoption Framework, as the primary guides for implementation
- Azure landing zones and shared responsibility boundaries
- Terraform state management and module design
- Layered security, least privilege and anything else that improves the solution's overall security posture
- Ephemeral self-hosted runners and OpenID Connect federated credentials for CI/CD (S14)

### Comparing alternatives (K18)

I will compare the chosen platform design with alternatives such as Azure Verified Modules, Bicep and per-team bespoke builds, using the weighted decision matrix agreed with stakeholders.

### Research methods (K18)

- **Review of vendor documentation and industry literature**, for breadth and established good practice
- **Developer interviews**, to ground requirements in real user needs
- **Proof-of-concept benchmarks**, where the documentary evidence is inconclusive

I chose this mix rather than relying on a single source to reduce bias. I will evaluate how well each method worked in the final report.

### Solution proposal tools and approaches (K5)

- C4 architecture diagrams in draw.io
- Well-Architected Framework assessments
- Architecture Decision Records (ADRs)
- `terraform plan` outputs from a proof-of-concept
- Azure Pricing Calculator for running-cost estimates (K4)

## KSB Reference page

| KSB | Description | Pass criteria | Distinction criteria |
| --- | --- | --- | --- |
| K1 | How organisations adapt and exploit digital technology solutions to gain a competitive advantage. | Identifies the role digital technology solutions play in gaining a competitive advantage by adapting and exploiting them (K1) | N/A |
| K2 | The principles of strategic decision making concerning the acquisition or development of digital and technology solutions. For example business architecture approaches such as capability models and target operating models. | Explains the principles of strategic decision making concerning the acquisition or development of digital and technology solutions. (K2) | N/A |
| S3 | Analyse a business problem in order to specify an appropriate digital and technology solution. | Analyses relevant evidence to produce a proposal for a digital and technology based project in line with legal, ethical and regulatory requirements whilst ensuring the protection of personal data, safety and security (S3, B3) | N/A |
| B3 | Acts with integrity with respect to ethical, legal and regulatory requirements ensuring the protection of personal data, safety and security. | Analyses relevant evidence to produce a proposal for a digital and technology based project in line with legal, ethical and regulatory requirements whilst ensuring the protection of personal data, safety and security (S3, B3) | N/A |
| K3 | Principles of estimating the risks and opportunities of digital and technology solutions. | Produces a project plan which estimates risks and opportunities and determines mitigation strategies. (K3, S2) | N/A |
| S2 | Identify risks, determine mitigation strategies and opportunities for improvement in a digital and technology solutions project. | Produces a project plan which estimates risks and opportunities and determines mitigation strategies. (K3, S2) | N/A |
| K4 | Techniques and approaches involved in creating a business case for new digital and technology solutions. For example journey, product and capability mapping and value chains. | Evaluates appropriate techniques and approaches that are used in creating a business case (K4) | N/A |
| K15 | Principles of estimating cost, and time resource constraints within digital and technology solutions activities. | The project applies techniques to estimate cost and time resource constraints. (K15) | N/A |
| S14 | Research, investigate, and evaluate innovative technologies or approaches in the development of a digital and technology solution. | Researches information on innovative technologies/approaches and investigates and evaluates them in the development of a digital and technology solution. (S14) | N/A |
| S1 | Analyse a business problem to identify the role of digital and technology solutions. | Analyses the business problem behind the project proposal to identify the role of digital and technology solutions. (S1) | Justifies their choice of digital and technology solutions for specific roles in the project proposal. (S1) |
| K5 | A range of digital technology solution development techniques and tools. | Carries out the identified solution proposal utilising a range of digital tools and standard approaches. (K5, S5) | Justifies the selection and use of standard processes and methods. (K5, S5) |
| S5 | Apply relevant standard processes, methods, techniques and tools. For example, ISO Standards, Waterfall, Agile in a digital and technology solution project. | Carries out the identified solution proposal utilising a range of digital tools and standard approaches. (K5, S5) | Justifies the selection and use of standard processes and methods. (K5, S5) |
| S6 | Manage digital and technology solutions projects. For example, identifying and resolving deviations from specification, applying appropriate Project Management methodologies. | Manages the project delivery to achieve digital and technology solutions. (S6) | N/A |
| K18 | Techniques of robust research and evaluation for the justification of digital and technology solutions. | Justifies their methods of research and evaluation which determined the selection of digital and technology solutions identified for the project. (K18) | Compares and contrasts their chosen digital technology solution to alternative approaches within their research outcomes. (K18, S13) |
| K17 | Reporting techniques, including how to synthesise information and present concisely, as appropriate to the target audience. | Presents an overview of the project to appropriate stakeholders using appropriate language and style. (K17, S13, B5) | N/A |
| S13 | Report effectively to colleagues and stakeholders using the appropriate language and style, to meet the needs of the audience concerned. | Presents an overview of the project to appropriate stakeholders using appropriate language and style. (K17, S13, B5) | Compares and contrasts their chosen digital technology solution to alternative approaches within their research outcomes. (K18, S13) |
| B5 | Interacts professionally with people from technical and non-technical backgrounds. Presents data and conclusions in an evidently truthful, concise and appropriate manner. | Presents an overview of the project to appropriate stakeholders using appropriate language and style. (K17, S13, B5) | N/A |
| K25 (SE) | The factors affecting product quality and approaches for how to control them throughout the development process. For example security, code quality, coding standards. | Analyses the factors affecting product quality and the approaches controlling them throughout the project development process. (K25/SEK5) | Evaluates the impact of approaches used to control product quality throughout the project development process. (K25/SEK5) |
| K26 (SE) | How to select and apply a range of software tools used in Software Engineering. | Selects and applies software tools appropriate to the Software Engineering project solution. (K26/SEK6) | N/A |
| K27 (SE) | Approaches to the interpretation and use of artefacts. For example UML, unit tests, architecture. | Outlines approaches to the interpretation and use of artefacts. (K27/SEK7) | N/A |
| S16 (SE) | Identify and define software engineering problems that are non-routine and incompletely specified. | Identifies and defines a non-routine, unspecified software engineering problem. (S16/SES1) | N/A |
| S17 (SE) | Provide recommendations as to the most appropriate software engineering solution. | Recommends a software engineering solution that is appropriate for the project brief. (S17/SES2) | Evaluates their choice of software engineering solution for the project brief. (S17/SES2) |
| S18 (SE) | Use appropriate analysis methods, approaches and techniques in software engineering projects to deliver an outcome that meets requirements. | Selects and applies analysis methods, approaches and techniques in software engineering projects to deliver an outcome that meets requirements. (S18/SES3) | Justifies their choice of analysis methods approaches and techniques. (S18/SES3) |
| S19 (SE) | Implement software engineering projects using appropriate software engineering methods, approaches and techniques. | Demonstrates how they implement software engineering projects using appropriate software engineering methods, approaches and techniques. (S19/SES4) | N/A |
| S22 (SE) | Evaluate learning points arising from software engineering work undertaken on a project including use of methods, analysis undertaken, selection of approach and the outcome achieved, in order to identify both lessons learnt and recommendations for improvements to future projects. | Evaluates their selection of approach, methodology, analysis and outcomes to identify both lessons learned and recommendations for improvements to future projects software engineering projects. (S22/SES7) | Compares and contrasts the implementation of their software engineering solution with alternative approaches. (S22/SES7) |

(SE) = Software engineering professional option KSB.
