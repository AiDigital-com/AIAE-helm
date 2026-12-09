{{- define "aiae-screenshot-builder-api.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "aiae-screenshot-builder-api.labels" -}}
app.kubernetes.io/name: {{ include "aiae-screenshot-builder-api.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/component: backend
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version | replace "+" "_" }}
{{- end -}}

{{- define "aiae-screenshot-builder-api.selectorLabels" -}}
app.kubernetes.io/name: {{ include "aiae-screenshot-builder-api.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{- define "aiae-screenshot-builder-api.secretName" -}}
{{ include "aiae-screenshot-builder-api.name" . }}-secret
{{- end -}}
