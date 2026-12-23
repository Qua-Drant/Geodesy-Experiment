# Geodesy-Experiment

MATLAB scripts that clip global grid data (e.g. GRACE) to a region boundary and map it with m_map.

把全球格网数据（如 GRACE 质量变化）裁剪到 `.bln` 边界围成的区域内，再用 m_map 画成地图。由于格网分辨率（1°）较粗，边界附近会有部分格点溢出或缺失，可以用 `expand_polygon` 把边界向外扩一圈后再裁剪。

效果图：

![1716258574929](image/README/1716258574929.png)

## 依赖

- **MATLAB R2022a 或更高版本**：脚本用到了 `clim`（R2022a 引入）。更早的版本可把 `clim` 改成 `caxis`。
- **m_map 绘图库**（第三方，不随本仓库分发）：用到 `m_proj`、`m_pcolor`、`m_plot`、`m_grid`。下载地址：<https://www.eoas.ubc.ca/~rich/map.html>。作者当时使用的 m_map 版本未记录。

## 文件说明

| 文件 | 作用 |
|---|---|
| `DrawSpecialArea.m` | 主脚本：读数据和边界 → 扩边界 → 裁剪格网 → 画图 |
| `read_bln.m` | 读取 `.bln` 边界文件，返回 1×K cell，每段是 N×2 矩阵 `[经度, 纬度]`；没有合法段时报错 |
| `expand_polygon.m` | 沿顶点法线方向把多边形外扩 `buffer_distance`（单位：度）；顶点顺时针、逆时针排列都向外扩 |
| `test.mat` | 示例数据（约 69 MB） |
| `liuyu_new.bln` | 示例边界（5717 个顶点，经度 102°–117°E、纬度 20°–27°N） |

## 运行步骤

1. 下载 m_map，在 MATLAB 中把它加入路径：`addpath('<m_map 所在目录>')`。
2. 把 MATLAB 当前目录切到本仓库根目录。
3. 按需修改 `DrawSpecialArea.m` 开头的参数区：
   - 数据：`data_file`、`data_var`、`time_index`、`data_scale`（默认取 `test.mat` 中 `grid_data_grace` 的第 1 个月，乘 100 后按 cm 显示），格网坐标 `lon`、`lat`；
   - 边界：`bln_file`，外扩距离 `buffer_distance`（度）；
   - 地图范围：`map_lon`、`map_lat`（墨卡托投影）；
   - 标题、色标：`title_string`、`colorbar_value`、`colorbar_unit`、`color_map`，窗口大小 `figure_position`。
4. 运行 `DrawSpecialArea`，得到类似上面的效果图。

## 示例数据 `test.mat`

| 变量 | 尺寸 | 含义 |
|---|---|---|
| `grid_data_grace` | 180 × 360 × 146 | 格网数据，第 3 维是时间（146 个月） |
| `time` | 146 × 1 | 小数年，2002.29 到 2015.54 |
| `str_year` | 1 × 146 cell | 年份字符串，'2002' 到 '2015' |
| `str_month` | 1 × 146 cell | 月份字符串，从 '04'（2002-04）到 '07'（2015-07） |

格网是 1° 分辨率，格点在格子中心：

- 行（第 1 维）是纬度，从北到南：`lat = 89.5:-1:-89.5`；
- 列（第 2 维）是经度，0–360 制：`lon = 0.5:359.5`。

换成自己的数据时，保证数据矩阵的行列与 `lat`、`lon` 对应即可；分辨率不同时同时修改脚本里的 `lon`、`lat`。

## `.bln` 边界文件格式

Golden Software（Surfer）的边界格式，纯文本：

```
5717
108.4675599	21.56576191
108.4632492	21.55778012
...
```

- 每一段以一行头部开始，第一个数是这一段的顶点数（后面可以有其他字段）；
- 接下来每行一个顶点：`经度 纬度`（空白分隔），经度与数据格网同为 0–360 制或在其范围内。

支持多段边界（如岛屿、飞地）：每段都会读入，分别外扩后取并集裁剪，并逐段画出轮廓。

## 许可证

本仓库代码以源码可见（source-available）协议 [MITNC-1.0（MIT + NO CLAUDE License）](LICENSE) 发布。m_map 是第三方库，适用其自身的许可条款，不随本仓库分发。
