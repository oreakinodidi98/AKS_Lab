# WorkshopPLUS Kubernetes Labs

A facilitator-led workshop for containerizing enterprise applications and
operating them on Azure Kubernetes Service (AKS).

Start at the [workshop index](AKS_Workshop/index.md), read
[About this workshop](about.md), or go directly to the
[prerequisites](AKS_Workshop/0-Prerequisites/index.md).

## Workshop files

* [Module overviews and guides](AKS_Workshop/)
* [Kubernetes sample manifests](assets/module2/)
* [Caldova Bakery application](assets/module3/README.md)

Module index pages are prepared for the workshop. Exercise instructions will be
updated later.

## Site paths

Workshop source lives under `AKS_Workshop`, with case-sensitive folder names.
For GitHub Pages project hosting from the
[AKS_Lab repository](https://github.com/oreakinodidi98/AKS_Lab), the site base path
is `/AKS_Lab`, and the workshop path is `/AKS_Lab/AKS_Workshop/`.
The [site configuration](_config.yml) uses the Just the Docs theme with a
left-hand module menu and a search box at the top. Expand **AKS Workshop** in
the menu to browse modules and their guides. Search covers workshop pages and
the Caldova Bakery application guide.

**Previous** and **Next** buttons at the bottom of each workshop page follow the
module overview, its guides, then the next module. **Workshop home** returns to
the module list. These links use the same `parent`, `grand_parent`, and
`nav_order` metadata as the sidebar, so new guides join the reading order
without editing adjacent pages.

## Publishing and previewing

In the repository's **Settings > Pages**, keep **Deploy from a branch** set to
**main** and **/ (root)**. Changes merged into `main` trigger a Pages build.
The published site is
[WorkshopPLUS Kubernetes Labs](https://oreakinodidi98.github.io/AKS_Lab/).
The displayed title does not change the repository name or URL.

For a local preview, install Ruby and Bundler, then run these commands from the
repository root:

```powershell
bundle install
bundle exec jekyll serve
```

Open `http://localhost:4000/AKS_Lab/`. Building requires internet access to
download the pinned remote theme.

To build and check the sidebar, Previous/Next links, and search without starting
a server:

```powershell
bundle exec jekyll build
pwsh -File .\Tests\Test-WorkshopSite.ps1 -SitePath .\_site
```