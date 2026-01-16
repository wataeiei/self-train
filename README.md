## 前置条件

1. Python 3.8+
2. CUDA 支持的 GPU
3. 已激活的 conda 环境

## 步骤 1: 安装依赖


## 步骤 2: 设置 MLflow 实验

在运行实验之前，需要创建一个 MLflow 实验。**重要**: 实验名称必须与配置文件中的 `EXPERIMENT_NAME` 匹配。

对于 `arr_2024` 配置文件，实验名称是 `arr24-self-training`：

```bash
cd /mnt/disk1T/liyijuan/self-training-for-sample-efficient-active-learning-main
conda activate traffic
mlflow experiments create -n arr24-self-training
```


其他配置文件的实验名称：
- `arr_2024`: `arr24-self-training`
- `arr_2024_ablations`: `arr24-self-training-ablations`
- `arr_2024_classification_baseline`: `arr24-self-training-classification-baseline`
- `arr_2024_label_noise`: `arr24-self-training-label-noise`

## 步骤 3: 生成数据集

如果需要使用 DBPedia 数据集，需要先生成：

```bash
cd /mnt/disk1T/liyijuan/self-training-for-sample-efficient-active-learning-main
python data/create_dbp140k.py
```

## 步骤 4: 运行实验

**重要**: 确保已激活 conda 环境：
```bash
conda activate traffic
cd /mnt/disk1T/liyijuan/self-training-for-sample-efficient-active-learning-main
```

### 方法 1: 使用快速启动脚本（推荐）

```bash
./run_example.sh
```

### 方法 2: 手动运行

#### 查看所有可用参数

```bash
python -m active_learning_lab.experiments.active_learning.active_learning_runner -h
```

### 快速开始示例

运行一个自训练实验：

```bash
cd /mnt/disk1T/liyijuan/self-training-for-sample-efficient-active-learning-main
python -m active_learning_lab.experiments.active_learning.active_learning_runner \
  active_learning_lab.config.active_learning.self_training.arr_2024 \
  --dataset_name ag-news \
  --classifier_name transformer \
  --query_strategy random \
  --active_learner self-training \
  --active_learner_kwargs self_training_method=hast
```

### 参数说明

| 参数 | 可选值 |
|------|--------|
| `dataset_name` | ag-news, dbp-140k, imdb, trec |
| `classifier_name` | transformer (BERT), setfit-ext (SetFit) |
| `query_strategy` | lc-bt, cal, random |
| `self_training_method` | ust, actune, verips, nest, hast |

### 其他数据集示例

```bash
# IMDB 数据集
python -m active_learning_lab.experiments.active_learning.active_learning_runner \
  active_learning_lab.config.active_learning.self_training.arr_2024 \
  --dataset_name imdb \
  --classifier_name transformer \
  --query_strategy lc-bt \
  --active_learner self-training \
  --active_learner_kwargs self_training_method=hast

# TREC 数据集
python -m active_learning_lab.experiments.active_learning.active_learning_runner \
  active_learning_lab.config.active_learning.self_training.arr_2024 \
  --dataset_name trec \
  --classifier_name setfit-ext \
  --query_strategy cal \
  --active_learner self-training \
  --active_learner_kwargs self_training_method=ust
```

## 步骤 5: 查看结果

实验结果会保存在 `mlruns/[experiment_id]/` 目录中。您可以使用 MLflow UI 查看：

```bash
cd /mnt/disk1T/liyijuan/self-training-for-sample-efficient-active-learning-main
mlflow ui
```

然后在浏览器中打开 `http://localhost:5000` 查看结果。