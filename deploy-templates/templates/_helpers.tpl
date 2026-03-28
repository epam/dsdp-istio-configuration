{{- define "istio-configuration.name" }}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "istio-configuration.chart" }}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "istio-configuration.labels" }}
helm.sh/chart: {{ include "istio-configuration.chart" . }}
{{ include "istio-configuration.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{- define "istio-configuration.selectorLabels" }}
app.kubernetes.io/name: {{ include "istio-configuration.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "portal.default.host" }}
{{- $root := .root }}
{{- $portalName := .portalName }}
{{- printf "%s-%s.%s" $portalName $root.Release.Namespace $root.Values.dnsWildcard }}
{{- end }}

{{- define "admin-portal.url" -}}
{{ $host := (include "portal.default.host" (dict  "root" . "portalName" "admin-tools")) }}
{{- $host }}
{{- end }}

{{- define "mygov-biz-portal.url" -}}
{{ $host := (include "portal.default.host" (dict  "root" . "portalName" "mygov-biz-portal")) }}
{{- $host }}
{{- end }}

{{- define "officer-portal.url" -}}
{{ $host := (include "portal.default.host" (dict  "root" . "portalName" "officer-portal")) }}
{{- $host }}
{{- end }}

{{- define "mygov-business-portal.url" -}}
{{ $host := (include "portal.default.host" (dict  "root" . "portalName" "mygov-business-portal")) }}
{{- $host }}
{{- end }}

{{- define "strapi-cms.url" -}}
{{- printf "%s-%s.%s" "strapi-cms" .Release.Namespace .Values.dnsWildcard }}
{{- end }}

{{- define "mygov-biz-external.url" -}}
{{- printf "%s-%s.%s" "mygov-biz-external" .Release.Namespace .Values.dnsWildcard }}
{{- end }}
