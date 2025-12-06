#!/bin/bash

OUTPUT_FILE="node_affinity_pods.txt"

> "$OUTPUT_FILE"

kubectl get pods -A --no-headers | while read line; do
    ns=$(echo "$line" | awk '{print $1}')
    pod=$(echo "$line" | awk '{print $2}')
    pod_yaml=$(kubectl get pod -n "$ns" "$pod" -o json 2>/dev/null)

    if echo "$pod_yaml" | jq -e '.spec.affinity.nodeAffinity.requiredDuringSchedulingIgnoredDuringExecution' &>/dev/null; then
        controller=$(echo "$pod_yaml" | jq -r '.metadata.ownerReferences[0].kind // "None"')
        controller_name=$(echo "$pod_yaml" | jq -r '.metadata.ownerReferences[0].name // "None"')
        # app_component=$(echo "$pod_yaml" | jq '.metadata.labels."app-component"')
        # application=$(echo "$pod_yaml" | jq '.metadata.labels.application')
        node_affinity=$(echo "$pod_yaml" | jq -c '.spec.affinity.nodeAffinity.requiredDuringSchedulingIgnoredDuringExecution')
        {
            echo "=========================================="
            echo "Namespace: $ns"
            echo "Pod: $pod"
            echo "Controller: $controller"
            echo "Controller Name: $controller_name"
            # echo "App Component: $app_component"
            # echo "Application: $application"
            echo "Node Affinity: $node_affinity"
            echo "=========================================="
        }  >> "$OUTPUT_FILE"
    fi
done