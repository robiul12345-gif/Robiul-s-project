function run_webcam_detection()
% RUN_WEBCAM_DETECTION runs real-time face detection using webcam
% Requires: MATLAB Support Package for USB Webcams
%
% Press Ctrl+C or close the figure to stop.

    % Check if webcam is available
    try
        camList = webcamlist();
        if isempty(camList)
            fprintf('  No webcam found. Skipping live detection.\n');
            return;
        end
    catch
        fprintf('  Webcam toolbox not installed. Skipping live detection.\n');
        fprintf('  (Install: Add-Ons > MATLAB Support Package for USB Webcams)\n\n');
        return;
    end

    fprintf('  Webcam found! Starting live face detection...\n');
    fprintf('  Close the figure window to stop.\n\n');

    cam = webcam(1);
    faceDetector = vision.CascadeObjectDetector();

    fig = figure('Name', 'Live Face Detection - Close to Stop', ...
                 'NumberTitle', 'off');

    while ishandle(fig)
        frame = snapshot(cam);
        grayFrame = rgb2gray(frame);
        bbox = step(faceDetector, grayFrame);

        if ~isempty(bbox)
            frame = insertShape(frame, 'Rectangle', bbox, ...
                                'Color', 'green', 'LineWidth', 3);
            frame = insertText(frame, [bbox(:,1), max(bbox(:,2)-22,1)], ...
                               repmat({'Face'}, size(bbox,1), 1), ...
                               'FontSize', 14, 'BoxColor', 'green', ...
                               'BoxOpacity', 0.7, 'TextColor', 'white');
        end

        imshow(frame);
        title(sprintf('Faces Detected: %d', size(bbox,1)), ...
              'FontSize', 12, 'FontWeight', 'bold');
        drawnow;
    end

    clear cam;
    fprintf('  Live detection stopped.\n');
end
