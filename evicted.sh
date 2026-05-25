#!/bin/bash

declare -a namespaces=(`kubectl get pods -A --no-headers --field-selector='status.phase==Failed'|awk '{print $1}'|sort -u`)

echo ''
echo '-------- | APAGANDO PODS COM STATUS DE > EVICTED < | -------- '
echo ''

for NAMESPACE in "${namespaces[@]}"; do
        pods=$(kubectl get pods -n $NAMESPACE -o=jsonpath='{.items[*].metadata.name}' --field-selector="status.phase==Failed")
        for POD in $pods; do
                echo "Deletando ----|Pod > $POD ----| Namespace > $NAMESPACE"
                kubectl delete pods $POD -n $NAMESPACE
        done
done
echo ''
echo 'Concluído'
echo ''
