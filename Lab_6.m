%% Lab 6: Mini Project – Image Processing Pipeline
close all; clear; clc;

%% 1) Load your own image (object, face, landscape, etc.)
I_rgb = imread('Image.jpg');
I_gray = im2double(rgb2gray(I_rgb));

%% 2) Pre-process: noise removal (Median filter)
% Median filtering removes salt & pepper noise while preserving edges.
I_filt = medfilt2(I_gray, [3 3]);

%% 3) Enhance contrast
% Improves global visibility by stretching intensity levels.
I_enh = imadjust(I_filt, [0.2 0.8], [0 1]);

%% 4) Extract features (Edges using Canny detector)
% The Canny method finds sharp intensity transitions = object boundaries.
edges = edge(I_enh, 'Canny', [0.1 0.25]);

%% 5) Frequency-domain filtering (Low-pass)
% Demonstrate frequency-domain DSP: attenuate high frequencies → smoother image
F = fftshift(fft2(I_enh));
[M, N] = size(F);
[u, v] = meshgrid(-N/2:N/2-1, -M/2:M/2-1);

% Create a circular low-pass mask
radius = 60;  % adjust cutoff frequency
H = double(sqrt(u.^2 + v.^2) < radius);

% Apply filter and reconstruct image
I_lp = real(ifft2(ifftshift(F .* H)));

%% 6) Visualization
figure;
montage({I_gray, I_filt, I_enh, edges, I_lp}, 'Size', [1 5]);
title('Original | Denoised | Enhanced | Edges | Low-Pass result');

%% 7) Report (see below)
