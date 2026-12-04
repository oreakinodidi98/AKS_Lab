---
title: AKS
description: Run Caldova Bakery locally, build and publish its Docker image, and deploy it to AKS.
parent: AKS Workshop
has_children: true
nav_order: 2
---

# AKS

## Overview

Start with Caldova Bakery running on your machine, package and publish it as a Docker image, then deploy the app and SQL Server to AKS. Reuse the cluster prepared in the introduction. The minikube exercise is optional and covers local Kubernetes setup.

## Exercises

1. [Application setup]({{ site.baseurl }}{% link AKS_Workshop/2-AKS/01.AppSetUp.md %}): Run the app locally, explore the storefront and product management, then follow the validation and cleanup steps.

2. [Build and run the Docker image]({{ site.baseurl }}{% link AKS_Workshop/2-AKS/02.Dockerfile.md %}): Walk through the Dockerfile, build and run the image, then publish it to Docker Hub for Kubernetes to pull.

3. [Optional minikube setup]({{ site.baseurl }}{% link AKS_Workshop/2-AKS/03.kubernetes_minikube.md %}): Install minikube, start a local cluster and open its dashboard. Return to the AKS cluster for the next exercise.

4. [Run the application on AKS]({{ site.baseurl }}{% link AKS_Workshop/2-AKS/04.Kubernetes_AKS.md %}): Create the `caldovabakery` namespace, configure database storage and the Secret, then deploy SQL Server and the bakery app. Open the app through localhost, check logs and follow the cleanup guidance.

## AKS add-ons and extensions

Continue in the AKS deployment guide to enable integrations on the same cluster:

* [Azure Policy]({{ site.baseurl }}{% link AKS_Workshop/2-AKS/04.Kubernetes_AKS.md %}#installing-azure-policy): Enable the add-on, verify its components and discuss policy assignments with your instructor.

* [KEDA]({{ site.baseurl }}{% link AKS_Workshop/2-AKS/04.Kubernetes_AKS.md %}#installing-keda): Enable and verify the event-driven autoscaling add-on. Configuring a scaling trigger for the bakery is a separate step.

* [Dapr]({{ site.baseurl }}{% link AKS_Workshop/2-AKS/04.Kubernetes_AKS.md %}#enabling-extensions): Install the cluster extension and verify its provisioning state. Integrating Dapr into the bakery requires further application changes.
