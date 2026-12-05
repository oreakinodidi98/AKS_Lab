---
title: Storage
description: Use Azure Disks, Azure Files and replicated local NVMe storage with independent sample workloads.
parent: AKS Workshop
has_children: true
nav_order: 6
---

# Storage

## Overview

Explore how application data persists beyond a container or pod. Use this module's NGINX manifests to compare Azure Disks with Azure Files, then optionally deploy a separate MySQL sample with replicated local NVMe storage.

This is a standalone module. You can reconnect to an existing AKS cluster or create one using the guide's setup instructions. It does not require earlier exercises, Caldova Bakery or the Application module's repositories and deployments. Its storage manifests live in `assets\module7`; that asset folder name does not change the workshop module number.

## Learning objectives

* Distinguish ephemeral container data from persistent storage.
* Connect persistent volumes, claims and storage classes.
* Verify data persistence after replacing a pod.
* Compare manual provisioning with dynamic Azure Disk and Azure Files provisioning.
* Explore Azure Container Storage version 1 replication with a separate MySQL sample.
* Clean up exercise storage while preserving unrelated cluster resources.

## Exercises

Use [Persistent storage on AKS]({{ site.baseurl }}{% link AKS_Workshop/6-Storage/01.AKS_Storage.md %}) for the storage exercises:

1. [Choose your AKS cluster]({{ site.baseurl }}{% link AKS_Workshop/6-Storage/01.AKS_Storage.md %}#choose-your-aks-cluster): Reuse an approved cluster or create a dedicated one using the lab's `$env:` variable format.

2. [Prepare the storage exercise]({{ site.baseurl }}{% link AKS_Workshop/6-Storage/01.AKS_Storage.md %}#prepare-the-storage-exercise): Get this module's manifests, check the CSI drivers and create `storagelab`.

3. [Manually provision an Azure Disk]({{ site.baseurl }}{% link AKS_Workshop/6-Storage/01.AKS_Storage.md %}#lab-1-manually-provision-an-azure-disk): Connect a disk through a PV and PVC, then verify its data after pod replacement.

4. [Manually provision an Azure file share]({{ site.baseurl }}{% link AKS_Workshop/6-Storage/01.AKS_Storage.md %}#lab-2-manually-provision-an-azure-file-share): Mount shared files from multiple NGINX pods.

5. [Dynamically provision an Azure Disk]({{ site.baseurl }}{% link AKS_Workshop/6-Storage/01.AKS_Storage.md %}#lab-3-dynamically-provision-an-azure-disk): Request storage through a StorageClass and observe its reclaim policy. You can start here after preparation without completing the static labs.

6. [Dynamically provision Azure Files (optional)]({{ site.baseurl }}{% link AKS_Workshop/6-Storage/01.AKS_Storage.md %}#lab-4-dynamically-provision-azure-files-optional): Use the separate Microsoft Learn example with a custom StorageClass.

7. [Replicated local NVMe (optional)]({{ site.baseurl }}{% link AKS_Workshop/6-Storage/01.AKS_Storage.md %}#lab-5-replicated-local-nvme-with-azure-container-storage-optional): Configure Azure Container Storage version 1, deploy its separate MySQL sample and verify data after a controlled pod relocation.

8. [Clean up the storage exercise]({{ site.baseurl }}{% link AKS_Workshop/6-Storage/01.AKS_Storage.md %}#clean-up-the-storage-exercise): Remove only this module's resources, including retained storage and optional node pools.
