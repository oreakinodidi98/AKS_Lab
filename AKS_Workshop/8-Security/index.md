---
title: Security
description: Explore Key Vault integration, container image patching, Kubernetes RBAC and Microsoft Entra Workload ID.
has_children: true
nav_order: 9
---

# Security

## Overview

Explore how applications on AKS access secrets, receive permissions and use patched container images. Choose the Key Vault and Azure Container Registry (ACR) exercises, or work through Kubernetes RBAC and Microsoft Entra Workload ID.

The guides are independent of earlier modules and of each other. Each includes existing-cluster and new-cluster starting paths. Core security concepts uses its own manifests in `assets\module8` and an NGINX image. The RBAC guide includes its manifests inline and uses a curl pod and Microsoft's Go Key Vault sample. Neither requires Caldova Bakery or an earlier application's repository or deployment.

## Learning objectives

* Mount a Key Vault secret in a pod through the Secrets Store CSI driver.
* Sync a mounted secret to a Kubernetes Secret and inspect its lifecycle.
* Scan an image for fixable operating-system vulnerabilities.
* Configure ACR Continuous Patching and deploy a patched image.
* Grant a ServiceAccount namespace-scoped access to the Kubernetes API with a Role and RoleBinding.
* Distinguish Kubernetes API permissions from Azure resource access.
* Federate a ServiceAccount with a managed identity and read a Key Vault secret without storing Azure credentials in the pod.
* Remove the exercise resources without deleting a shared cluster.

## Exercises

### Core security concepts

Use [Core security concepts]({{ site.baseurl }}{% link AKS_Workshop/8-Security/01.AKS_Security.md %}) to work through either or both exercises:

1. [Prepare the security exercise]({{ site.baseurl }}{% link AKS_Workshop/8-Security/01.AKS_Security.md %}#prepare-the-security-exercise): Reconnect to an existing cluster or create one, then obtain this module's manifests.

2. [Mount and sync a Key Vault secret]({{ site.baseurl }}{% link AKS_Workshop/8-Security/01.AKS_Security.md %}#lab-1-mount-and-sync-a-key-vault-secret): Enable the provider, configure access and inspect the secret in a dedicated namespace.

3. [Scan and patch an ACR image]({{ site.baseurl }}{% link AKS_Workshop/8-Security/01.AKS_Security.md %}#lab-2-scan-and-patch-an-acr-image): Import and scan an isolated NGINX image, then create a continuous patching workflow and deploy its output.

4. [Clean up the exercise]({{ site.baseurl }}{% link AKS_Workshop/8-Security/01.AKS_Security.md %}#clean-up-the-exercise): Remove the resources created here while preserving shared workshop resources.

### Kubernetes RBAC and Workload ID

Use [Kubernetes RBAC and Workload ID]({{ site.baseurl }}{% link AKS_Workshop/8-Security/02.KubernetesRBAC.md %}) as a separate exercise:

1. [Choose your AKS cluster]({{ site.baseurl }}{% link AKS_Workshop/8-Security/02.KubernetesRBAC.md %}#choose-your-aks-cluster): Reuse an existing cluster or create one using the lab's `$env:` variable format.

2. [Prepare the exercise]({{ site.baseurl }}{% link AKS_Workshop/8-Security/02.KubernetesRBAC.md %}#prepare-the-exercise): Connect with a dedicated kubeconfig and create an isolated namespace.

3. [Access the Kubernetes API]({{ site.baseurl }}{% link AKS_Workshop/8-Security/02.KubernetesRBAC.md %}#lab-1-access-the-kubernetes-api): Observe a denied request, grant read access to pods, then confirm that Secrets remain inaccessible.

4. [Read a Key Vault secret with Workload ID]({{ site.baseurl }}{% link AKS_Workshop/8-Security/02.KubernetesRBAC.md %}#lab-2-read-a-key-vault-secret-with-workload-id): Create a dedicated vault and managed identity, configure federation and verify the separate Go sample's secret read.

5. [Clean up the exercise]({{ site.baseurl }}{% link AKS_Workshop/8-Security/02.KubernetesRBAC.md %}#clean-up-the-exercise): Remove only the new namespace, identity, role assignments and vault, preserving shared cluster features.
