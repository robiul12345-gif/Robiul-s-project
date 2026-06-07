function img = generate_test_image()
% GENERATE_TEST_IMAGE creates a simple synthetic grayscale test image
% with a face-like oval shape for demonstration purposes.

    img = uint8(200 * ones(300, 400, 3)); % light gray background

    % Draw a simple face-like ellipse (skin tone)
    [X, Y] = meshgrid(1:400, 1:300);
    cx = 200; cy = 150; rx = 80; ry = 100;
    faceRegion = ((X - cx).^2 / rx^2 + (Y - cy).^2 / ry^2) <= 1;

    % Fill face region with skin color
    img(:,:,1) = img(:,:,1) + uint8(faceRegion * 30);
    img(:,:,2) = img(:,:,2) - uint8(faceRegion * 50);
    img(:,:,3) = img(:,:,3) - uint8(faceRegion * 80);

    % Add eyes (dark circles)
    eyeL = ((X - 170).^2 + (Y - 130).^2) <= 100;
    eyeR = ((X - 230).^2 + (Y - 130).^2) <= 100;
    for c = 1:3
        channel = img(:,:,c);
        channel(eyeL) = 30;
        channel(eyeR) = 30;
        img(:,:,c) = channel;
    end

    % Add mouth (dark arc approximation)
    mouth = ((X - 200).^2 / 900 + (Y - 180).^2 / 100) <= 1 & Y > 180;
    for c = 1:3
        channel = img(:,:,c);
        channel(mouth) = 40;
        img(:,:,c) = channel;
    end
end
