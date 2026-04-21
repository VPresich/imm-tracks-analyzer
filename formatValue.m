function str = formatValue(v, digits)    
    if isempty(v) || (ischar(v) && strcmpi(v, 'None'))
        str = 'None';
        return;
    end
    if digits == -1        
        if isnumeric(v) || islogical(v)
            str = string(v);
        else
            str = char(v);
        end
    elseif digits == 0        
        str = sprintf('%d', round(str2double(string(v))));
    else        
        num = str2double(string(v));
        str = sprintf('%.*f', digits, num);
    end
end
