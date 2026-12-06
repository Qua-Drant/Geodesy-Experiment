# REFACTOR_REPORT：Geodesy-Experiment

日期：2026-12-06｜分支：`refactor/auto-cleanup`（基于 `main` 的 `8114c1c`）｜只在本地，未推送

## 分类
归档展示（2024-05 课程作业，MATLAB 脚本 3 个，共 144 行）。

## 检查级别
L3：本机没有 MATLAB，也没有 Octave，无法运行或做语法检查。按方案 **不改代码**，本分支只有这份报告。

## 本次自动执行（最多 5 项）
无。L3 仓库禁止改代码。

## 高风险仅建议
1. **没有 LICENSE**：仓库公开但没有许可证，别人在法律上不能复用。是否补、补哪种由 Justin 决定，本次不自动添加。
2. **`test.mat`（约 69 MB）不能删**：它是 `DrawSpecialArea.m:5` `load('test.mat')` 的唯一输入数据，不是脏文件；不改写历史的话删了也不会让克隆变小。
3. **外部依赖没写清**：代码依赖 m_map 绘图库（`m_proj`、`m_pcolor`、`m_grid`），README 只提了一句，没有版本和安装方法；`clim` 需要 MATLAB R2022a 及以上。
4. **`read_bln.m` 只保留最后一段边界**：循环里 `boundaries = data'` 每段都覆盖前一段；文件里没有合法段时返回空 cell `{}`，调用方 `Bound(:,1)` 会报错。多段 .bln 文件结果会不对。
5. **`DrawSpecialArea.m:2` 的 `dbstop if error`** 是调试设置，会留在用户的 MATLAB 会话里；数据文件名、边界文件名和投影范围都写死在脚本里。

## 建议
不动代码，建议在 GitHub 上归档（只读展示）。如要继续维护，需先装 MATLAB 和 m_map 才能验证上面第 3–5 项。
