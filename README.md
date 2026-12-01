# AKS_Lab

A facilitator led workshop for Modernizing Enterprise Apps with Containers and operating them on Azure Kubernetes Service.

The workshop site uses Jekyll and the Just-the-Docs theme. Start at [`index.md`](index.md),
read [About this workshop](about.md), or go directly to the
[prerequisites](appmod-lab/0-prerequisites/index.md).

## Preview locally

Install Ruby and Bundler, then run:

```sh
bundle install
bundle exec jekyll serve --livereload
```

Open <http://127.0.0.1:4000/AppMod-Lab/>. The `/AppMod-Lab` project path is
configured as `baseurl` in `_config.yml`; keep its capitalization when publishing
to GitHub Pages.