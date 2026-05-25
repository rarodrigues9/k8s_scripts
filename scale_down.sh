echo ''
echo '-------- | MODIFICADOR DE 'SCALE' DE DEPLOYMENTS | -------- '
echo ''
echo 'Formato da lista de Namespace: ns1 ns2 '
echo '---------------------------------------'
read -p 'Digite o nome do arquivo contendo a lista: ' LISTA
echo '---------------------------------------'
read -p 'Digite a escala desejada: ' REP


declare -a namespaces=(`cat $LISTA`)

for NAMESPACE in "${namespaces[@]}"; do
    deployments=$(kubectl get deployments -n $NAMESPACE -o=jsonpath='{.items[*].metadata.name}')
    for deployment in $deployments; do
      echo "Modificando | $deployment Réplicas | $REP"
      kubectl scale deployment $deployment --replicas=$REP -n $NAMESPACE
    done

done

echo ''
echo 'Concluído'
echo ''
