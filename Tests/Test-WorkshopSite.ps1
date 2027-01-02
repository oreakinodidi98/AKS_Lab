param(
    [Parameter(Mandatory)]
    [string] $SitePath
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$homeHtml = Get-Content -LiteralPath (Join-Path $SitePath 'index.html') -Raw
$siteBrand = [regex]::Match($homeHtml, '(?s)<a\b[^>]*class="[^"]*\bsite-title\b[^"]*"[^>]*>(.*?)</a>')
$brandText = [System.Net.WebUtility]::HtmlDecode(($siteBrand.Groups[1].Value -replace '<[^>]+>', '')).Trim()
if (-not $siteBrand.Success -or $brandText -cne 'Kubernetes lab') {
    throw 'The home page must display Kubernetes lab in the sidebar.'
}
$logoPath = '/AKS_Lab/assets/images/aks.svg'
if (-not $siteBrand.Value.Contains("src=`"$logoPath`"") -or
    [regex]::Matches($homeHtml, [regex]::Escape("src=`"$logoPath`"")).Count -ne 2 -or
    -not (Test-Path -LiteralPath (Join-Path $SitePath 'assets/images/aks.svg') -PathType Leaf)) {
    throw 'The AKS logo must resolve locally and appear in both the site header and home-page content.'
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
    'AKS_Workshop/0-Prerequisites/'
    'AKS_Workshop/1-Intro/'
    'AKS_Workshop/2-AKS/'
    'AKS_Workshop/3-Networking/'
    'AKS_Workshop/3-Networking/01.agc.html'
    'AKS_Workshop/3-Networking/02.ingress.html'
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
    'AKS_Workshop/8-Security/02.KubernetesRBAC.html'
    'AKS_Workshop/9-DevOps/'
    'AKS_Workshop/9-DevOps/01.AKS_DevOps.html'
    'AKS_Workshop/9-DevOps/02.AKS_helm.html'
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

$topTargets = [System.Collections.Generic.List[string]]::new()
$childrenByModule = @{}
$listDepth = 0
$currentModule = $null
foreach ($tag in [regex]::Matches($navigation.Value, '(?s)<(?<closing>/)?ul\b[^>]*>|<a\b[^>]*\bhref="(?<href>[^"]+)"[^>]*>')) {
    if ($tag.Groups['href'].Success) {
        $href = [System.Net.WebUtility]::HtmlDecode($tag.Groups['href'].Value)
        if ($listDepth -eq 1) {
            $topTargets.Add($href)
            $currentModule = $href
            $childrenByModule[$currentModule] = [System.Collections.Generic.List[string]]::new()
        }
        elseif ($listDepth -eq 2 -and $null -ne $currentModule) {
            $childrenByModule[$currentModule].Add($href)
        }
    }
    elseif ($tag.Groups['closing'].Success) {
        $listDepth--
    }
    else {
        $listDepth++
    }
}
$expectedTopTargets = @('about.html') + @($navigationTargets | Where-Object { $_.EndsWith('/') })
if ($topTargets.Count -ne $expectedTopTargets.Count) {
    throw 'The sidebar must show About this workshop and the ten modules, with no AKS Workshop wrapper or detached lessons.'
}
for ($index = 0; $index -lt $expectedTopTargets.Count; $index++) {
    if ($topTargets[$index] -cne "/AKS_Lab/$($expectedTopTargets[$index])") {
        throw "The sidebar has a misplaced top-level section: $($topTargets[$index])."
    }
}
foreach ($target in $navigationTargets | Where-Object { -not $_.EndsWith('/') -and $_ -ne 'about.html' }) {
    $moduleUrl = '/AKS_Lab/' + $target.Substring(0, $target.LastIndexOf('/') + 1)
    if (-not $childrenByModule.ContainsKey($moduleUrl) -or
        -not $childrenByModule[$moduleUrl].Contains("/AKS_Lab/$target")) {
        throw "A lesson must be nested directly under its module: $target."
    }
}

$aboutHtml = Get-Content -LiteralPath (Join-Path $SitePath 'about.html') -Raw
foreach ($anchor in @('workshop-modules', 'workshop-files', 'before-you-start')) {
    if (-not $aboutHtml.Contains("id=`"$anchor`"")) {
        throw "About this workshop is missing the migrated $anchor section."
    }
}
foreach ($target in $expectedTopTargets | Where-Object { $_ -ne 'about.html' }) {
    if (-not $aboutHtml.Contains("href=`"/AKS_Lab/$target`"")) {
        throw "The module list is missing from About this workshop: $target."
    }
}
$legacyOverview = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/index.html') -Raw
if (-not $legacyOverview.Contains('href="/AKS_Lab/about.html#workshop-modules"')) {
    throw 'The previous workshop-index URL must lead readers to the module list on About this workshop.'
}

$searchPath = Join-Path $SitePath 'assets/js/search-data.json'
$search = Get-Content -LiteralPath $searchPath -Raw | ConvertFrom-Json -AsHashtable
$architectureResults = @($search.Values | Where-Object { $_.doc -eq 'Kubernetes architecture' })
if ($architectureResults.Count -eq 0) {
    throw 'The search index must include the Kubernetes architecture guide.'
}
foreach ($entry in $search.Values) {
    if (($entry.url -split '[#?]', 2)[0] -eq '/AKS_Lab/AKS_Workshop/') {
        throw 'Search must not promote the superseded workshop overview.'
    }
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
    'AKS_Workshop/3-Networking/02.ingress.html'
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
    'AKS_Workshop/8-Security/02.KubernetesRBAC.html'
    'AKS_Workshop/9-DevOps/'
    'AKS_Workshop/9-DevOps/01.AKS_DevOps.html'
    'AKS_Workshop/9-DevOps/02.AKS_helm.html'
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
if ($scalingGuide -notmatch '(?s)<h1\b[^>]*>.*?AKS Scaling\s*</h1>' -or
    $scalingGuide.Contains('Module 4: AKS Scaling')) {
    throw 'The scaling exercise heading must be AKS Scaling without the old Module 4 prefix.'
}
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

$networkIndex = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/3-Networking/index.html') -Raw
$ingressGuide = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/3-Networking/02.ingress.html') -Raw
if (-not $networkIndex.Contains('href="/AKS_Lab/AKS_Workshop/3-Networking/02.ingress.html"')) {
    throw 'The Networking overview must link to the standalone Ingress guide.'
}
if (@($search.Values | Where-Object { $_.doc -eq 'Ingress' }).Count -eq 0) {
    throw 'The search index must include the standalone Ingress guide.'
}
foreach ($anchor in @(
    'choose-or-create-an-aks-cluster'
    'prepare-the-sample-applications'
    'install-the-ingress-controller'
    'route-traffic-to-the-applications'
    'add-tls-for-https'
    'important-notice-ingress-api-and-gateway-api'
    'clean-up'
)) {
    if (-not $ingressGuide.Contains("id=`"$anchor`"")) {
        throw "The Ingress guide is missing its exercise section: $anchor."
    }
}
foreach ($asset in @(
    'assets/module2/ingress/app1-namespace.yaml'
    'assets/module2/ingress/app1-deploy.yaml'
    'assets/module2/ingress/app1-svc.yaml'
    'assets/module2/ingress/app2-deploy.yaml'
    'assets/module2/ingress/app2-svc.yaml'
    'assets/module2/ingress/app-ingress.yaml'
    'assets/module2/TLS/namespace.yaml'
    'assets/module2/TLS/app1-tls-deploy.yaml'
    'assets/module2/TLS/app2-tls-deploy.yaml'
)) {
    if (-not $ingressGuide.Contains("href=`"/AKS_Lab/$asset`"") -or
        -not (Test-Path -LiteralPath (Join-Path $SitePath $asset) -PathType Leaf)) {
        throw "The Ingress guide links to a missing or incorrect asset: $asset."
    }
}
foreach ($image in @(
    'assets/images/ingress.png'
    'assets/images/publicipresource.png'
    'assets/images/helmingress.png'
    'assets/images/nginx.png'
)) {
    $imageUrl = '/AKS_Lab/' + $image
    if (-not $ingressGuide.Contains("src=`"$imageUrl`"") -or
        -not (Test-Path -LiteralPath (Join-Path $SitePath $image) -PathType Leaf)) {
        throw "The Ingress guide links to a missing or incorrect image: $image."
    }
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
$monitoringContent = [regex]::Match($monitoringGuide, '(?s)<main\b[^>]*>(.*?)</main>')
if (-not $monitoringContent.Success) {
    throw 'The monitoring guide has no main content.'
}
$monitoringImages = [regex]::Matches($monitoringContent.Groups[1].Value, '<img\b[^>]*>')
if ($monitoringImages.Count -eq 0) {
    throw 'The monitoring guide has no workshop images.'
}
foreach ($image in $monitoringImages) {
    $sourceMatch = [regex]::Match($image.Value, '\bsrc="([^"]*)"')
    if (-not $sourceMatch.Success -or [string]::IsNullOrWhiteSpace($sourceMatch.Groups[1].Value)) {
        throw 'The monitoring guide has an image without a source.'
    }
    $source = $sourceMatch.Groups[1].Value
    if (-not $source.StartsWith('/AKS_Lab/assets/images/', [StringComparison]::Ordinal)) {
        throw "The monitoring guide has an incorrect image path: $source."
    }
    $target = $source.Substring('/AKS_Lab/'.Length)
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

$rbacGuide = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/8-Security/02.KubernetesRBAC.html') -Raw
foreach ($anchor in @('choose-your-aks-cluster', 'prepare-the-exercise', 'lab-1-access-the-kubernetes-api', 'lab-2-read-a-key-vault-secret-with-workload-id', 'clean-up-the-exercise')) {
    $target = "/AKS_Lab/AKS_Workshop/8-Security/02.KubernetesRBAC.html#$anchor"
    if (-not $securityIndex.Contains("href=`"$target`"") -or -not $rbacGuide.Contains("id=`"$anchor`"")) {
        throw "The security overview has a missing or incorrect RBAC exercise link: $target."
    }
}
if (@($search.Values | Where-Object { $_.doc -eq 'Kubernetes RBAC and Workload ID' }).Count -eq 0) {
    throw 'The search index must include the standalone Kubernetes RBAC and Workload ID guide.'
}

$devopsIndex = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/9-DevOps/index.html') -Raw
$devopsGuide = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/9-DevOps/01.AKS_DevOps.html') -Raw
foreach ($anchor in @(
    'choose-your-aks-cluster'
    'prepare-the-student-repository'
    'prepare-the-namespace-and-registry'
    'configure-azure-sign-in-and-permissions'
    'configure-github-actions'
    'build-and-deploy-the-app'
    'verify-and-update-the-app'
    'clean-up-the-exercise'
    'files-used-in-this-exercise'
)) {
    $target = "/AKS_Lab/AKS_Workshop/9-DevOps/01.AKS_DevOps.html#$anchor"
    if (-not $devopsIndex.Contains("href=`"$target`"") -or -not $devopsGuide.Contains("id=`"$anchor`"")) {
        throw "The DevOps overview has a missing or incorrect exercise link: $target."
    }
}
foreach ($asset in @(
    'assets/module3/Dockerfile'
    'assets/module9/aks_workshop_ci.yaml'
    'assets/module9/aks_workshop_cd.yaml'
    'assets/module9/app-deploy.yaml'
    'assets/module9/bakery-pvc.yaml'
)) {
    if (-not $devopsGuide.Contains("href=`"/AKS_Lab/$asset`"") -or
        -not (Test-Path -LiteralPath (Join-Path $SitePath $asset) -PathType Leaf)) {
        throw "The DevOps guide links to a missing or incorrect asset: $asset."
    }
}
if (@($search.Values | Where-Object { $_.doc -eq 'Build and deploy with GitHub Actions' }).Count -eq 0) {
    throw 'The search index must include the standalone GitHub Actions guide.'
}
$helmGuide = Get-Content -LiteralPath (Join-Path $SitePath 'AKS_Workshop/9-DevOps/02.AKS_helm.html') -Raw
if (-not $devopsIndex.Contains('href="/AKS_Lab/AKS_Workshop/9-DevOps/02.AKS_helm.html"')) {
    throw 'The DevOps overview must link to the standalone Helm guide.'
}
if (@($search.Values | Where-Object { $_.doc -eq 'Deploy with Helm' }).Count -eq 0) {
    throw 'The search index must include the standalone Helm guide.'
}
foreach ($anchor in @(
    'choose-an-aks-cluster'
    'install-helm'
    'explore-the-app-with-an-ai-assistant'
    'create-a-sample-chart'
    'understand-the-chart-files'
    'install-and-test-the-app'
    'upgrade-and-package-the-chart'
    'use-helm-in-cicd-optional'
    'clean-up'
)) {
    if (-not $helmGuide.Contains("id=`"$anchor`"")) {
        throw "The Helm guide is missing its exercise section: $anchor."
    }
}
foreach ($asset in @(
    'assets/module10/charts/helm-demo/Chart.yaml'
    'assets/module10/charts/helm-demo/values.yaml'
    'assets/module10/charts/helm-demo/templates/configmap.yaml'
    'assets/module10/charts/helm-demo/templates/deployment.yaml'
    'assets/module10/charts/helm-demo/templates/service.yaml'
    'assets/module10/charts/Caldovabakery/README.md'
    'assets/module10/charts/Caldovabakery/values.yaml'
)) {
    if (-not $helmGuide.Contains("href=`"/AKS_Lab/$asset`"") -or
        -not (Test-Path -LiteralPath (Join-Path $SitePath $asset) -PathType Leaf)) {
        throw "The Helm guide links to a missing or incorrect asset: $asset."
    }
}

Write-Output "Workshop site validation passed: AKS branding, top-level module sections and nested lessons, migrated overview, $($readingOrder.Count) reading-order pages, networking, ingress, storage, monitoring, security, RBAC and DevOps links and assets, and $($search.Count) search entries."
