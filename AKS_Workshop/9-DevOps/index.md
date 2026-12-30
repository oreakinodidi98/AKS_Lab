---
title: DevOps
description: Build an application image, publish it to ACR and deploy it to AKS with GitHub Actions.
has_children: true
nav_order: 10
---

# DevOps

## Overview

Follow an application change from Git to a container image and an AKS deployment. Use separate GitHub Actions workflows for continuous integration (CI) and continuous delivery (CD), with short-lived Azure sign-in through OIDC.

You can start here without completing earlier modules. Reuse an approved cluster or create one, and use your student GitHub repository. The exercise copies the shared Caldova Bakery source into its own folder and deploys a separate instance with SQLite storage in a dedicated namespace. It does not depend on the earlier bakery deployment, SQL Server or its Secrets.

## Learning objectives

* Prepare a writable student repository and an existing or new AKS cluster.
* Configure GitHub-to-Azure federation without a client password.
* Separate workflow image-push, kubelet image-pull and namespace deployment permissions.
* Build and publish a commit-tagged image to ACR.
* Deploy the selected image digest after a successful build.
* Verify an application update and remove only the resources created here.

## Exercise

Use [Build and deploy with GitHub Actions]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}) for the complete standalone exercise:

1. [Choose your AKS cluster]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#choose-your-aks-cluster): Reconnect to an approved cluster or create one, and check authentication, access and runner connectivity.

2. [Prepare the student repository]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#prepare-the-student-repository): Obtain the separate app copy, manifests and workflow templates.

3. [Prepare the namespace and registry]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#prepare-the-namespace-and-registry): Create isolated storage and ACR resources without replacing earlier workloads.

4. [Configure Azure sign-in and permissions]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#configure-azure-sign-in-and-permissions): Set up federation and scoped image/deployment access.

5. [Configure GitHub Actions]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#configure-github-actions): Add the required secrets and variables, then commit the workflows.

6. [Build and deploy the app]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#build-and-deploy-the-app): Run CI and follow the successful image into CD.

7. [Verify and update the app]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#verify-and-update-the-app): Check the rollout, browse privately and push a visible change.

8. [Clean up the exercise]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#clean-up-the-exercise): Disable the pipelines and remove only this exercise's resources.

## Files and safety

The [guide's file list]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#files-used-in-this-exercise) links to the app, CI/CD templates and Kubernetes manifests. The private Service uses local port forwarding; no public application endpoint is required.

The application is an unauthenticated workshop demo with an unsupported .NET 8 runtime. Use fictional data and keep it isolated. Deleting its namespace normally deletes the persistent disk and its database. Do not delete a shared cluster, registry or resource group.