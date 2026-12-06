% 函数：扩展多边形
% buffer_distance 与坐标同单位（经纬度即为「度」）；无论顶点是顺时针还是
% 逆时针排列，都向多边形外侧扩展。
function [boux_expanded, bouy_expanded] = expand_polygon(boux, bouy, buffer_distance)
    % 计算多边形顶点数
    num_points = length(boux);

    % 有符号面积（鞋带公式）：> 0 为逆时针，此时左法线指向内侧，需要取反
    signed_area = sum(boux(:) .* circshift(bouy(:), -1) - circshift(boux(:), -1) .* bouy(:)) / 2;
    if signed_area > 0
        outward = -1;
    else
        outward = 1;
    end
    
    % 初始化扩展后的边界坐标
    boux_expanded = zeros(size(boux));
    bouy_expanded = zeros(size(bouy));
    
    % 循环计算每个顶点的扩展位置
    for i = 1:num_points
        % 当前点
        x0 = boux(i);
        y0 = bouy(i);
        
        % 前一个点
        if i == 1
            x_prev = boux(end);
            y_prev = bouy(end);
        else
            x_prev = boux(i - 1);
            y_prev = bouy(i - 1);
        end
        
        % 后一个点
        if i == num_points
            x_next = boux(1);
            y_next = bouy(1);
        else
            x_next = boux(i + 1);
            y_next = bouy(i + 1);
        end
        
        % 计算法线向量（平均前后两条边的法线）
        dx1 = x0 - x_prev;
        dy1 = y0 - y_prev;
        dx2 = x_next - x0;
        dy2 = y_next - y0;
        
        % 左法线向量（顺时针多边形时指向外侧）
        nx1 = -dy1;
        ny1 = dx1;
        nx2 = -dy2;
        ny2 = dx2;
        
        % 平均法线向量
        nx = (nx1 + nx2) / 2;
        ny = (ny1 + ny2) / 2;
        
        % 规范化法线向量
        norm_factor = sqrt(nx^2 + ny^2);
        nx = nx / norm_factor;
        ny = ny / norm_factor;
        
        % 计算扩展后的坐标（outward 保证朝外）
        boux_expanded(i) = x0 + outward * buffer_distance * nx;
        bouy_expanded(i) = y0 + outward * buffer_distance * ny;
    end
end