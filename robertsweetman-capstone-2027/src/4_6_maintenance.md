# Maintenance

*[How do you plan to maintain this project?]*



<!--
From the project proposal:

[Project Summary > Implementation Plan > Delivery and Technical Implementation]

Architecture diagrams, Terraform state and plan diffs, scan reports and pipeline logs will inform changes. I will document decisions in Architecture Decision Records and pull requests, validate updated diagrams and Terraform module tests, and apply reviews and branch policies throughout. Performance and security benchmarks will verify requirements. (K27, S19, S18)
-->

*[How is it being monitored?]*

The Internal Development Platform is an infrastructure factory (REF: https://en.wikipedia.org/wiki/Factory_method_pattern) that delivers an outcome - a set of scaffolding for other teams to use.

Running a successful `Terrafom Apply` shows a list of all the newly created resources in the Azure tenant and it's at this point any deploymet failures come to light.