---
title: Networking
description: Plan how workloads communicate inside and outside the AKS cluster.
parent: AKS Workshop
has_children: true
nav_order: 3
---

# Networking

## Overview

Explore pod and Service networking, application exposure, and traffic controls
for containerized workloads on AKS.

## Learning objectives

* Distinguish pod, Service, and external application addresses.
* Plan application access and communication between workloads.
* Identify where network policies control traffic.

## Exercises

* [AKS networking with AGC]({{ site.baseurl }}{% link AKS_Workshop/3-Networking/01.agc.md %}): Configure ingress on the existing cluster, then optionally explore ACNS and Cilium policies on a separate cluster.
