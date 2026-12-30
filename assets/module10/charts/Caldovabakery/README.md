# Caldova Bakery Helm chart

This optional chart deploys the Caldova Bakery container image. It is included
as a larger chart example and is not required for the standalone Helm lab app.
It does not install SQL Server, persistent storage or a database Secret.

Before installing, provision SQL Server and a Secret named `mssql` in the
release namespace. The Secret must contain `ConnectionStrings__BakeryDatabase`
with a working SQL Server connection string. Do not put credentials in chart
values or source control. The Secret name and key can be changed through
`database.secretName` and `database.connectionStringKey`.

From the repository root, for example:

```sh
helm lint assets/module10/charts/Caldovabakery --namespace caldova-namespace
helm template bakery assets/module10/charts/Caldovabakery \
  --namespace caldova-namespace --set service.type=ClusterIP
```

Only install after the database and Secret are ready. Create the namespace
first; Helm's `--namespace` selects the release namespace but does not create
it. The `namespace` value defaults to `caldova-namespace` and must match
`--namespace`. For another namespace, change both values or set `namespace` to
an empty string to use the Helm release namespace. Resources use release-scoped
names. Override `image.repository` and `image.tag` to use another image.

The Service defaults to `LoadBalancer` on port 8080. This
can expose the unauthenticated demo publicly and may incur cloud charges; use
`--set service.type=ClusterIP` for a private demo. A different host requires an
explicit `AllowedHosts` application environment override using `extraEnv`.
Restrict access to a trusted demo environment. For local access with
`ClusterIP`, use the port-forward command printed by Helm.

The app stores sessions in memory. Keep one replica and autoscaling disabled:
multiple replicas do not share carts or session state. The startup, readiness,
and liveness probes send `Host: localhost`; preserve that allowed host when
overriding `AllowedHosts`. The Helm test checks `/health` with the same header.
