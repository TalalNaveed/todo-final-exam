{{/*
Base name of the chart.
*/}}
{{- define "todo.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Fully qualified app name.
*/}}
{{- define "todo.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- $name := default .Chart.Name .Values.nameOverride -}}
{{- if contains $name .Release.Name -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}
{{- end -}}

{{/*
Common labels.
*/}}
{{- define "todo.labels" -}}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
app.kubernetes.io/name: {{ include "todo.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
{{- end -}}

{{/*
Component-scoped names.
*/}}
{{- define "todo.web.fullname" -}}
{{- printf "%s-web" (include "todo.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "todo.mongodb.fullname" -}}
{{- printf "%s-mongodb" (include "todo.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "todo.secretName" -}}
{{- printf "%s-secret" (include "todo.fullname" .) | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
MongoDB connection string (user:pass@host:port/db?authSource=admin).
*/}}
{{- define "todo.mongodb.url" -}}
{{- printf "mongodb://%s:%s@%s:%v/%s?authSource=admin" .Values.mongodb.auth.username .Values.mongodb.auth.password (include "todo.mongodb.fullname" .) .Values.mongodb.service.port .Values.web.env.databaseName -}}
{{- end -}}
