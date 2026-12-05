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
    'AKS_Workshop/5-Application/'
    'AKS_Workshop/5-Application/01.Kubernetes_objects.html'
    'AKS_Workshop/6-Storage/'
    'AKS_Workshop/7-Monitoring/'
    'AKS_Workshop/8-Security/'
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
    'AKS_Workshop/5-Application/'
    'AKS_Workshop/5-Application/01.Kubernetes_objects.html'
    'AKS_Workshop/6-Storage/'
    'AKS_Workshop/7-Monitoring/'
    'AKS_Workshop/8-Security/'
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

Write-Output "Workshop site validation passed: sidebar links, $($readingOrder.Count) reading-order pages, and $($search.Count) search entries."
