function validTracks = getValidTracks(dataTable, numPoints)

    % Group data by TrackNum
    [groupIndices, trackValues] = findgroups(dataTable.TrackNum);

    % Count number of points in each track
    counts = splitapply(@numel, dataTable.TrackNum, groupIndices);

    % Keep only tracks with number of points >= numPoints
    validTracks = trackValues(counts >= numPoints);

end