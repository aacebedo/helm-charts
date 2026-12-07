{{- define "paseo.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "paseo.fullname" -}}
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

{{- define "paseo.selectorLabels" -}}
app.kubernetes.io/name: {{ include "paseo.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}

{{- define "paseo.labels" -}}
{{ include "paseo.selectorLabels" . }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end -}}

{{- define "paseo.image" -}}
{{- printf "%s:%s" .Values.image.repository (default .Chart.AppVersion .Values.image.tag) -}}
{{- end -}}

{{- define "paseo.passwordSecretName" -}}
{{- default (include "paseo.fullname" .) .Values.auth.password.existingSecret -}}
{{- end -}}

{{/* Claim name for a persistence entry. Args: (dict "root" $ "name" $name "volume" $volume) */}}
{{- define "paseo.claimName" -}}
{{- default (printf "%s-%s" (include "paseo.fullname" .root) .name) .volume.existingClaim -}}
{{- end -}}
