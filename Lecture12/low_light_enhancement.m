%% Low-Light Image Enhancement
clear; clc; close all;
rng(42);

%% 1) Download pretrained network
dataDir = fullfile(tempdir, "Sony2025");

if ~exist(dataDir, "dir")
    mkdir(dataDir);
end

modelFile = fullfile(dataDir, ...
    "trainedLowLightCameraPipelineNet.mat");

if ~isfile(modelFile)
    fprintf("Downloading pretrained low-light model...\n");

    modelURL = "https://ssd.mathworks.com/supportfiles/" + ...
        "vision/data/trainedLowLightCameraPipelineDlnetwork.zip";

    zipFile = fullfile(dataDir, ...
        "trainedLowLightCameraPipelineDlnetwork.zip");

    websave(zipFile, modelURL);
    unzip(zipFile, dataDir);

    fprintf("Download complete.\n");
end

%% 2) Load pretrained network
load(modelFile, "netTrained");

%% 3) Read input image
I = imread("my_image.png");
I = im2single(imresize(I, [512 512]));

% Ensure three RGB channels
if size(I, 3) == 1
    I = repmat(I, 1, 1, 3);
end

%% 4) Prepare low-light image
% Original image is already dark
darkFactor = 1.0;
I_dark = I * darkFactor;

% Add minimal Gaussian noise
noiseVariance = 0.00001;

I_dark_noisy = imnoise(I_dark, ...
    "gaussian", 0, noiseVariance);

%% 5) Build approximate four-channel RAW input
% Preserve RGB color information
R = I_dark_noisy(:,:,1);
G = I_dark_noisy(:,:,2);
B = I_dark_noisy(:,:,3);

rawFake = cat(3, R, G, G, B);

%% 6) Convert input into dlarray
input = dlarray(rawFake, "SSCB");

% Use GPU if available
if canUseGPU
    input = gpuArray(input);
end

%% 7) Run pretrained neural network
out = predict(netTrained, input);

%% 8) Convert network output into normal image
out = gather(extractdata(out));
out = squeeze(out);

% Limit pixel values to valid range
out = min(max(out, 0), 1);

out = im2uint8(out);

%% 9) Improvement: Gamma correction
% Gamma below 1 increases brightness
gammaValue = 0.7;

out_improved = imadjust(out, [], [], gammaValue);

%% 10) Display comparison
fig = figure("Name", "Low-Light Image Enhancement", ...
    "Position", [100 100 1400 450]);

subplot(1,4,1);
imshow(I);
title("Original Image");

subplot(1,4,2);
imshow(I_dark_noisy);
title("Low-Light Input");

subplot(1,4,3);
imshow(out);
title("AI Enhanced");

subplot(1,4,4);
imshow(out_improved);
title("AI + Gamma Correction");

%% 11) Save results
imwrite(I_dark_noisy, "dark_noisy.png");
imwrite(out, "network_output.png");
imwrite(out_improved, "enhanced_result.png");

exportgraphics(fig, "comparison.png", ...
    "Resolution", 150);

fprintf("Processing complete.\n");
fprintf("All results saved successfully.\n");