{{/*
Chart label.
*/}}
{{- define "knative-operator.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels applied to every resource.
*/}}
{{- define "knative-operator.labels" -}}
helm.sh/chart: {{ include "knative-operator.chart" . }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/name: knative-operator
app.kubernetes.io/instance: {{ .Release.Name }}
{{- with .Values.commonLabels }}
{{ toYaml . }}
{{- end }}
{{- end }}

{{/*
Namespace to deploy into.
*/}}
{{- define "knative-operator.namespace" -}}
{{- .Values.namespace | default "knative-operator" }}
{{- end }}

{{/*
knative-operator ServiceAccount name.
*/}}
{{- define "knative-operator.operatorSAName" -}}
{{- if .Values.serviceAccounts.operator.create }}
{{- .Values.serviceAccounts.operator.name | default "knative-operator" }}
{{- else }}
{{- required "serviceAccounts.operator.name is required when serviceAccounts.operator.create is false" .Values.serviceAccounts.operator.name }}
{{- end }}
{{- end }}

{{/*
operator-webhook ServiceAccount name.
*/}}
{{- define "knative-operator.webhookSAName" -}}
{{- if .Values.serviceAccounts.webhook.create }}
{{- .Values.serviceAccounts.webhook.name | default "operator-webhook" }}
{{- else }}
{{- required "serviceAccounts.webhook.name is required when serviceAccounts.webhook.create is false" .Values.serviceAccounts.webhook.name }}
{{- end }}
{{- end }}

{{/*
Render image reference, preferring digest over tag.
Usage: include "knative-operator.image" (dict "repo" .Values.operator.image.repository "digest" .Values.operator.image.digest "tag" .Values.operator.image.tag "appVersion" .Chart.AppVersion)
*/}}
{{- define "knative-operator.image" -}}
{{- $repo := .repo -}}
{{- if .digest -}}
{{- printf "%s@%s" $repo .digest -}}
{{- else if .tag -}}
{{- printf "%s:%s" $repo .tag -}}
{{- else -}}
{{- printf "%s:%s" $repo .appVersion -}}
{{- end -}}
{{- end }}
