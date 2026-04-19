function color = getPointColor(row)

    vImmConsistent = row.IMMconsistent;
    vVelocityConsistent = row.VelocityConsistent;
    vTrackConsistent = row.TrackConsistent;

    if vImmConsistent == "0"
        if vVelocityConsistent == "0" && vTrackConsistent ~= "0"
            color = [1 0.5 0];   % orange
            return;
        end

        if vTrackConsistent == "0" && vVelocityConsistent ~= "0"
            color = [0 0 1];     % blue
            return;
        end

        color = [1 0 0];         % red
        return;
    end

    if vImmConsistent == "None"
        color = [1 1 0];         % yellow
        return;
    end

    color = [0 1 0];             % green

end