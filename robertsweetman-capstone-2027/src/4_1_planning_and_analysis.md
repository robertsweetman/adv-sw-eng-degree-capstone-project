# Planning and Analysis

*[Who was this system built for? Mention the end customer and internal stakeholders]*

The internal development platform was created to support client and consultancy development teams building services, often using AI, but who lacked a consistent repeatable approach to deploying and hosting those services.

Executive stakeholders included the client CTO, Cybersecurity Manager, Client Services Team leaders and our Consultancy Client managers.

Users are development teams the client runs internally and my other colleagues also delivering services or migrating legacy workloads from on-prem to the Azure tenant.




<!--
From the project proposal:

[Project Summary > Scope]

This project will provide a consistent, secure internal development platform for the client's application services. The organisation aims to become cloud native, but teams lack a shared approach and repeat decisions about deployment, CI/CD, repositories, naming, permissions and identity. (S1, S3, S16)

[Stakeholder Specification > User stories > Business Stakeholders]

- CTO
- Cybersecurity Manager
- Client Services Manager

[Stakeholder Specification > User stories > Technical Stakeholders]

- Business Technical architects
- Application Developers

[NOTE - S14]

The report template's wording takes precedence over the proposal's:

- Report template: "Analyse a business problem to identify the role of digital and technology solutions."
- Proposal: "Research, investigate, and evaluate innovative technologies or approaches in the development of a digital and technology solution."

The template's S14 is the same as S1, so the business problem analysis above is evidence for both. Tag it S1 and S14.
-->

*[Add [Use Case diagram](https://www.visual-paradigm.com/guide/uml-unified-modeling-language/what-is-use-case-diagram/) showing the Actors and main Use Cases]*

```mermaid
flowchart LR
    AppTeam["«actor»<br/>Application team"]
    Approver["«actor»<br/>Change approver"]
    Platform["«actor»<br/>Platform engineer"]
    Network["«actor»<br/>Network team"]

    subgraph IDP["Internal development platform"]
        UC1(["Request new environments"])
        UC9(["Develop and deploy workload"])
        UC2(["Approve platform change"])
        UC3(["Create ADO project and repository"])
        UC4(["Vend Dev / Test / Prod subscriptions"])
        UC7(["Scaffold application repository and pipelines"])
        UC8(["Connect spoke VNet to the hub"])
        UC10(["Pass validation and security scans"])
        UC5(["Allocate spoke VNet and agent pool"])
        UC6(["Create deployment identity, Terraform<br/>backend and OIDC service connection"])
    end

    AppTeam --- UC1
    AppTeam --- UC9
    Approver --- UC2
    Platform --- UC3
    Platform --- UC4
    Platform --- UC7
    Network --- UC8

    UC9 -. "«include»" .-> UC10
    UC4 -. "«include»" .-> UC5
    UC4 -. "«include»" .-> UC6

    %% Invisible links keep every actor-facing use case in the middle column
    UC1 ~~~ UC10
    UC2 ~~~ UC10
    UC3 ~~~ UC5
    UC7 ~~~ UC6
    UC8 ~~~ UC6

    classDef actor fill:none,stroke:none,font-weight:bold
    class AppTeam,Approver,Platform,Network actor
```

<!--
From the project proposal:

[Project Summary > Implementation Plan > Analysis and Business Case]

A stakeholder workshop and user-story mapping will identify requirements; MoSCoW prioritisation targets project set-up within one working day. I will compare build, hire and buy options using capability mapping and a weighted decision matrix with stakeholder-agreed criteria, including security by default and avoiding vendor lock-in, then evaluate the decision method. (S18, K2)

[Stakeholder Specification > Functional Requirements]

- Apps must not deploy with High or Critical vulnerabilities

[Stakeholder Specification > Non-functional Requirements]

New projects should be able to be stood up within a day of receiving a requirements template.
-->
