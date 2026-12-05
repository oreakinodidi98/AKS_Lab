---
title: Scaling
description: Explore node auto-provisioning and the cluster autoscaler in AKS.
parent: AKS Workshop
has_children: true
nav_order: 4
---

# Scaling

## Overview

Use the workshop cluster and isolated lab resources to explore how pending pods trigger node provisioning. Compare node auto-provisioning with the cluster autoscaler, then remove the resources created for the exercises.

## Learning objectives

* Distinguish pod replicas from node capacity.
* Configure a NAP NodePool and observe provisioning and consolidation.
* Scale a fixed-size node pool with the cluster autoscaler.
* Inspect pending pods, capacity limits and cleanup.

## Exercises

Start with [AKS scaling]({{ site.baseurl }}{% link AKS_Workshop/4-Scaling/01.AKS_scaling.md %}) or return to a specific part:

1. [Prepare the workshop cluster]({{ site.baseurl }}{% link AKS_Workshop/4-Scaling/01.AKS_scaling.md %}#prepare-the-workshop-cluster): Reuse the earlier cluster or create one, then check the region and available capacity.

2. [Node auto-provisioning]({{ site.baseurl }}{% link AKS_Workshop/4-Scaling/01.AKS_scaling.md %}#lab-1-node-auto-provisioning): Use a compatible NAP cluster, create a dedicated NodePool and observe node provisioning and consolidation.

3. [Cluster autoscaler]({{ site.baseurl }}{% link AKS_Workshop/4-Scaling/01.AKS_scaling.md %}#lab-2-cluster-autoscaler): Scale a dedicated user node pool and inspect the effect of its maximum node count.

4. [Finish the module]({{ site.baseurl }}{% link AKS_Workshop/4-Scaling/01.AKS_scaling.md %}#finish-the-module): Return to the workshop cluster and continue to the Application module.
