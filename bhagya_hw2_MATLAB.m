% Step 1: Load and convert images to grayscale
leftImageGray = rgb2gray(imread('viprectification_deskLeft.png'));  % Load and convert the left image to grayscale
rightImageGray = rgb2gray(imread('viprectification_deskRight.png')); % Load and convert the right image to grayscale

% Step 2: Show the grayscale images side by side
figure;  % Open a new figure window

% Show the left image on the left
subplot(1, 2, 1);  % Create a 1x2 grid and use the first section
imshow(leftImageGray);  % Display the left image
title('Left Image');  % Label the image

% Show the right image on the right
subplot(1, 2, 2);  % Use the second section in the 1x2 grid
imshow(rightImageGray);  % Display the right image
title('Right Image');  % Label the image

% Step 3: Find Harris corner points in both images
leftImageCorners = detectHarrisFeatures(leftImageGray);  % Detect corners in the left image
rightImageCorners = detectHarrisFeatures(rightImageGray);  % Detect corners in the right image

% Step 4: Extract features from detected corner points
[leftImageFeatures, validLeftCorners] = extractFeatures(leftImageGray, leftImageCorners);  % Extract features from left image corners
[rightImageFeatures, validRightCorners] = extractFeatures(rightImageGray, rightImageCorners);  % Extract features from right image corners

% Step 5: Match features between the two images
matchedIndices = matchFeatures(leftImageFeatures, rightImageFeatures);  % Find matches between image features

% Step 6: Get the matched points from matched indices
matchedPointsLeft = validLeftCorners(matchedIndices(:, 1), :);  % Retrieve matched points in the left image
matchedPointsRight = validRightCorners(matchedIndices(:, 2), :);  % Retrieve matched points in the right image

% Step 7: Show the matched features on both images
figure;  % Open a new figure window
showMatchedFeatures(leftImageGray, rightImageGray, matchedPointsLeft, matchedPointsRight);  % Show the matched points
title('Matched Features');  % Add a title

% Step 8: Display matched features side-by-side
figure;  % Open another figure window
showMatchedFeatures(leftImageGray, rightImageGray, matchedPointsLeft, matchedPointsRight, 'montage');  % Show images side-by-side with matched points
title('Matched Features (Side by Side)');  % Add a title
