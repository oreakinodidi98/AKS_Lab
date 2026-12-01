---
title: AKS Workshop
description: Modernizing Enterprise Apps with Containers to Kubernetes.
has_children: true
nav_order: 1
---

# Modernizing Enterprise Apps with Containers to Kubernetes

Follow an enterprise application from local development to containers and
Kubernetes on Azure Kubernetes Service (AKS). Start with the prerequisites, then
work through the modules with your facilitator.

## Workshop modules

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

Each module has an overview and an exercise section. Exercise instructions will
be updated later; the existing guides remain available from their module pages.

## Workshop files

* [AKS setup script]({{ '/assets/module1/ClassicSetup.ps1' | relative_url }})
* [Pod manifest]({{ '/assets/module2/nginx.yaml' | relative_url }}),
  [Deployment manifest]({{ '/assets/module2/nginx-deploy.yaml' | relative_url }}),
  and [Service manifest]({{ '/assets/module2/nginx-svc.yaml' | relative_url }})
* [Caldova Bakery application guide]({{ site.baseurl }}{% link assets/module3/README.md %})

The bakery app is an isolated workshop demo, not a production storefront. It has
no authentication, and .NET 8 reached end of support on November 10, 2026.
Do not expose it publicly or enter real customer data.

## Before you start

Agree on resource ownership, permissions, region, budget, and cleanup with your
facilitator. Azure resources can incur charges.

[Start with the prerequisites]({{ site.baseurl }}{% link AKS_Workshop/0-Prerequisites/index.md %}) |
[About this workshop]({{ site.baseurl }}{% link about.md %})
