---
title: Module 00 - Prepare for the workshop
description: Check the tools, permissions, network access, and safety boundaries for the workshop.
ms.topic: tutorial
parent: Prerequisites
grand_parent: AKS Workshop
nav_order: 1
---

## Goals

Create a repository for your work and check the access needed to provision a temporary Azure environment. Complete the access and quota checks with the facilitator before the workshop day.

## GitHub and local tools

You need:


* [Visual Studio Code](https://code.visualstudio.com/download) 
* [GitHub Copilot](https://code.visualstudio.com/docs/setup/copilot) 

* A Windows workstation with:
    * [Git for Windows](https://git-scm.com/install/windows).
    * [PowerShell 7.4 or later](https://learn.microsoft.com/powershell/scripting/install/install-powershell-on-windows), not Windows PowerShell 5.1.
    

* These command-line tools, available on your command path:
    * [Azure CLI 2.86.0 or later](https://learn.microsoft.com/cli/azure/install-azure-cli-windows).
    * [kubectl](https://kubernetes.io/docs/tasks/tools/install-kubectl-windows/) and [kubelogin](https://azure.github.io/kubelogin/install.html#windows).
    * [tar](https://learn.microsoft.com/windows/tar/), which is included with Windows; no separate download is needed.

* Access to the public dependencies and base images used by the applications, subject to your organization's network and software policies.

The examples use PowerShell and Windows paths on your own workstation.
You will need Docker afor the later modules .


Check the commands in a new PowerShell session:

```powershell
git --version
pwsh --version
mvn --version
az --version
kubectl version --client
kubelogin --version
psql --version
tar --version
```

Install or configure any missing tool using your organization's approved process.


## Sign in to GitHub Copilot

Use your own GitHub account with Copilot access. If you're already signed in to
Copilot in VS Code, you can skip these steps.

1. Open [GitHub](https://github.com) in your browser and sign in to your account.
2. In VS Code, select the **Accounts** icon and choose **Sign in to use Copilot**.
3. Choose the sign-in option for your account and follow the prompts to authorize VS Code. Follow your organization's sign-in process if you use a managed account.
4. Open Copilot Chat and confirm you can use it. Choose a model permitted by your organization; this workshop does not require a specific model.

[![GitHub Copilot sign-in window with GitHub, Google, Apple, and GHE.com options.]({{ '/assets/images/signintogithub.png' | relative_url }})]({{ '/assets/images/signintogithub.png' | relative_url }})

**What this shows:** An example GitHub Copilot sign-in prompt. Your options may
look different depending on your account and VS Code version. Select the image
to view it full size.

## Azure access and costs

Use a non-production Azure subscription in which you are authorized to create and
delete a new resource group and the following resources:

* An AKS Automatic cluster and its managed networking
* An ACR registry with ACR Tasks enabled
* An Azure Database for PostgreSQL flexible server
* A user-assigned managed identity and a federated identity credential

You also need permission to register or use the required resource providers, create
the AKS-to-ACR pull role assignment, read your signed-in Microsoft Entra user, and
create a database administrator and database. You need read access to the
AKS-managed node resource group and outbound IP resources, as well as access to the
Kubernetes API. An administrator may need to grant these permissions or perform
approved setup in advance. When the Azure CLI creates an AKS Automatic cluster, it
assigns the signed-in user the **Azure Kubernetes Service RBAC Cluster Admin** role.
Agree to that cluster-scoped access and the required role-assignment permissions
before the workshop.

Check with the customer that:

* The selected region supports AKS Automatic .
* The subscription has sufficient quota, resource-provider registration, and budget.
* You can reach the Kubernetes API and PostgreSQL from your workstation and access the registry and package sources required by ACR builds.
* You understand which monitoring workspaces AKS may create or reuse, who owns them, and whether their costs and resource groups are approved.
* Browser requests for the sample's external fonts and inventory images are allowed by your organization's policy.

If these conditions are not met, stop and agree an approved environment with the
facilitator.


## Create your workshop repository

1. On GitHub, create a new repository in an account or organization where you can run the workshop. Add a README when creating it so it has a default branch.

2. Copy your new repository's URL from **Code > HTTPS**. In Visual Studio Code, open the Command Palette with **Ctrl+Shift+P**, select **Git: Clone**, and paste the URL. Choose where to save it, then open the cloned repository when prompted. If you have already cloned your repository, open that folder instead.

3. Open a new terminal in VS Code with **Terminal > New Terminal** and select **PowerShell 7**. The terminal needs to be inside your cloned repository, not just on the GitHub website. If needed, use `Set-Location` to move into its folder:

   ```powershell
   Set-Location -LiteralPath 'C:\path\to\your\workshop-repository'
   ```

   Replace the example path with the folder on your computer. For example, if
   your prompt already shows `PS C:\Users\Student\AKS-Workshop>`, you
   are already in that folder and can skip this command.



## Download the workshop assets

Download the full `assets` folder now so the scripts, Kubernetes manifests,
images, and sample application are available before you start the modules.
Run the following in **PowerShell 7 from the root of the student repository you
just cloned**.

The commands use `Invoke-WebRequest` to download the
[AKS_Lab repository](https://github.com/oreakinodidi98/AKS_Lab) archive, then copy
only its `assets` folder into your repository. They leave your README and Git
history unchanged and remove the temporary download afterward.

```powershell
$ErrorActionPreference = 'Stop'
$repoRoot = (Get-Location).Path

if (-not (Test-Path -LiteralPath (Join-Path $repoRoot '.git'))) {
    throw 'Open PowerShell in the root of your cloned student repository, then retry.'
}
if (Test-Path -LiteralPath (Join-Path $repoRoot 'assets')) {
    throw 'An assets folder already exists. Keep your existing work; do not overwrite it.'
}

$downloadFolder = Join-Path ([System.IO.Path]::GetTempPath()) "aks-workshop-$([guid]::NewGuid())"
New-Item -ItemType Directory -Path $downloadFolder | Out-Null
$archive = Join-Path $downloadFolder 'AKS_Lab.zip'

try {
    Invoke-WebRequest `
        -Uri 'https://github.com/oreakinodidi98/AKS_Lab/archive/refs/heads/main.zip' `
        -OutFile $archive

    Expand-Archive -LiteralPath $archive -DestinationPath $downloadFolder
    Copy-Item -LiteralPath (Join-Path $downloadFolder 'AKS_Lab-main\assets') `
        -Destination $repoRoot -Recurse -Force
}
finally {
    Remove-Item -LiteralPath $downloadFolder -Recurse -Force
}
```

If an `assets` folder already exists, the commands stop instead of replacing it.
Skip the download if you already have the workshop files. If a download or copy
fails, read the error before retrying and preserve any files you have edited.

Confirm that the files are in your repository, not inside an extra
`AKS_Lab-main` folder:

```powershell
Get-Item -Path @(
    '.\assets\module1\ClassicSetup.ps1'
    '.\assets\module2\nginx.yaml'
    '.\assets\module3\CaldovaBakery.csproj'
)
git status --short
```

The downloaded folder should appear alongside your README. Review the files,
then use VS Code Source Control to commit and push them to your student
repository. Review scripts before running them; downloading the assets does
not create Azure resources.

## Checkpoint

You can identify your repository, selected subscription, resource owner, approved region,
network design, and cleanup owner. You have the tools and permissions for the modules
you will run, and the workshop `assets` folder is available in your repository.

[Next: naming]({{ site.baseurl }}{% link AKS_Workshop/0-Prerequisites/prerequisite-0-2-naming.md %}) |
[Workshop home]({{ site.baseurl }}{% link AKS_Workshop/index.md %})
