---
title: Application
description: Explore DaemonSets, StatefulSets, and per-pod storage with Caldova Bakery.
parent: AKS Workshop
has_children: true
nav_order: 5
---

# Application

## Overview

Explore workload types beyond Deployments. Use NGINX to see how a DaemonSet follows eligible nodes, then connect a separate Caldova Bakery deployment to SQL Server running in a StatefulSet.

This module can be completed independently once you have a suitable AKS cluster and the downloaded workshop assets. Its manifests are in `assets\module6`; you do not need to complete the Storage module first. The exercise's namespaced resources use `caldovabakery-objects`, separate from the earlier bakery deployment.

## Learning objectives

* Compare DaemonSet placement with Deployment replicas.
* Explain how taints and tolerations affect scheduling.
* Connect the bakery app to a SQL Server StatefulSet using a Secret.
* Inspect per-pod storage, headless Service DNS and stable pod identities.
* Observe why scaling a StatefulSet does not configure database replication.
* Clean up the dedicated exercise without deleting earlier workshop resources.

## Exercises

Start with [Kubernetes objects]({{ site.baseurl }}{% link AKS_Workshop/5-Application/01.Kubernetes_objects.md %}) or use the links below to return to a specific part:

1. [Prepare the exercise]({{ site.baseurl }}{% link AKS_Workshop/5-Application/01.Kubernetes_objects.md %}#prepare-the-exercise): Connect to the intended cluster, check the module 6 assets and create the dedicated namespace.

2. [DaemonSets]({{ site.baseurl }}{% link AKS_Workshop/5-Application/01.Kubernetes_objects.md %}#daemonsets): Deploy NGINX on eligible nodes and inspect scheduling, taints and tolerations.

3. [StatefulSets]({{ site.baseurl }}{% link AKS_Workshop/5-Application/01.Kubernetes_objects.md %}#statefulsets): Deploy SQL Server and the bakery app, then inspect persistent storage and pod DNS.

4. [Scale the StatefulSet]({{ site.baseurl }}{% link AKS_Workshop/5-Application/01.Kubernetes_objects.md %}#scale-the-statefulset): Compare the identities and volumes of independent SQL Server instances, then return to one replica.

5. [Clean up the exercise]({{ site.baseurl }}{% link AKS_Workshop/5-Application/01.Kubernetes_objects.md %}#clean-up-the-exercise): Remove only the dedicated module resources and disposable data.
