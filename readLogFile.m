function data = readLogFile()

fullpath = selectLogFile();

fid = fopen(fullpath, 'r');
    if fid == -1
        error("Cannot open file");
    end
    
if fid == -1
    error("Cannot open file");
end

% --- HEADER ---
headerLine = fgetl(fid);

keys = strsplit(headerLine, '\t', 'CollapseDelimiters', false);
keys = strtrim(keys);                 % убрать пробелы
keys = erase(keys, char(13));         % убрать \r

data = struct([]);
i = 1;

% --- DATA ---
while ~feof(fid)

    line = fgetl(fid);
    if ~ischar(line)
        continue;
    end

    parts = strsplit(line, '\t', 'CollapseDelimiters', false);

    % --- проверка совпадения колонок ---
    if length(parts) ~= length(keys)
        disp("⚠ mismatch:");
        disp(parts)
        continue;
    end

    % --- заполнение ---
    for k = 1:length(keys)
        key = keys{k};
        value = parts{k};

        val = convertValue(key, value);
        data(i).(key) = val;
    end

    i = i + 1;
end

fclose(fid);

end