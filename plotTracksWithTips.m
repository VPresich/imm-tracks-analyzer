function plotTracksWithTips(T, trackList)    
    figure('Name', 'Trajectories Analyzer', 'NumberTitle', 'off');
    ax = axes;
    hold(ax, 'on');    
    lineColors = lines(length(trackList));

    for i = 1:length(trackList)
        track = trackList(i);
        
        trackData = T(T.TrackNum == track, :);
        trackData = sortrows(trackData, 'Time');

        if isempty(trackData)
            continue;
        end
        
        numPoints = height(trackData);
        pointColors = zeros(numPoints, 3); 
        pointSizes = zeros(numPoints, 1);  

        for j = 1:numPoints
            currentRow = trackData(j, :);            
           
            pointColors(j, :) = getPointColor(currentRow);           
           
            if string(currentRow.IMMconsistent) == "0"
                pointSizes(j) = 45; 
            else
                pointSizes(j) = 25;
            end
        end
        
        plot(ax, trackData.X, trackData.Y, '-', ...
            'Color', lineColors(i, :), ...
            'LineWidth', 1.5, ...
            'DisplayName', sprintf('Track %d', track));

        s = scatter(ax, trackData.X, trackData.Y, ...
            pointSizes, ...
            pointColors, ...
            'filled', ...
            'HandleVisibility', 'off');
       
        try
            s.DataTipTemplate.DataTipRows = buildToolTipRows(trackData, pointColors);
        catch ME
            warning('Errors in build tooltips for track %d: %s', track, ME.message);
        end
    end

    hold(ax, 'off');
    
    xlabel(ax, 'X, km');
    ylabel(ax, 'Y, km');
    title(ax, 'Trajectories Analysis (Consistency Colors)');
    
    grid(ax, 'on');
    legend(ax, 'show', 'Location', 'northeastoutside');    
   
    axis(ax, 'tight');    
    
    disableDefaultInteractivity(ax); 
    
end
