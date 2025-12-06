#!/bin/bash

kubectl get pods -A --no-headers | while read line; do
    ns=$(echo "$line" | awk '{print $1}')
    pod=$(echo "$line" | awk '{print $2}')
    pod_yaml=$(kubectl get pod -n "$ns" "$pod" -o json)

    if echo "$pod_yaml" | jq -e '.spec.nodeSelector and .spec.nodeSelector != {"kubernetes.io/os": "linux"} and .spec.nodeSelector != {"nodeType": "slave"}' &>/dev/null; then
        controller=$(echo "$pod_yaml" | jq ".metadata.ownerReferences[0].kind")
        controller_name=$(echo "$pod_yaml" | jq ".metadata.ownerReferences[0].name")
        # app_component=$(echo "$pod_yaml" | jq '.metadata.labels."app-component"')
        # application=$(echo "$pod_yaml" | jq '.metadata.labels.application')
        node_selector=$(echo "$pod_yaml" | jq '.spec.nodeSelector')
        node_affinity=$(echo "$pod_yaml" | jq ".spec.affinity.nodeAffinity.requiredDuringSchedulingIgnoredDuringExecution")

        echo "=========================================="
        echo "Namespace: $ns"
        echo "Pod: $pod"
        echo "Controller: $controller"
        echo "Controller Name: $controller_name"
        # echo "App Component: $app_component"
        # echo "Application: $application"
        echo "Node Selector: $node_selector"
        echo "=========================================="
    fi
done