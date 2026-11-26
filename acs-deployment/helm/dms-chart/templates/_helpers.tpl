{{/*
Expand the name of the chart.
*/}}
{{- define "dms-chart.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
*/}}
{{- define "dms-chart.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "dms-chart.labels" -}}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/part-of: {{ include "dms-chart.name" . }}
{{- end }}

{{/*
Component selector labels
*/}}
{{- define "dms-chart.selectorLabels" -}}
app.kubernetes.io/name: {{ include "dms-chart.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Build public base URL (omitting :80 for http and :443 for https)
*/}}
{{- define "dms-chart.publicUrl" -}}
{{- $proto := .Values.public.protocol | default "http" -}}
{{- $host := .Values.public.host | default "localhost" -}}
{{- $port := toString (.Values.public.port | default "8080") -}}
{{- if or (and (eq $proto "http") (eq $port "80")) (and (eq $proto "https") (eq $port "443")) (eq $port "") -}}
{{- printf "%s://%s" $proto $host -}}
{{- else -}}
{{- printf "%s://%s:%s" $proto $host $port -}}
{{- end -}}
{{- end }}

{{/*
Postgres secret name
*/}}
{{- define "dms-chart.postgresSecretName" -}}
{{- if .Values.postgres.auth.existingSecret -}}
{{- .Values.postgres.auth.existingSecret -}}
{{- else -}}
{{- printf "%s-postgres-secret" (include "dms-chart.fullname" .) -}}
{{- end -}}
{{- end }}

{{/*
Solr secret name
*/}}
{{- define "dms-chart.solrSecretName" -}}
{{- if .Values.solr6.existingSecret -}}
{{- .Values.solr6.existingSecret -}}
{{- else -}}
{{- printf "%s-solr-secret" (include "dms-chart.fullname" .) -}}
{{- end -}}
{{- end }}
