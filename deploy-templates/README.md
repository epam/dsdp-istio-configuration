# istio-configuration

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 0.1.0](https://img.shields.io/badge/AppVersion-0.1.0-informational?style=flat-square)

A Helm chart for configure Istio gateway

**Homepage:** <https://www.epam.com>

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| OSD-DDM |  |  |

## Source Code

* <https://github>

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://istio-release.storage.googleapis.com/charts | gateway | 1.26.8 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| dnsWildcard | string | `"example.com"` |  |
| gateway.autoscaling.enabled | bool | `false` |  |
| gateway.name | string | `"istio-ingressgateway"` |  |
| gateway.resources.limits.memory | string | `"1Gi"` |  |
| gateway.resources.requests.memory | string | `"128Mi"` |  |
| gateway.service.type | string | `"ClusterIP"` |  |
| serviceEntries | list | `[]` |  |
