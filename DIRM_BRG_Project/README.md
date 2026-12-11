# DIRM-BRG offline construction benchmark

## 运行方式

1. 解压缩工程，MATLAB 的 Current Folder 切换到 `DIRM_BRG_Project`。
2. 执行 `results = run_benchmark;`。无需额外工具箱，建议 MATLAB R2018b 或更新版本。
3. 默认运行 16 组参数，每组独立计时 5 次。结果保存在 `results/`，重复运行会覆盖该目录中的三个结果文件。

```matlab
% 仅运行新增加的不等 token 组合
results = run_benchmark([2 8;8 2;4 12;12 4;5 15;15 5;10 20;20 10],5);
% 自定义输出目录和重复次数
results = run_benchmark([8 8;4 12;12 4],9,'results_compare');
% 仅执行小规模正确性检查
run_validation;
```

## 模型和基划分

沿用上一版已运行的模型，不改变网结构、释放条件或最小解释向量求解算法。初始标识为 M0 = n*p2 + m*p5，其中 n,m 分别为正整数。释放条件 M(p1)>=1 不变。t6 始终为显式变迁。

| 图 | 隐式变迁 | 显式变迁 |
|---|---|---|
| A-BRG 底层 BRG | t5 | t1,t2,t3,t4,t6 |
| BRG-1 | t4,t5 | t1,t2,t3,t6 |
| BRG-2 | t5 | t1,t2,t3,t4,t6 |

BRG-1 的静态观测映射将 t4 的标签 h 视为不可观测；BRG-2 保留 h。BRG-2 的拓扑与 A-BRG 的底层 BRG 一致，但两种方案分别独立构造，未复用其计算结果。BRG-1 仍压缩 t4，因此不是完整的 DIRM 估计器。

原始网图未包含在所提供的 LaTeX 文件中；工程沿用此前根据 Examples 1–3 还原、并经原始例子图规模验证的 Pre/Post（t1: p1->p2 为还原假设）。

## 工程结构

- `run_benchmark.m`: 实验入口
- `run_validation.m`: 单独执行验证
- `+dirm/+model/`: LPN 矩阵、参数化初始标识、基划分
- `+dirm/+graph/`: 最小解释向量、BRG 构造、A-BRG 增广、标识键
- `+dirm/+experiment/`: 默认参数、循环计时、结果导出
- `+dirm/+validation/`: 穷举最小解释向量、原例 release path、独立图规模核对
- `reference/`: 独立 Python 图规模验证脚本和已计算的参考 CSV（不包含计时数据）
- `results/`: MATLAB 运行产生的输出文件

`+` 开头的目录为 MATLAB package，保留目录名称即可，不需要手工逐层 addpath。

## 结果解释

- `V_base,E_base`: A-BRG 底层 BRG 的顶点、边数。
- `V_A,E_A`: 可达增广顶点、边数。
- `V_1,E_1,V_2,E_2`: 两个传统 BRG 的顶点、边数。
- `V_two,E_two`: 两个传统 BRG 的规模之和（独立图的合计，非实测字节数）。
- `Time_A_s`: 完整 A-BRG 构造时间，包括底层 BRG。
- `Time_1_s,Time_2_s`: 各传统 BRG 独立构造时间中位数。
- `Time_two_s`: 每次重复中 BRG-1 和 BRG-2 的时间之和的中位数，不一定等于两个单独中位数之和。
- `Time_ratio_A_over_two`: 小于 1 表示本次实验中的 A-BRG 构造时间较短。
- `raw_timings.csv`: 每次计时的原始数据；`environment.txt`: 运行环境与参数。

三种图统一使用相同的最小解释向量算法，轮换运行顺序。计时不含验证、显示、导出及基划分准备。默认 8 组 n=m 和 8 组 n!=m；交换 n,m 的成对设置保持总 token 数量不变。小规模例子 (1,1), (2,2), (2,3), (3,2) 使用穷举验证最小解释向量。参考 CSV 使用独立 Python 实现计算，MATLAB 每次运行后自动核对匹配参数的图规模。Python 参考脚本已经执行；本次工程重构未在 MATLAB 环境实测，构造时间由用户本机产生。

最小解释向量算法仅适用于本算例的无环 unit state-machine 隐式子网（每个库所最多一个隐式生产者），不能直接作为任意 Petri 网的通用 BRG 算法。本实验仅比较离线图构造，未实现 two-BRG 的额外信息释放跟踪、同步、checkpoint 管理及完整在线估计；不能据此声称整体算法性能或实际内存使用孰优。
