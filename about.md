---
title: About this workshop
description: Learn Kubernetes and AKS and where to find more resources.
nav_order: 0
---

# About this workshop

**Modernizing Enterprise Apps with Containers to Kubernetes** is a
facilitator-led workshop for packaging applications as containers and operating
them on Azure Kubernetes Service (AKS).

The workshop uses Caldova Bakery, an ASP.NET Core application with a local
SQLite option and a SQL Server option for container exercises. Start with the
[prerequisites]({{ site.baseurl }}{% link AKS_Workshop/0-Prerequisites/index.md %})
and agree on the Azure subscription, permissions, budget, and cleanup owner
before provisioning resources.

## Workshop topics

The [module index]({{ site.baseurl }}{% link AKS_Workshop/index.md %}) covers
Kubernetes fundamentals, AKS, networking, scaling, application operations,
storage, monitoring, and security. Each module has an overview page; exercise
instructions will be updated later.

## Sample application

Use the [Caldova Bakery guide]({{ site.baseurl }}{% link assets/module3/README.md %})
for source, prerequisites, local startup, Docker options, and limitations.
Use synthetic data only. The app has no authentication and is not a
production-ready storefront.

## Learn more

Explore the official documentation for the topics covered here:

* **Containers:** [Docker getting started](https://docs.docker.com/get-started/)
* **Kubernetes:** [Kubernetes concepts](https://kubernetes.io/docs/concepts/)
* **AKS:** [Azure Kubernetes Service overview](https://learn.microsoft.com/azure/aks/what-is-aks)
* **Workload identity:** [Use Microsoft Entra Workload ID with AKS](https://learn.microsoft.com/azure/aks/workload-identity-overview)
* **Resource naming:** [Define an Azure naming convention](https://learn.microsoft.com/azure/cloud-adoption-framework/ready/azure-best-practices/resource-naming)

## Diagrams

For diagrams showing a production AKS design, see the
[AKS baseline architecture](https://learn.microsoft.com/azure/architecture/reference-architectures/containers/aks/baseline-aks).
The workshop environment is for learning and does not implement that production
architecture.

## Contributors

Maintained by [@oreakinodidi98](https://github.com/oreakinodidi98).
Suggestions and contributions are welcome through the
[workshop repository](https://github.com/oreakinodidi98/AKS_Lab).

## Trademarks

Product names and logos belong to their respective owners. Use of Microsoft
trademarks must follow
[Microsoft's Trademark & Brand Guidelines](https://www.microsoft.com/en-us/legal/intellectualproperty/trademarks).
Third-party names and logos are subject to their owners' policies. Their use here
does not imply sponsorship or endorsement.

[Start with the prerequisites]({{ site.baseurl }}{% link AKS_Workshop/0-Prerequisites/index.md %})
