# Plant Leaf Disease Detection

**Color and Texture Feature Extraction for Plant Leaf Disease Detection**

## 1. Project Overview

This project focuses on the detection of plant leaf diseases through digital image processing and feature extraction techniques.

The proposed approach analyzes leaf images using two main types of characteristics:

- **Color features:** analysis of RGB and HSV color spaces and color histograms.
- **Texture features:** analysis of surface patterns using Gray-Level Co-occurrence Matrix (GLCM) and statistical texture descriptors.

The project is developed as part of the *FPGA, VHDL and Digital Signal Processing* module in the Master's programme in Computer Engineering and Embedded Systems (IISE).

## 2. Problem Statement

Plant diseases can affect agricultural production and plant health. Visual inspection is one way to identify symptoms, but manual diagnosis can be difficult and time-consuming.

This project aims to develop a digital image processing system capable of extracting relevant color and texture information from plant leaf images to distinguish healthy leaves from diseased leaves.

## 3. Project Objectives

The main objectives are:

- Acquire and analyze real images of plant leaves.
- Study the characteristics of the input image data.
- Apply image preprocessing and digital filtering techniques.
- Extract relevant color features.
- Extract texture features using GLCM.
- Develop a detection method based on the extracted features.
- Model the complete processing chain using MATLAB and Simulink.
- Compare MATLAB and Simulink simulation results.
- Study the effects of numerical quantization on processing accuracy.
- Evaluate the possibility of future hardware implementation.

## 4. Dataset

The project uses the PlantVillage dataset, which contains images of healthy and diseased plant leaves.

**Dataset source:**

[PlantVillage – Plant Disease Dataset (Kaggle)](https://www.kaggle.com/datasets/emmarex/plantdisease)

The dataset will be used for image acquisition, preprocessing, feature extraction and evaluation.

The original dataset is not included in this repository because of its size. Instructions for downloading and organizing the data will be provided in the `data/` directory.

## 5. Proposed Methodology

The processing chain is organized into the following stages:

### 5.1 Image Acquisition

Load plant leaf images from the PlantVillage dataset.

### 5.2 Image Preprocessing

Prepare the input images through operations such as:

- Image resizing.
- Color space conversion.
- Noise reduction.
- Image filtering.

### 5.3 Color Feature Extraction

Analyze color information using:

- RGB color components.
- HSV color space.
- Color histograms.
- Statistical color descriptors.

### 5.4 Texture Feature Extraction

Analyze leaf surface patterns using GLCM.

The extracted texture descriptors may include:

- Contrast.
- Correlation.
- Energy.
- Homogeneity.

### 5.5 Disease Detection

Combine the extracted features to distinguish healthy leaves from diseased leaves using an appropriate detection or classification method.

### 5.6 MATLAB and Simulink Modeling

Develop the processing algorithm in MATLAB and represent the processing chain in Simulink.

Compare the results obtained from both environments.

### 5.7 Quantization Analysis

Study the influence of numerical precision and quantization on the extracted features and detection results.

### 5.8 Hardware Implementation

Physical implementation on FPGA or another processor is optional and depends on hardware availability.

The main project validation will be performed through MATLAB and Simulink simulations.

## 6. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| MATLAB | Image processing and algorithm development |
| Simulink | Processing chain modeling and simulation |
| PlantVillage | Image dataset |
| Git | Version control |
| GitHub | Source code and project documentation |
| FPGA / VHDL | Optional hardware implementation |

## 7. Project Structure

```text
plant-leaf-disease-detection/
│
├── data/
│   └── README.md
│
├── src/
│   └── matlab/
│
├── simulink/
│
├── results/
│   ├── figures/
│   └── tables/
│
├── report/
│
├── docs/
│
├── README.md
├── .gitignore
└── LICENSE
```

## 8. Expected Results

The expected outputs include:

- Visualization of original and processed leaf images.
- Color histograms and image analysis results.
- Extracted color and texture descriptors.
- Healthy and diseased leaf detection results.
- MATLAB and Simulink simulation comparisons.
- Quantization analysis.
- A scientific report presenting the methodology and experimental results.

## 9. Project Status

**Current status:** Initial project setup.

The repository structure and version control workflow have been initialized.

The implementation and experimental validation will be carried out progressively.

## 10. Academic Context

**Module:** FPGA, VHDL and Digital Signal Processing  
**Programme:** Master II – Computer Engineering and Embedded Systems (IISE)  
**Academic Year:** 2026–2027

**Project Topic:** Plant Leaf Disease Detection through Color and Texture Feature Extraction.