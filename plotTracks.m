function plotTracks(T, trackList)

    figure;
    hold on;

    colors = lines(length(trackList));

    for i = 1:length(trackList)
        track = trackList(i);

        % --- выбрать данные трека ---
        trackData = T(T.TrackNum == track, :);
        trackData = sortrows(trackData, 'Time');

        if isempty(trackData)
            continue;
        end

        % --- линия ---
        plot(trackData.X, trackData.Y, ...
            '-', ...
            'Color', colors(i,:), ...
            'DisplayName', sprintf('Track %d', track));

        % --- точки ---
        scatter(trackData.X, trackData.Y, ...
            20, colors(i,:), 'filled');        

    end

    hold off;

    xlabel('X, km');
    ylabel('Y, km');
    title('Trajectories');

    legend show;
    grid on;

end