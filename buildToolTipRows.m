function dtRows = buildToolTipRows(data, pointColors)    
    fields = { ...
        'X', 'X', 3; ...
        'Y', 'Y', 3; ...
        'Z', 'Z', 3; ...
        'probability', 'Probability', -1; ...
        'speed', 'Speed', 3; ...
        'Time', 'Time', 4; ...
        'IMMconsistentValue', 'IMM Consistent Value', -1; ...
        'Kde', 'Kde', -1; ...
        'KdeWeighted', 'KdeWeighted', -1; ...
        'Gaussian', 'Gaussian', -1; ...
        'GaussianWeighted', 'GaussianWeighted', -1; ...
        'EvaluationNum', 'EvaluationNum', 0; ... 
        'TrackConsistent', 'TrackConsistent', 0; ... 
        'VelocityConsistent', 'VelocityConsistent', 0; ...
        'IMMconsistent', 'IMM Consistent', 0 ...
    };
    
    numFields = size(fields, 1);
    numPoints = height(data);
    tempRows = cell(1, numFields + 1);    
    
    tNum = data.TrackNum(1); 
    headerStrings = strings(numPoints, 1);
    
    for j = 1:numPoints
        c = pointColors(j, :);        
        headerStrings(j) = sprintf('Track: %d  \\color[rgb]{%f,%f,%f}■■■', ...
                                    tNum, c(1), c(2), c(3));
    end   
   
    tempRows{1} = dataTipTextRow("", headerStrings);
    count = 1;

    for i = 1:numFields
        key = fields{i, 1};
        label = fields{i, 2};
        digits = fields{i, 3};

        if ismember(key, data.Properties.VariableNames)
            count = count + 1;
            val = data.(key); 

            if isnumeric(val) || islogical(val)
                numericVal = double(val);
            else
                numericVal = str2double(string(val));
            end 
            
            displayData = string(val);             
            isNum = ~isnan(numericVal);
            
            if any(isNum)                
                actualDigits = digits;
                if digits < 0, actualDigits = 2; end
                formatStr = sprintf('%%.%df', actualDigits);                
                displayData(isNum) = compose(formatStr, numericVal(isNum));
            end  
            tempRows{count} = dataTipTextRow(string(label) + ": ", displayData);
        end
    end    
   
    dtRows = [tempRows{1:count}]; 
end
