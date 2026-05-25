#!/bin/bash

NAMESPACES="$1"

if [ -z "$NAMESPACES" ]; then
  echo "Uso: $0 <namespace>"
  exit 1
fi

for NS in "${NAMESPACES[@]}"; do
  echo "Processando namespace: $NS"

  # Lista todos os ingresses do namespace
  INGRESSES=$(kubectl get ingress -n "$NS" -o jsonpath='{.items[*].metadata.name}')

  for ING in $INGRESSES; do
    echo "Verificando ingress: $ING"

    # Verifica se já tem ingressClassName definido
    CLASS=$(kubectl get ingress "$ING" -n "$NS" -o jsonpath='{.spec.ingressClassName}')

    if [ -z "$CLASS" ]; then
      echo "Adicionando ingressClassName=nginx no ingress $ING"

      kubectl patch ingress "$ING" -n "$NS" \
        --type='merge' \
        -p '{"spec":{"ingressClassName":"nginx"}}'

    else
      echo "Ingress $ING já possui ingressClassName=$CLASS"
    fi
  done
done
