# istio-configuration

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 0.1.0](https://img.shields.io/badge/AppVersion-0.1.0-informational?style=flat-square)

A Helm chart for configure Istio gateway

**Homepage:** <https://github.com/epam/dsdp-istio-configuration>

## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| DEV Team |  |  |

## Source Code

* <https://github.com/epam/dsdp-istio-configuration>

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://blob.istio.io/istio-release/charts | gateway | 1.26.8 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| certificate.kong.enabled | bool | `false` |  |
| destinationRule.trafficPolicy.tls.mode | string | `"ISTIO_MUTUAL"` |  |
| dnsWildcard | string | `"example.com"` |  |
| gateway.autoscaling.enabled | bool | `false` |  |
| gateway.name | string | `"istio-ingressgateway"` |  |
| gateway.resources.limits.memory | string | `"1Gi"` |  |
| gateway.resources.requests.memory | string | `"128Mi"` |  |
| gateway.service.type | string | `"ClusterIP"` |  |
| ingressGateway.tls.credentialName | string | `"istio-gateway-tls"` |  |
| ingressGateway.tls.enabled | bool | `true` |  |
| internalVirtualServices[0].name | string | `"bpms"` |  |
| internalVirtualServices[0].retries.attempts | int | `3` |  |
| internalVirtualServices[0].retries.perTryTimeout | string | `"10s"` |  |
| internalVirtualServices[0].retries.retryOn | string | `"connect-failure,gateway-error"` |  |
| internalVirtualServices[0].timeout | string | `"30s"` |  |
| internalVirtualServices[1].name | string | `"digital-document-service"` |  |
| internalVirtualServices[1].retries.attempts | int | `3` |  |
| internalVirtualServices[1].retries.perTryTimeout | string | `"10s"` |  |
| internalVirtualServices[1].retries.retryOn | string | `"connect-failure,gateway-error"` |  |
| internalVirtualServices[1].timeout | string | `"30s"` |  |
| internalVirtualServices[2].name | string | `"form-submission-validation"` |  |
| internalVirtualServices[2].retries.attempts | int | `3` |  |
| internalVirtualServices[2].retries.perTryTimeout | string | `"5s"` |  |
| internalVirtualServices[2].retries.retryOn | string | `"connect-failure,gateway-error"` |  |
| internalVirtualServices[2].timeout | string | `"15s"` |  |
| internalVirtualServices[3].name | string | `"user-settings-service-api"` |  |
| internalVirtualServices[3].retries.attempts | int | `3` |  |
| internalVirtualServices[3].retries.perTryTimeout | string | `"3s"` |  |
| internalVirtualServices[3].retries.retryOn | string | `"connect-failure,gateway-error"` |  |
| internalVirtualServices[3].timeout | string | `"10s"` |  |
| kongRedisTlsOrigination.caCertificates | string | `"/etc/redis-certs/cacert"` |  |
| kongRedisTlsOrigination.clientCertificate | string | `"/etc/redis-certs/cert"` |  |
| kongRedisTlsOrigination.enabled | bool | `false` |  |
| kongRedisTlsOrigination.host | string | `""` |  |
| kongRedisTlsOrigination.port | int | `6380` |  |
| kongRedisTlsOrigination.privateKey | string | `"/etc/redis-certs/key"` |  |
| kongRedisTlsOrigination.workloadSelectors[0].labels."app.kubernetes.io/name" | string | `"kong"` |  |
| kongRedisTlsOrigination.workloadSelectors[0].name | string | `"kong"` |  |
| kongRedisTlsOrigination.workloadSelectors[1].labels."app.kubernetes.io/name" | string | `"kong-admin-tools"` |  |
| kongRedisTlsOrigination.workloadSelectors[1].name | string | `"kong-admin-tools"` |  |
| mtls.mode | string | `"STRICT"` |  |
| networkPolicy.enabled | bool | `true` |  |
| networkPolicy.extraIngressFrom | list | `[]` |  |
| networkPolicy.gatewayPorts.http | int | `80` |  |
| networkPolicy.gatewayPorts.https | int | `443` |  |
| networkPolicy.ingressFrom[0].namespaceSelector.matchLabels."kubernetes.io/metadata.name" | string | `"ingress-nginx"` |  |
| networkPolicy.ingressFrom[0].podSelector.matchLabels."app.kubernetes.io/name" | string | `"ingress-nginx"` |  |
| portals.admin.admin | bool | `true` |  |
| portals.admin.enabled | bool | `true` |  |
| portals.admin.host | string | `"admin-tools-{{ .Release.Namespace }}.{{ .Values.dnsWildcard }}"` |  |
| portals.bp-admin.admin | bool | `true` |  |
| portals.bp-admin.enabled | bool | `true` |  |
| portals.bp-admin.host | string | `"bp-admin-portal-{{ .Release.Namespace }}.{{ .Values.dnsWildcard }}"` |  |
| portals.officer.enabled | bool | `true` |  |
| portals.officer.host | string | `"officer-portal-{{ .Release.Namespace }}.{{ .Values.dnsWildcard }}"` |  |
| portals.officer.public | bool | `true` |  |
| portals.strapi.admin | bool | `true` |  |
| portals.strapi.enabled | bool | `true` |  |
| portals.strapi.host | string | `"strapi-cms-{{ .Release.Namespace }}.{{ .Values.dnsWildcard }}"` |  |
| serviceEntries | list | `[]` |  |
| serviceMonitor.enabled | bool | `false` |  |
| serviceMonitor.interval | string | `"15s"` |  |
| serviceMonitor.kiali.enabled | bool | `false` |  |
| serviceMonitor.kiali.interval | string | `"15s"` |  |
| serviceMonitor.kiali.port | int | `15090` |  |
| serviceMonitor.kiali.scrapePath | string | `"/stats/prometheus"` |  |
| serviceMonitor.scrapePath | string | `"/actuator/prometheus"` |  |
| services | list | `[]` |  |
