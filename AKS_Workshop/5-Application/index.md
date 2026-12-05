---
title: Application
description: Explore Kubernetes workload types and deploy independent sample apps with Helm and Flux.
parent: AKS Workshop
has_children: true
nav_order: 5
---

# Application

## Overview

Explore workload types and application deployment approaches. Use NGINX and Caldova Bakery to compare DaemonSets and StatefulSets, or deploy separate sample applications with Helm and GitOps.

The exercises do not need to be completed in order. The Kubernetes objects exercise uses the downloaded manifests in `assets\module6` and the dedicated `caldovabakery-objects` namespace; it does not require the Storage module. The Helm and Flux guide uses its own application repositories and includes both existing-cluster and new-cluster starting paths. It does not depend on the bakery app or its setup.

## Learning objectives

* Compare DaemonSet placement with Deployment replicas.
* Explain how taints and tolerations affect scheduling.
* Connect the bakery app to a SQL Server StatefulSet using a Secret.
* Inspect per-pod storage, headless Service DNS and stable pod identities.
* Observe why scaling a StatefulSet does not configure database replication.
* Install, upgrade and roll back an independent application with Helm.
* Reconcile a Git-managed application configuration with Flux and extend it through a fork.
* Clean up the dedicated exercise without deleting earlier workshop resources.

## Exercises

### Kubernetes objects

Use [Kubernetes objects]({{ site.baseurl }}{% link AKS_Workshop/5-Application/01.Kubernetes_objects.md %}) to explore node-level workloads, stable pod identities and database storage:

1. [Prepare the exercise]({{ site.baseurl }}{% link AKS_Workshop/5-Application/01.Kubernetes_objects.md %}#prepare-the-exercise): Connect to the intended cluster, check the module 6 assets and create the dedicated namespace.

2. [DaemonSets]({{ site.baseurl }}{% link AKS_Workshop/5-Application/01.Kubernetes_objects.md %}#daemonsets): Deploy NGINX on eligible nodes and inspect scheduling, taints and tolerations.

3. [StatefulSets]({{ site.baseurl }}{% link AKS_Workshop/5-Application/01.Kubernetes_objects.md %}#statefulsets): Deploy SQL Server and the bakery app, then inspect persistent storage and pod DNS.

4. [Scale the StatefulSet]({{ site.baseurl }}{% link AKS_Workshop/5-Application/01.Kubernetes_objects.md %}#scale-the-statefulset): Compare the identities and volumes of independent SQL Server instances, then return to one replica.

5. [Clean up the exercise]({{ site.baseurl }}{% link AKS_Workshop/5-Application/01.Kubernetes_objects.md %}#clean-up-the-exercise): Remove only the dedicated module resources and disposable data.

### Deploy with Helm and Flux

Use [Deploy with Helm and Flux]({{ site.baseurl }}{% link AKS_Workshop/5-Application/02.AKS_deploy.md %}) as a standalone application deployment lab:

1. [Choose your AKS cluster]({{ site.baseurl }}{% link AKS_Workshop/5-Application/02.AKS_deploy.md %}#choose-your-aks-cluster): Reconnect to an existing cluster or create a dedicated one using the same `$env:` variable format as the earlier modules.

2. [Deploy with Helm]({{ site.baseurl }}{% link AKS_Workshop/5-Application/02.AKS_deploy.md %}#lab-1-deploy-with-helm): Use the AKS Store Demo chart to install, upgrade, roll back and inspect an application release.

3. [GitOps with Flux v2 (optional)]({{ site.baseurl }}{% link AKS_Workshop/5-Application/02.AKS_deploy.md %}#lab-2-gitops-with-flux-v2-optional): Reconcile the separate Microsoft Flux sample, observe a Git-managed setting being restored and optionally add another workload through your fork.

4. [Clean up Flux]({{ site.baseurl }}{% link AKS_Workshop/5-Application/02.AKS_deploy.md %}#clean-up-the-flux-exercise): Remove only the exercise's configuration and managed resources, preserving shared extensions and clusters.
