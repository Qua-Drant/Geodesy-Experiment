function boundaries = read_bln(filename)
% READ_BLN 读取 Golden Software .bln 边界文件
%   boundaries = read_bln(filename) 返回 1×K cell，每个元素是一段边界的
%   N×2 矩阵 [经度, 纬度]。文件里没有任何合法的段时报错。
    fid = fopen(filename, 'r');
    if fid == -1
        error('read_bln:open', '无法打开文件: %s', filename);
    end
    cleaner = onCleanup(@() fclose(fid));
    boundaries = {};

    while ~feof(fid)
        % 读取头部信息行，第一个字段是这一段的顶点数
        header = fgetl(fid);
        if ~ischar(header)
            break;
        end
        numPoints = str2double(strtok(header, sprintf(' \t,')));

        % 头部无效（空行等）时跳过
        if isnan(numPoints) || numPoints < 1
            continue;
        end

        % 读取点数据
        data = fscanf(fid, '%f %f', [2, numPoints]);

        % 只保留完整读到的段，追加到结果中
        if size(data, 2) == numPoints
            boundaries{end + 1} = data'; %#ok<AGROW>
        end

        % 跳过最后一个点所在行的剩余部分
        fgetl(fid);
    end

    if isempty(boundaries)
        error('read_bln:empty', '文件中没有合法的边界段: %s', filename);
    end
end
