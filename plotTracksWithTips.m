function plotTracksWithTips(T, trackList)

    figure;
    hold on;

    colors = lines(length(trackList));

    for i = 1:length(trackList)
        track = trackList(i);
        
        trackData = T(T.TrackNum == track, :);
        trackData = sortrows(trackData, 'Time');

        if isempty(trackData)
            continue;
        end
        
        plot(trackData.X, trackData.Y, ...
            '-', 'Color', colors(i,:), 'HandleVisibility', 'off');

        s = scatter(trackData.X, trackData.Y, ...
            20, colors(i,:), 'filled', ...
            'DisplayName', sprintf('Track %d', track));
 
        try            
            s.DataTipTemplate.DataTipRows = buildToolTipRows(trackData);
        catch ME            
            warning('Не удалось создать подсказки для трека %d: %s', track, ME.message);
        end

    end

    hold off;

    xlabel('X, km');
    ylabel('Y, km');
    title('Trajectories with DataTips');

    legend show;
    grid on;

end
