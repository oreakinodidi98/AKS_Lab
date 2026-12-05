param(
    [Parameter(Mandatory)]
    [string] $SitePath
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$homeHtml = Get-Content -LiteralPath (Join-Path $SitePath 'index.html') -Raw
if ($homeHtml -notmatch '<a\b[^>]*class="[^"]*\bsite-title\b[^"]*"[^>]*>\s*WorkshopPLUS Kubernetes Labs\s*</a>') {
    throw 'The home page must display the workshop title in the sidebar.'
}
if ($homeHtml -notmatch '<input\b[^>]*id="search-input"') {
    throw 'The home page is missing the search input.'
}

$navigation = [regex]::Match($homeHtml, '(?s)<nav\b[^>]*id="site-nav".*?</nav>')
if (-not $navigation.Success) {
    throw 'The home page is missing the sidebar navigation.'
}

$navigationTargets = @(
    'about.html'
    'AKS_Workshop/'
    'AKS_Workshop/0-Prerequisites/'
    'AKS_Workshop/1-Intro/'
    'AKS_Workshop/2-AKS/'
    'AKS_Workshop/3-Networking/'
    'AKS_Workshop/3-Networking/01.agc.html'
    'AKS_Workshop/4-Scaling/'
    'AKS_Workshop/4-Scaling/01.AKS_scaling.html'
    'AKS_Workshop/5-Application/'
    'AKS_Workshop/5-Application/01.Kubernetes_objects.html'
    'AKS_Workshop/5-Application/02.AKS_deploy.html'
    'AKS_Workshop/6-Storage/'
    'AKS_Workshop/6-Storage/01.AKS_Storage.html'
    'AKS_Workshop/7-Monitoring/'
    'AKS_Workshop/7-Monitoring/01.AKS_Monitor.html'
    'AKS_Workshop/8-Security/'
    'AKS_Workshop/8-Security/01.AKS_Security.html'
    'AKS_Workshop/2-AKS/04.Kubernetes_AKS.html'
)
foreach ($target in $navigationTargets) {
    if (-not $navigation.Value.Contains("href=`"/AKS_Lab/$target`"")) {
        throw "The sidebar is missing the link to $target."
    }
    $fileTarget = if ($target.EndsWith('/')) { "${target}index.html" } else { $target }
    if (-not (Test-Path -LiteralPath (Join-Path $SitePath $fileTarget) -PathType Leaf)) {
        throw "The sidebar links to a missing page: $target."
    }
}

$searchPath = Join-Path $SitePath 'assets/js/search-data.json'
$search = Get-Content -LiteralPath $searchPath -Raw | ConvertFrom-Json -AsHashtable
$architectureResults = @($search.Values | Where-Object { $_.doc -eq 'Kubernetes architecture' })
if ($architectureResults.Count -eq 0) {
    throw 'The search index must include the Kubernetes architecture guide.'
}
foreach ($entry in $search.Values) {
    if (-not $entry.url.StartsWith('/AKS_Lab/', [StringComparison]::Ordinal)) {
        throw "A search result has the wrong site base path: $($entry.url)."
    }
    $target = [uri]::UnescapeDataString(($entry.url -split '[#?]', 2)[0].Substring('/AKS_Lab/'.Length))
    if ($target -eq '' -or $target.EndsWith('/')) {
        $target += 'index.html'
    }
    if (-not (Test-Path -LiteralPath (Join-Path $SitePath $target) -PathType Leaf)) {
        throw "Search links to a missing page: $($entry.url)."
    }
}

$readingOrder = @(
    ''
    'about.html'
    'AKS_Workshop/'
    'AKS_Workshop/0-Prerequisites/'
    'AKS_Workshop/0-Prerequisites/prerequisite-0-1-technical.html'
    'AKS_Workshop/0-Prerequisites/prerequisite-0-2-naming.html'
    'AKS_Workshop/1-Intro/'
    'AKS_Workshop/1-Intro/01.Intro.html'
    'AKS_Workshop/1-Intro/02.SetUp.html'
    'AKS_Workshop/2-AKS/'
    'AKS_Workshop/2-AKS/01.AppSetUp.html'
    'AKS_Workshop/2-AKS/02.Dockerfile.html'
    'AKS_Workshop/2-AKS/03.kubernetes_minikube.html'
    'AKS_Workshop/2-AKS/04.Kubernetes_AKS.html'
    'AKS_Workshop/3-Networking/'
    'AKS_Workshop/3-Networking/01.agc.html'
    'AKS_Workshop/4-Scaling/'
    'AKS_Workshop/4-Scaling/01.AKS_scaling.html'
    'AKS_Workshop/5-Application/'
    'AKS_Workshop/5-Application/01.Kubernetes_objects.html'
    'AKS_Workshop/5-Application/02.AKS_deploy.html'
    'AKS_Workshop/6-Storage/'
    'AKS_Workshop/6-Storage/01.AKS_Storage.html'
    'AKS_Workshop/7-Monitoring/'
    'AKS_Workshop/7-Monitoring/01.AKS_Monitor.html'
    'AKS_Workshop/8-Security/'
    'AKS_Workshop/8-Security/01.AKS_Security.html'
)
for ($index = 0; $index -lt $readingOrder.Count; $index++) {
    $target = $readingOrder[$index]
    $fileTarget = if ($target -eq '' -or $target.EndsWith('/')) { "${target}index.html" } else { $target }
    $html = Get-Content -LiteralPath (Join-Path $SitePath $fileTarget) -Raw
    $footer = [regex]::Match($html, '(?s)<nav\b[^>]*aria-label="Page navigation".*?</nav>')
    if (-not $footer.Success) {
        throw "The page is missing Previous/Next navigation: $fileTarget."
    }
    foreach ($direction in @(
        @{ Relation = 'prev'; Offset = -1 }
        @{ Relation = 'next'; Offset = 1 }
    )) {
        $links = @([regex]::Matches($footer.Value, '<a\b[^>]*>') |
            Where-Object { $_.Value -match "rel=`"$($direction.Relation)`"" })
        $adjacentIndex = $index + $direction.Offset
        if ($adjacentIndex -lt 0 -or $adjacentIndex -ge $readingOrder.Count) {
            if ($links.Count -ne 0) {
                throw "The reading-order boundary has an unexpected $($direction.Relation) link: $fileTarget."
            }
        }
        elseif ($links.Count -ne 1 -or
            -not $links[0].Value.Contains("href=`"/AKS_Lab/$($readingOrder[$adjacentIndex])`"")) {
            throw "The $($direction.Relation) link skips a page or has the wrong base path: $fileTarget."
        }
    }
}

$scalingIndex = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/4-Scaling/index.html') -Raw
$scalingGuide = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/4-Scaling/01.AKS_scaling.html') -Raw
foreach ($anchor in @('prepare-the-workshop-cluster', 'lab-1-node-auto-provisioning', 'lab-2-cluster-autoscaler', 'finish-the-module')) {
    $target = "/AKS_Lab/AKS_Workshop/4-Scaling/01.AKS_scaling.html#$anchor"
    if (-not $scalingIndex.Contains("href=`"$target`"") -or -not $scalingGuide.Contains("id=`"$anchor`"")) {
        throw "The scaling overview has a missing or incorrect exercise link: $target."
    }
}
if (-not $scalingGuide.Contains('src="/AKS_Lab/assets/images/node-list.png"') -or
    -not (Test-Path -LiteralPath (Join-Path $SitePath 'assets/images/node-list.png') -PathType Leaf)) {
    throw 'The scaling guide links to a missing node-list image.'
}

$storageIndex = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/6-Storage/index.html') -Raw
$storageGuide = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/6-Storage/01.AKS_Storage.html') -Raw
foreach ($anchor in @(
    'choose-your-aks-cluster'
    'prepare-the-storage-exercise'
    'lab-1-manually-provision-an-azure-disk'
    'lab-2-manually-provision-an-azure-file-share'
    'lab-3-dynamically-provision-an-azure-disk'
    'lab-4-dynamically-provision-azure-files-optional'
    'lab-5-replicated-local-nvme-with-azure-container-storage-optional'
    'clean-up-the-storage-exercise'
)) {
    $target = "/AKS_Lab/AKS_Workshop/6-Storage/01.AKS_Storage.html#$anchor"
    if (-not $storageIndex.Contains("href=`"$target`"") -or -not $storageGuide.Contains("id=`"$anchor`"")) {
        throw "The storage overview has a missing or incorrect exercise link: $target."
    }
}
foreach ($asset in @(
    'assets/images/windows-terminal.png'
    'assets/images/azlogin.jpg'
    'assets/images/subchoose.jpg'
    'assets/images/azure-resources.jpg'
    'assets/module7/disk-pv.yaml'
    'assets/module7/disk-pvc.yaml'
    'assets/module7/disk-pod.yaml'
    'assets/module7/azurefile-pv.yaml'
    'assets/module7/azurefile-pvc.yaml'
    'assets/module7/pvc-pod.yaml'
    'assets/module7/deployment.yaml'
    'assets/module7/azure-pvc.yaml'
    'assets/module7/azure-pod.yaml'
)) {
    if (-not ($storageGuide.Contains("href=`"/AKS_Lab/$asset`"") -or
        $storageGuide.Contains("src=`"/AKS_Lab/$asset`"")) -or
        -not (Test-Path -LiteralPath (Join-Path $SitePath $asset) -PathType Leaf)) {
        throw "The storage guide links to a missing or incorrect asset: $asset."
    }
}

$monitoringIndex = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/7-Monitoring/index.html') -Raw
$monitoringGuide = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/7-Monitoring/01.AKS_Monitor.html') -Raw
foreach ($anchor in @('choose-your-aks-cluster', 'enable-managed-prometheus', 'connect-azure-managed-grafana', 'view-control-plane-dashboards', 'customize-a-control-plane-metric', 'scrape-the-reference-application', 'clean-up-the-exercise')) {
    $target = "/AKS_Lab/AKS_Workshop/7-Monitoring/01.AKS_Monitor.html#$anchor"
    if (-not $monitoringIndex.Contains("href=`"$target`"") -or -not $monitoringGuide.Contains("id=`"$anchor`"")) {
        throw "The monitoring overview has a missing or incorrect exercise link: $target."
    }
}
$monitoringImages = [regex]::Matches($monitoringGuide, '<img\b[^>]*\bsrc="(/AKS_Lab/assets/images/[^"]+)"')
if ($monitoringImages.Count -eq 0) {
    throw 'The monitoring guide has no workshop images.'
}
foreach ($image in $monitoringImages) {
    $target = $image.Groups[1].Value.Substring('/AKS_Lab/'.Length)
    if (-not (Test-Path -LiteralPath (Join-Path $SitePath $target) -PathType Leaf)) {
        throw "The monitoring guide links to a missing image: $target."
    }
}

$securityIndex = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/8-Security/index.html') -Raw
$securityGuide = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/8-Security/01.AKS_Security.html') -Raw
foreach ($anchor in @('prepare-the-security-exercise', 'lab-1-mount-and-sync-a-key-vault-secret', 'lab-2-scan-and-patch-an-acr-image', 'clean-up-the-exercise')) {
    $target = "/AKS_Lab/AKS_Workshop/8-Security/01.AKS_Security.html#$anchor"
    if (-not $securityIndex.Contains("href=`"$target`"") -or -not $securityGuide.Contains("id=`"$anchor`"")) {
        throw "The security overview has a missing or incorrect exercise link: $target."
    }
}
foreach ($asset in @(
    'assets/images/key-vault-addon.png'
    'assets/images/aks-kv-identity.png'
    'assets/images/key-vault-not-auth.png'
    'assets/images/key-vault-secret.png'
    'assets/images/key-vault-env1.png'
    'assets/module8/spc.yaml'
    'assets/module8/pod-kv.yaml'
    'assets/module8/nginx-deployment.yaml'
)) {
    if (-not ($securityGuide.Contains("href=`"/AKS_Lab/$asset`"") -or
        $securityGuide.Contains("src=`"/AKS_Lab/$asset`"")) -or
        -not (Test-Path -LiteralPath (Join-Path $SitePath $asset) -PathType Leaf)) {
        throw "The security guide links to a missing or incorrect asset: $asset."
    }
}

Write-Output "Workshop site validation passed: sidebar links, $($readingOrder.Count) reading-order pages, storage, monitoring and security links and assets, and $($search.Count) search entries."
