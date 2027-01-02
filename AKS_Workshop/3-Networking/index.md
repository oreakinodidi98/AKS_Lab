---
title: Networking
description: Plan how workloads communicate inside and outside the AKS cluster.
has_children: true
nav_order: 4
---

# Networking

## Overview

Explore application exposure and traffic controls for containerized workloads
on AKS.

## Learning objectives

* Distinguish pod, Service, and external application addresses.
* Plan application access and communication between workloads.
* Identify where network policies control traffic.

## Exercises

* [AKS networking with AGC]({{ site.baseurl }}{% link AKS_Workshop/3-Networking/01.agc.md %}):
  Configure Application Gateway for Containers on an approved cluster, then
  optionally explore ACNS on a separate cluster.

* [Ingress]({{ site.baseurl }}{% link AKS_Workshop/3-Networking/02.ingress.md %}):
  Route traffic to sample apps and explore HTTPS with a self-signed certificate. This standalone learning lab includes its own manifests and supports an existing or new AKS cluster. Ingress NGINX is retired; do not use it for production. The guide links to a supported Gateway API path and certificate-management guidance.
