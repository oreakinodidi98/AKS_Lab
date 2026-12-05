---
title: Monitoring
description: Explore AKS control plane and application metrics with managed Prometheus and Grafana.
parent: AKS Workshop
has_children: true
nav_order: 7
---

# Monitoring

## Overview

Use Azure Monitor managed service for Prometheus and Azure Managed Grafana to explore AKS control plane and application metrics.

This module is independent of the earlier exercises. You can reuse an existing AKS cluster or create one for the lab. The monitoring reference app and its YAML come from a separate Microsoft repository; they do not depend on Caldova Bakery or the earlier application manifests.

## Learning objectives

* Enable managed Prometheus and control plane metrics.
* Import Grafana dashboards for the API server and etcd.
* Customize collection of a control plane metric.
* Deploy a reference app and scrape its metrics with a `PodMonitor`.

## Exercises

Use [AKS Monitoring]({{ site.baseurl }}{% link AKS_Workshop/7-Monitoring/01.AKS_Monitor.md %}) to complete the standalone exercise:

1. [Choose your AKS cluster]({{ site.baseurl }}{% link AKS_Workshop/7-Monitoring/01.AKS_Monitor.md %}#choose-your-aks-cluster): Reuse an existing cluster or create a new one.

2. [Enable managed Prometheus]({{ site.baseurl }}{% link AKS_Workshop/7-Monitoring/01.AKS_Monitor.md %}#enable-managed-prometheus): Use the existing Azure Monitor workspace or create and attach one.

3. [Connect Azure Managed Grafana]({{ site.baseurl }}{% link AKS_Workshop/7-Monitoring/01.AKS_Monitor.md %}#connect-azure-managed-grafana): Link the workspace and prepare to visualize its metrics.

4. [View control plane dashboards]({{ site.baseurl }}{% link AKS_Workshop/7-Monitoring/01.AKS_Monitor.md %}#view-control-plane-dashboards): Import and explore the API server and etcd dashboards.

5. [Customize a control plane metric]({{ site.baseurl }}{% link AKS_Workshop/7-Monitoring/01.AKS_Monitor.md %}#customize-a-control-plane-metric): Add a metric to the collection settings and display it in Grafana.

6. [Scrape the reference application]({{ site.baseurl }}{% link AKS_Workshop/7-Monitoring/01.AKS_Monitor.md %}#scrape-the-reference-application): Deploy the independent sample and inspect its metrics.

7. [Clean up the exercise]({{ site.baseurl }}{% link AKS_Workshop/7-Monitoring/01.AKS_Monitor.md %}#clean-up-the-exercise): Remove only resources created for this lab, preserving shared clusters and monitoring.
