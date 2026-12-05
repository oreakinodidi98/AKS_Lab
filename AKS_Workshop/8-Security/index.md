---
title: Security
description: Mount Key Vault secrets and patch container images for AKS.
parent: AKS Workshop
has_children: true
nav_order: 8
---

# Security

## Overview

Use Azure Key Vault and Azure Container Registry (ACR) to explore two security workflows for applications running on AKS.

This is a standalone module. Reuse an approved AKS cluster or create one using the guide's setup instructions. The Key Vault exercise uses this module's own pod manifests, and the image-patching exercise uses a separate NGINX sample. Neither exercise requires an application, repository or manifest from an earlier module.

## Learning objectives

* Mount a Key Vault secret in a pod through the Secrets Store CSI driver.
* Sync a mounted secret to a Kubernetes Secret and inspect its lifecycle.
* Scan an image for fixable operating-system vulnerabilities.
* Configure ACR Continuous Patching and deploy a patched image.
* Remove the exercise resources without deleting a shared cluster.

## Exercises

Use [Core security concepts]({{ site.baseurl }}{% link AKS_Workshop/8-Security/01.AKS_Security.md %}) to work through either or both exercises:

1. [Prepare the security exercise]({{ site.baseurl }}{% link AKS_Workshop/8-Security/01.AKS_Security.md %}#prepare-the-security-exercise): Reconnect to an existing cluster or create one, then obtain this module's manifests.

2. [Mount and sync a Key Vault secret]({{ site.baseurl }}{% link AKS_Workshop/8-Security/01.AKS_Security.md %}#lab-1-mount-and-sync-a-key-vault-secret): Enable the provider, configure access and inspect the secret in a dedicated namespace.

3. [Scan and patch an ACR image]({{ site.baseurl }}{% link AKS_Workshop/8-Security/01.AKS_Security.md %}#lab-2-scan-and-patch-an-acr-image): Import and scan an isolated NGINX image, then create a continuous patching workflow and deploy its output.

4. [Clean up the exercise]({{ site.baseurl }}{% link AKS_Workshop/8-Security/01.AKS_Security.md %}#clean-up-the-exercise): Remove the resources created here while preserving shared workshop resources.
