---
title: Introduction
description: Understand Kubernetes architecture and prepare the workshop cluster.
parent: AKS Workshop
has_children: true
nav_order: 1
---

# Introduction

## Overview

Review the Kubernetes control plane, worker nodes, and workload objects. Use
the setup guide to prepare the cluster used by the later modules.

## Current guides

* [Kubernetes architecture]({{ site.baseurl }}{% link AKS_Workshop/1-Intro/01.Intro.md %})
* [Environment and cluster setup]({{ site.baseurl }}{% link AKS_Workshop/1-Intro/02.SetUp.md %})

## Exercises

Start with the Kubernetes architecture guide above, then work through these
exercises in the setup guide:

1. [Create and connect to an AKS cluster]({{ site.baseurl }}{% link AKS_Workshop/1-Intro/02.SetUp.md %}#deployment-using-cli).
   Use the CLI or Azure portal steps, then confirm that you can list the nodes.
2. [Deploy a pod and work with labels]({{ site.baseurl }}{% link AKS_Workshop/1-Intro/02.SetUp.md %}#deploying-workloads).
   Run nginx, inspect its labels, and try adding, updating, and removing a label.
3. [Create a Deployment]({{ site.baseurl }}{% link AKS_Workshop/1-Intro/02.SetUp.md %}#create-a-deployment).
   Inspect its ReplicaSet and pods, connect to a container, and scale the replicas.
4. [Expose nginx through a Service]({{ site.baseurl }}{% link AKS_Workshop/1-Intro/02.SetUp.md %}#services).
   Test access inside the cluster, then change the Service to `LoadBalancer`
   and open its external address.
5. [Update and roll back the Deployment]({{ site.baseurl }}{% link AKS_Workshop/1-Intro/02.SetUp.md %}#update-and-roll-back-a-deployment).
   Change the container image, follow the rollout, and restore the previous revision.
6. [Use ConfigMaps and a shared volume]({{ site.baseurl }}{% link AKS_Workshop/1-Intro/02.SetUp.md %}#ephemeral-volumes-and-configmaps).
   Deploy MySQL and a log reader in the same Pod, run a sample query, and find
   it in the shared log.

Keep the cluster for the next module. Agree on cleanup with your facilitator
once you have finished the exercises that use it.

## Navigation

[Previous: Prerequisites]({{ site.baseurl }}{% link AKS_Workshop/0-Prerequisites/index.md %}) |
[Workshop home]({{ site.baseurl }}{% link AKS_Workshop/index.md %}) |
[Next: AKS]({{ site.baseurl }}{% link AKS_Workshop/2-AKS/index.md %})