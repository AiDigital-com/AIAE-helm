{{- define "operational-hub-api.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "operational-hub-api.labels" -}}
app.kubernetes.io/name: {{ include "operational-hub-api.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/component: backend
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version | replace "+" "_" }}
{{- end -}}

{{- define "operational-hub-api.selectorLabels" -}}
app.kubernetes.io/name: {{ include "operational-hub-api.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{- define "operational-hub-api.secretName" -}}
{{ include "operational-hub-api.name" . }}-secret
{{- end -}}

{{/*
The pacing MCP server. Its own name and selector, never the API's: a pod
carrying the API's selector labels would join the API's Service and receive
Hub traffic.
*/}}
{{- define "operational-hub-api.mcpName" -}}
operational-hub-mcp
{{- end -}}

{{- define "operational-hub-api.mcpLabels" -}}
app.kubernetes.io/name: {{ include "operational-hub-api.mcpName" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/component: mcp
helm.sh/chart: {{ .Chart.Name }}-{{ .Chart.Version | replace "+" "_" }}
{{- end -}}

{{- define "operational-hub-api.mcpSelectorLabels" -}}
app.kubernetes.io/name: {{ include "operational-hub-api.mcpName" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{/*
The MCP server is rendered only while it is enabled AND an image is pinned: a
rollback to a release from before the MCP server unpins its image, and the
rest of the chart must still render.
*/}}
{{- define "operational-hub-api.mcpRendered" -}}
{{- if and .Values.mcp.enabled .Values.mcp.image.tag -}}true{{- end -}}
{{- end -}}
