{{- define "pichamber.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "pichamber.fullname" -}}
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

{{- define "pichamber.selectorLabels" -}}
app.kubernetes.io/name: {{ include "pichamber.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{- define "pichamber.labels" -}}
{{ include "pichamber.selectorLabels" . }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}

{{- define "pichamber.image" -}}
{{- printf "%s:%s" .Values.image.repository (default .Chart.AppVersion .Values.image.tag) -}}
{{- end -}}

{{- define "pichamber.passwordSecretName" -}}
{{- default (include "pichamber.fullname" .) .Values.auth.uiPassword.existingSecret -}}
{{- end -}}

{{/* Claim name for a persistence entry. Args: (dict "root" $ "name" $name "volume" $volume) */}}
{{- define "pichamber.claimName" -}}
{{- default (printf "%s-%s" (include "pichamber.fullname" .root) .name) .volume.existingClaim -}}
{{- end -}}
