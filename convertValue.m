function val = convertValue(key, value)

    key = string(key);
    
    STRING_FIELDS = [ ...
        "CVpositive", "CVstable", "CApositive", "CAstable", ...
        "CTpositive", "CTstable", "Kde", "KdeWeighted", ...
        "Gaussian", "GaussianWeighted", "EvaluationNum", ...
        "IMMconsistentValue", "probability", "TrackConsistent", ...
        "VelocityConsistent", "IMMconsistent", "IMMpositive", ...
        "velocityOK", "speed" ...
    ];

    % --- NULL (как value is None в Python)
    if isempty(value)
        if any(key == STRING_FIELDS)
            val = "";
        else
            val = []; % ← аналог None
        end
        return;
    end

    trimmed = strtrim(value);
    
    % --- строка "None"
    if strcmp(string(trimmed), "None")
        if any(key == STRING_FIELDS)
            val = "None";
        else
            val = []; % ← НЕ NaN!
        end
        return;
    end

    % --- пустая строка
    if trimmed == ""
        if any(key == STRING_FIELDS)
            val = "";
        else
            val = [];
        end
        return;
    end

    % --- строковые поля
    if any(key == STRING_FIELDS)
        val = string(trimmed);
        return;
    end

    % --- числовые поля
    num = str2double(trimmed);
    
    if ~isnan(num)
        val = num;   % ВСЕГДА double
    else
        val = string(trimmed);
    end

end