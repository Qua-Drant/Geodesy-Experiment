%% 参数区：换数据、换边界、换范围只需改这里
data_file      = 'test.mat';        % 数据文件
data_var       = 'grid_data_grace'; % 文件中的格网变量（行=纬度，列=经度，第 3 维=时间）
time_index     = 1;                 % 取第几个时间层
data_scale     = 100;               % 数据乘以该系数后再显示（原脚本按 cm 显示）
lon = 0.5:359.5;                    % 格网经度（列）
lat = 89.5:-1:-89.5;                % 格网纬度（行）

bln_file        = 'liuyu_new.bln';  % .bln 边界文件路径
buffer_distance = 1;                % 边界外扩距离（度）

map_lon = [100 120];                % 地图经度范围
map_lat = [16 30];                  % 地图纬度范围

title_string   = 'TitleString';
colorbar_value = 20;                % 色标范围 [-colorbar_value, colorbar_value]
colorbar_unit  = 'cm';                % 单位标注（脚本目前未使用，原样保留）
color_map      = 'jet';
figure_position = [0 0 1440 780];

%% 加载数据
S = load(data_file, data_var);
grid_data = S.(data_var)(:,:,time_index) * data_scale;

Bounds = read_bln(bln_file); % 1×K cell，每段是 N×2 的 [经度, 纬度]

% 设置图形窗口位置和大小
set(gcf,'position',figure_position);

% 创建经纬度网格
[LON, LAT] = meshgrid(lon, lat);

% 设置地图投影和显示范围
m_proj('Mercator', 'lon', map_lon, 'lat', map_lat);

% 逐段膨胀边界，判断每个网格点是否落在任一段膨胀后的多边形内
in_expanded = false(size(LON));
for k = 1:numel(Bounds)
    [boux_expanded, bouy_expanded] = expand_polygon(Bounds{k}(:,1), Bounds{k}(:,2), buffer_distance);
    in_expanded = in_expanded | inpolygon(LON, LAT, boux_expanded, bouy_expanded);
end

% 设置多边形和周围的点为有效值，其他点设置为 NaN
grid_data(~in_expanded) = NaN;

% 绘制颜色图
m_pcolor(LON, LAT, grid_data);
shading flat;

% 逐段绘制多边形轮廓线
hold on;
for k = 1:numel(Bounds)
    m_plot(Bounds{k}(:,1), Bounds{k}(:,2), 'k', 'LineWidth', 2);
end

% 设置网格和颜色条
m_grid('xtick', 6, 'ytick', 6, 'tickdir', 'in', 'xlabeldir', 'middle', ...
    'TickLength', 0.008, 'LineWidth', 1., 'FontName', 'Helvetica', 'FontSize', 15, 'fontweight', 'bold');
clim([-colorbar_value, colorbar_value]);
colormap(color_map);

% 添加标题
title(title_string, 'fontsize', 20, 'FontName', 'Helvetica', 'fontweight', 'bold');
