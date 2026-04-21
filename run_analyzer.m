clc;
clear;
data = readLogFile();
dataTable = struct2table(data);
validTracks = getValidTracks(dataTable, 5);
plotTracksWithTips(dataTable, validTracks);
