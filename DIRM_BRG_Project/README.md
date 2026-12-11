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





