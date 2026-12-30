---
title: DevOps
description: Build and deploy an application to AKS with GitHub Actions or Helm.
has_children: true
nav_order: 10
---

# DevOps

## Overview

Build and deploy applications to AKS with GitHub Actions or Helm. These
exercises are independent, so you can start with either one.

The GitHub Actions exercise uses a separate copy of the Caldova Bakery source
and its own namespace. The Helm exercise uses its own demo app and chart in
`assets/module10`. Neither exercise depends on an earlier application
deployment. Each includes instructions to reuse an approved cluster or create
one for the exercise.

## Learning objectives

* Use an existing or new AKS cluster for either exercise.
* Configure GitHub-to-Azure federation without a client password.
* Separate workflow image-push, kubelet image-pull and namespace deployment permissions.
* Build and publish a commit-tagged image to ACR.
* Deploy the selected image digest after a successful build.
* Install, upgrade and package an app with Helm.
* Verify deployments and remove only the resources created by each exercise.

## Exercises

### Build and deploy with GitHub Actions

Use [Build and deploy with GitHub Actions]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}) as a standalone exercise:

1. [Choose your AKS cluster]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#choose-your-aks-cluster): Reconnect to an approved cluster or create one, and check authentication, access and runner connectivity.

2. [Prepare the student repository]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#prepare-the-student-repository): Obtain the separate app copy, manifests and workflow templates.

3. [Prepare the namespace and registry]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#prepare-the-namespace-and-registry): Create isolated storage and ACR resources without replacing earlier workloads.

4. [Configure Azure sign-in and permissions]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#configure-azure-sign-in-and-permissions): Set up federation and scoped image/deployment access.

5. [Configure GitHub Actions]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#configure-github-actions): Add the required secrets and variables, then commit the workflows.

6. [Build and deploy the app]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#build-and-deploy-the-app): Run CI and follow the successful image into CD.

7. [Verify and update the app]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#verify-and-update-the-app): Check the rollout, browse privately and push a visible change.

8. [Clean up the exercise]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#clean-up-the-exercise): Disable the pipelines and remove only this exercise's resources.

The [guide's file list]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/01.AKS_DevOps.md %}#files-used-in-this-exercise) links to the app, CI/CD templates and Kubernetes manifests. The private Service uses local port forwarding; no public application endpoint is required. This is an unauthenticated .NET 8 workshop demo. Use fictional data and keep it isolated.

### Deploy with Helm

Use [Deploy with Helm]({{ site.baseurl }}{% link AKS_Workshop/9-DevOps/02.AKS_helm.md %}) to create and inspect a chart, explore its standalone demo app with an AI assistant, then install, upgrade and package it. An optional challenge introduces Helm in CI/CD. Reuse an approved AKS cluster or create one for this lab. The core lab is independent of earlier modules. The optional Caldova Bakery chart requires SQL Server and a Secret.

The app's Service stays private. Access it with local port forwarding, then
remove the exercise namespace when you finish.