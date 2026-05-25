#!/bin/bash

NAMESPACE="$1"

if [ -z "$NAMESPACE" ]; then
  echo "Uso: $0 <namespace>"
  exit 1
fi

for DEPLOY in $(kubectl get deploy -n "$NAMESPACE" -o name); do
  echo "Ajustando $DEPLOY"

  kubectl get "$DEPLOY" -n "$NAMESPACE" -o json \
  | jq '
    .spec.template.spec.containers[].imagePullPolicy = "IfNotPresent"
  ' \
  | kubectl apply -f -
done

echo "Finalizado."
