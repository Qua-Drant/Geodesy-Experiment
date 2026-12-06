# REFACTOR_REPORT：Geodesy-Experiment

日期：2026-12-06｜分支：`refactor/auto-cleanup`（基于 `main` 的 `8114c1c`）｜只在本地，未推送

## 分类
归档展示（2024-05 课程作业，MATLAB 脚本 3 个，共 144 行）。

## 检查级别
L3：本机没有 MATLAB，也没有 Octave，无法运行或做语法检查。2026-12-06 Justin 决定放开 .m 改动，所有 .m 改动都**未在 MATLAB 中验证**，需要在有 MATLAB + m_map 的机器上运行 `DrawSpecialArea.m` 对比效果图。

## 已做（每项单独提交）
1. 重写 README：依赖（MATLAB ≥ R2022a、m_map）、文件说明、运行步骤、`test.mat` 变量与格网、`.bln` 格式。
2. 补 MIT LICENSE（Qua-Drant，2024），README 注明 m_map 为第三方库、不随仓库分发。
3. 删掉 `DrawSpecialArea.m` 的 `dbstop if error`。
4. `read_bln.m` 保留全部边界段（返回 cell），无合法段时报错；`DrawSpecialArea.m` 逐段外扩、取并集裁剪、逐段画轮廓。
5. `expand_polygon.m` 按有符号面积判断顶点方向，保证总是向外扩（示例 `liuyu_new.bln` 为顺时针，结果不变）。
6. `DrawSpecialArea.m` 的数据、边界、投影范围、色标改成脚本开头的参数区，默认值与原来一致。

## 不做
- 改写历史去掉 `test.mat`（约 69 MB）：需要强推，须 Justin 亲自决定。`test.mat` 是脚本唯一输入数据，保留。
