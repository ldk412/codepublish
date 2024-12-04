#!/bin/bash

LABEL_SELECTOR="master"

echo "请输入实例ID前五位："
read POD_NAME


echo "============================"

echo "集群信息："
CLUSTER_INFO=$(kubectl  get cluster -A | grep "$POD_NAME")


NAMESPACE=$(echo "$CLUSTER_INFO" | awk '{print $1}')

# 查询具有特定标签的 Pod
echo "查询命名空间 $NAMESPACE 中所有 Pod 信息："


kubectl get pod -n "$NAMESPACE" --show-labels | grep $POD_NAME | grep he3pg.patroni/role

echo "============================"

POD_INFO=$(kubectl get pod -n "$NAMESPACE" --selector="apps.kubeblocks.he3pg.patroni/role=$LABEL_SELECTOR" | grep "$POD_NAME")

# 提取 Pod 名称和状态信息，假设输出的格式是空格分隔的,tail -n +2 跳过表头行（如果有），然后使用 while read -r line 逐行读取输出的每一行。
echo "$POD_INFO" | while read -r line; do

    # 使用 awk 提取第一个字段（Pod 名称）和第3个字段（Pod 状态）
    pod_name=$(echo "$line" | awk '{print $1}')
    pod_status=$(echo "$line" | awk '{print $3}')

    # 输出 Pod 名称和状态
    echo "Master  Pod 名称：$pod_name，状态：$pod_status"
    echo "开始删除Master  Pod : $pod_name"
    DELETE_MASTER=$(kubectl delete pod "$pod_name" -n "$NAMESPACE")
    echo "$DELETE_MASTER"
    echo "=========================="
done

echo "删除Master  Pod 成功，当前集群状态："
kubectl get pod -n "$NAMESPACE" --show-labels | grep $POD_NAME | grep he3pg.patroni/role

WAIT_SECOND=15
echo "等待$WAIT_SECOND秒后集群状态"
sleep $WAIT_SECOND

kubectl get pod -n "$NAMESPACE" --show-labels | grep $POD_NAME | grep he3pg.patroni/role

POD_INFO=$(kubectl get pod -n "$NAMESPACE" --selector="apps.kubeblocks.he3pg.patroni/role=$LABEL_SELECTOR" | grep "$POD_NAME")

echo "$POD_INFO" | while read -r line; do

    # 使用 awk 提取第一个字段（Pod 名称）和第3个字段（Pod 状态）
    pod_name=$(echo "$line" | awk '{print $1}')
    pod_status=$(echo "$line" | awk '{print $3}')

    # 输出 Pod 名称和状态
    echo "Master  Pod 名称：$pod_name，状态：$pod_status"
    echo "开始删除Master  Pod : $pod_name"
    DELETE_MASTER=$(kubectl delete pod "$pod_name" -n "$NAMESPACE")
    echo "$DELETE_MASTER"
    echo "=========================="
done

echo "删除Master  Pod 成功，当前集群状态："
kubectl get pod -n "$NAMESPACE" --show-labels | grep "$POD_NAME"| grep he3pg.patroni/role

echo "等待$WAIT_SECOND秒后集群状态"
sleep $WAIT_SECOND

kubectl get pod -n "$NAMESPACE" --show-labels | grep "$POD_NAME"| grep he3pg.patroni/role

#end