#!/bin/bash
# 快速启动脚本 - 运行自训练主动学习实验

# 进入项目目录
cd /mnt/disk1T/liyijuan/self-training-for-sample-efficient-active-learning-main

# 设置环境变量，确保使用正确的临时目录
export TMPDIR=/mnt/disk1T/liyijuan/active-learning-lab-v2-tmp
export TMP=/mnt/disk1T/liyijuan/active-learning-lab-v2-tmp
export TEMP=/mnt/disk1T/liyijuan/active-learning-lab-v2-tmp

# 检查并创建 MLflow 实验（如果不存在）
# 注意：实验名称必须与配置文件中的 EXPERIMENT_NAME 匹配
EXPERIMENT_NAME="arr24-self-training"
echo "检查/创建 MLflow 实验: $EXPERIMENT_NAME"

# 使用 Python 检查并创建实验（更可靠）
python << EOF
import mlflow
import sys

mlflow.set_tracking_uri('file:./mlruns')
experiment_name = "$EXPERIMENT_NAME"

try:
    # 尝试获取实验
    exp = mlflow.get_experiment_by_name(experiment_name)
    if exp is None:
        print(f"创建 MLflow 实验: {experiment_name}")
        exp_id = mlflow.create_experiment(experiment_name)
        print(f"实验创建成功，ID: {exp_id}")
    else:
        print(f"MLflow 实验 '{experiment_name}' 已存在 (ID: {exp.experiment_id})")
except Exception as e:
    if "already exists" in str(e).lower() or "UNIQUE constraint" in str(e):
        print(f"实验 '{experiment_name}' 已存在")
    else:
        print(f"创建实验时出错: {e}")
        sys.exit(1)
EOF

# 运行示例实验
# 这是一个快速示例，使用 ag-news 数据集和随机查询策略
python -m active_learning_lab.experiments.active_learning.active_learning_runner \
  active_learning_lab.config.active_learning.self_training.arr_2024 \
  --dataset_name ag-news \
  --classifier_name transformer \
  --query_strategy random \
  --active_learner self-training \
  --active_learner_kwargs self_training_method=hast \
  --runs 1 \
  --description "快速测试运行"

echo "实验完成！结果保存在 mlruns/ 目录中"

