---
title: About this workshop
description: Modernizing Enterprise Apps with Containers to Kubernetes, workshop modules and learning resources.
nav_order: 0
---

# About this workshop

**Modernizing Enterprise Apps with Containers to Kubernetes** is a facilitator-led workshop for packaging applications as containers and operating them on Azure Kubernetes Service (AKS). Follow an enterprise application from local development to containers and Kubernetes, then explore how to operate the cluster and its workloads.

The workshop uses Caldova Bakery, an ASP.NET Core application with a local SQLite option and a SQL Server option for container exercises. Some standalone modules use their own sample applications and repositories. Start with the [prerequisites]({{ site.baseurl }}{% link AKS_Workshop/0-Prerequisites/index.md %}) and choose the modules you will complete with your facilitator.

## Workshop modules

Each module appears directly in the sidebar. Open its overview or expand its section to choose an exercise.

| Module | Topic |
| --- | --- |
| 0 | [Prerequisites]({{ site.baseurl }}{% link AKS_Workshop/0-Prerequisites/index.md %}) |
| 1 | [Introduction]({{ site.baseurl }}{% link AKS_Workshop/1-Intro/index.md %}) |
| 2 | [AKS]({{ site.baseurl }}{% link AKS_Workshop/2-AKS/index.md %}) |
| 3 | [Networking]({{ site.baseurl }}{% link AKS_Workshop/3-Networking/index.md %}) |
| 4 | [Scaling]({{ site.baseurl }}{% link AKS_Workshop/4-Scaling/index.md %}) |
| 5 | [Application]({{ site.baseurl }}{% link AKS_Workshop/5-Application/index.md %}) |
| 6 | [Storage]({{ site.baseurl }}{% link AKS_Workshop/6-Storage/index.md %}) |
| 7 | [Monitoring]({{ site.baseurl }}{% link AKS_Workshop/7-Monitoring/index.md %}) |
| 8 | [Security]({{ site.baseurl }}{% link AKS_Workshop/8-Security/index.md %}) |
| 9 | [DevOps (content in progress)]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/index.md %}) |

Each module has an overview and links to its available exercises. Check its prerequisites before starting independently; some exercises continue from an earlier deployment.

## Workshop files

* [AKS setup script]({{ '/assets/module1/ClassicSetup.ps1' | relative_url }})
* [Pod manifest]({{ '/assets/module2/nginx.yaml' | relative_url }}), [Deployment manifest]({{ '/assets/module2/nginx-deploy.yaml' | relative_url }}), and [Service manifest]({{ '/assets/module2/nginx-svc.yaml' | relative_url }})
* [Caldova Bakery application guide]({{ site.baseurl }}{% link assets/module3/README.md %})

## Before you start

Agree on the Azure subscription, resource ownership, permissions, region, budget, and cleanup with your facilitator. Azure resources can incur charges.

## Sample application

Use the [Caldova Bakery guide]({{ site.baseurl }}{% link assets/module3/README.md %}) for source, prerequisites, local startup, Docker options, and limitations. The app is an isolated workshop demo, not a production storefront. It has no authentication, and .NET 8 reached end of support on November 10, 2026. Do not expose it publicly or enter real customer data.

## Learn more

Explore the official documentation for the topics covered here:

* **Containers:** [Docker getting started](https://docs.docker.com/get-started/)
* **Kubernetes:** [Kubernetes concepts](https://kubernetes.io/docs/concepts/)
* **AKS:** [Azure Kubernetes Service overview](https://learn.microsoft.com/azure/aks/what-is-aks)
* **Workload identity:** [Use Microsoft Entra Workload ID with AKS](https://learn.microsoft.com/azure/aks/workload-identity-overview)
* **Resource naming:** [Define an Azure naming convention](https://learn.microsoft.com/azure/cloud-adoption-framework/ready/azure-best-practices/resource-naming)

## Diagrams

For diagrams showing a production AKS design, see the [AKS baseline architecture](https://learn.microsoft.com/azure/architecture/reference-architectures/containers/aks/baseline-aks). The workshop environment is for learning and does not implement that production architecture.

## Contributors

Maintained by [@oreakinodidi98](https://github.com/oreakinodidi98). Suggestions and contributions are welcome through the [workshop repository](https://github.com/oreakinodidi98/AKS_Lab).

## Trademarks

The Azure Kubernetes Service icon comes from [Microsoft's Azure architecture icons](https://learn.microsoft.com/azure/architecture/icons/). It identifies the Azure service covered by this lab and is used unchanged.

Product names and logos belong to their respective owners. Use of Microsoft trademarks must follow [Microsoft's Trademark & Brand Guidelines](https://www.microsoft.com/en-us/legal/intellectualproperty/trademarks). Third-party names and logos are subject to their owners' policies. Their use here does not imply sponsorship or endorsement.

[Start with the prerequisites]({{ site.baseurl }}{% link AKS_Workshop/0-Prerequisites/index.md %})
