# Lab-6_mini_project# 🧮 Lab 6: Mini Project – Image Processing Pipeline

## 🎯 Goal
The goal of this mini-project is to combine several **Digital Signal Processing (DSP)** concepts — filtering, frequency analysis, edge detection, and image enhancement — into one small image-processing pipeline.  
This project demonstrates how classic DSP ideas can be applied to digital images to improve their quality and extract meaningful information.

---

## 🧠 Overview
This pipeline performs:
1. Noise removal  
2. Contrast enhancement  
3. Edge detection  
4. Frequency-domain filtering (low-pass)  
5. Visualization of all processing stages  

---
## ⚙️ Pipeline Explanation
Step	Operation	Description	DSP Concept
1. Load & grayscale	rgb2gray	Converts RGB to grayscale for simpler processing.	Signal dimensionality reduction
2. Noise removal	medfilt2	Removes salt-and-pepper noise while preserving edges.	Spatial filtering (non-linear)
3. Contrast enhancement	imadjust	Expands intensity range from [0.2–0.8] to [0–1].	Amplitude scaling / normalization
4. Edge detection	edge(..., 'Canny')	Extracts regions with strong gradients.	High-pass filtering / differentiation
5. Frequency filter	fft2, ifft2	Applies a low-pass mask to remove high-frequency noise.	Frequency-domain filtering
6. Visualization	montage	Displays results side by side.	Comparative DSP analysis

## 7. 🔬 Discussion
✅ Improvements Observed

Smoother appearance after noise removal and low-pass filtering.

Sharper contrast and better visibility of object boundaries.

Edge map highlights key features in the image.

## ⚠️ Limitations

Parameters (thresholds, cutoff frequency) must be tuned manually.

Low-pass filtering can blur fine details.

Canny edge detection is sensitive to noise and lighting.

##💡 Possible Enhancements

Add a sharpening stage (high-pass filtering).

Apply adaptive histogram equalization (adapthisteq).

Use frequency-domain enhancement before edge extraction.

## 🧾 Conclusion

This experiment successfully demonstrates how DSP principles apply to image processing.
Each step — from filtering and enhancement to frequency analysis — contributes to improving and understanding the signal structure of an image.
The final pipeline provides a clear foundation for more advanced computer vision or image enhancement tasks.
