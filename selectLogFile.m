function fullpath = selectLogFile()

    [filename, pathname] = uigetfile({'*.txt','Text Files (*.txt)'}, 'Select log file');

    if isequal(filename, 0)
        disp('User canceled file selection');
        fullpath = "";
        return;
    end

    fullpath = fullfile(pathname, filename);

end