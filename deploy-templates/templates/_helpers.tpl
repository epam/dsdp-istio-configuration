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
