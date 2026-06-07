% =========================================
% Face Detection using Viola-Jones Algorithm
% Author: MD ROBIUL ISLAM
% Description: Detects human faces in images
%              using MATLAB's built-in detector
% =========================================

clc;
clear;
close all;

fprintf('=== Face Detection Project ===\n\n');

%% Step 1: Create Face Detector
fprintf('Step 1: Loading Face Detector...\n');
faceDetector = vision.CascadeObjectDetector();
faceDetector.MergeThreshold = 4;
fprintf('  Face detector ready!\n\n');

%% Step 2: Load Sample Images
fprintf('Step 2: Loading sample images...\n');

% Use MATLAB built-in sample images
imageFiles = {'visionteam.jpg', 'office_2.jpg', 'peppers.png'};
validImages = {};

for i = 1:length(imageFiles)
    try
        img = imread(imageFiles{i});
        validImages{end+1} = img;
        fprintf('  Loaded: %s\n', imageFiles{i});
    catch
        % If built-in image not found, generate a test image
    end
end

% Always add a webcam-style demo with generated face-like image
fprintf('  Generating synthetic test image...\n');
validImages{end+1} = generate_test_image();

fprintf('  Total images to process: %d\n\n', length(validImages));

%% Step 3: Detect Faces in Each Image
fprintf('Step 3: Detecting faces...\n');

totalFaces = 0;
figure('Name', 'Face Detection Results', ...
       'NumberTitle', 'off', 'Position', [50, 50, 1000, 700]);

numImgs = length(validImages);
cols = 2;
rows = ceil(numImgs / cols);

for i = 1:numImgs
    img = validImages{i};

    % Convert to grayscale for detection
    if size(img, 3) == 3
        grayImg = rgb2gray(img);
    else
        grayImg = img;
    end

    % Detect faces
    bbox = step(faceDetector, grayImg);
    numFaces = size(bbox, 1);
    totalFaces = totalFaces + numFaces;

    fprintf('  Image %d: %d face(s) detected\n', i, numFaces);

    % Draw rectangles around detected faces
    if numFaces > 0
        annotated = insertShape(img, 'Rectangle', bbox, ...
                                'Color', 'green', 'LineWidth', 3);
        % Add label
        for j = 1:numFaces
            annotated = insertText(annotated, ...
                [bbox(j,1), max(bbox(j,2)-20, 1)], ...
                sprintf('Face %d', j), ...
                'FontSize', 14, 'BoxColor', 'green', ...
                'BoxOpacity', 0.7, 'TextColor', 'white');
        end
    else
        annotated = img;
        annotated = insertText(annotated, [10, 10], 'No face detected', ...
                               'FontSize', 14, 'BoxColor', 'red', ...
                               'BoxOpacity', 0.7, 'TextColor', 'white');
    end

    % Display
    subplot(rows, cols, i);
    imshow(annotated);
    title(sprintf('Image %d — %d Face(s) Found', i, numFaces), ...
          'FontSize', 10, 'FontWeight', 'bold');
end

sgtitle('Face Detection using Viola-Jones Algorithm', ...
        'FontSize', 14, 'FontWeight', 'bold');

fprintf('\n  Total faces detected across all images: %d\n\n', totalFaces);

%% Step 4: Live Webcam Demo (optional)
fprintf('Step 4: Webcam live detection (optional)...\n');
run_webcam_detection();

fprintf('=== Done! Check the figures for results. ===\n');
