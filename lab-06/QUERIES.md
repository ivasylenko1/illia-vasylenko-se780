# Queries

I ran them on 19 December 2026, after sending test requests to both environments.

## 1. Error rate by environment

```promql
sum by (env) (rate(app_errors_total{student="ivasylenko1"}[10m]))
  / sum by (env) (rate(app_requests_total{student="ivasylenko1"}[10m]))
```

```
integration: 0.015
prod:        0
```

1.5% of the requests to integration failed, because I sent three wrong requests on purpose.

## 2. p95 latency by environment

```promql
histogram_quantile(0.95, sum by (le, env) (rate(app_request_seconds_bucket{student="ivasylenko1"}[10m])))
```

```
integration: 0.0379
prod:        0.0334
```

95% of the requests were faster than about 38 ms in integration and 33 ms in prod.

## 3. How long has each environment been running?

```promql
time() - max by (env) (process_start_time_seconds{student="ivasylenko1"})
```

```
integration: 248 seconds
prod:        185 seconds
```

Prod is 63 seconds younger, because it had to wait until I approve it.
