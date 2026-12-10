# Potato Leaf Disease Detection

**Detection of Potato Leaf Diseases Using Color and Texture Feature Extraction**

## 1. Project Overview

This project focuses on the detection and classification of potato leaf diseases using digital image processing, color feature extraction, texture analysis, and machine learning techniques.

The proposed approach combines HSV color descriptors and Gray-Level Co-occurrence Matrix (GLCM) texture features to classify potato leaves into three categories:

- Potato Early Blight
- Potato Late Blight
- Potato Healthy

The project is developed as part of the FPGA, VHDL and Digital Signal Processing module within the Master's programme in Computer Engineering and Embedded Systems (IISE).

## 2. Objectives

The main objectives are:

- Analyze potato leaf images from the PlantVillage dataset.
- Study image quality and image dimensions.
- Convert RGB images into the HSV color space.
- Extract statistical color features.
- Extract texture descriptors using GLCM.
- Combine color and texture features into a unified feature vector.
- Train and evaluate machine learning classifiers.
- Compare SVM, KNN and Random Forest.
- Select the best-performing classification model.
- Develop a Simulink model of the detection process.

## 3. Dataset

The project uses a filtered subset of the PlantVillage dataset containing potato leaf images.

**Dataset source:** [PlantVillage Dataset – Kaggle](https://www.kaggle.com/datasets/mohitsingh1804/plantvillage)

### Dataset distribution

| Class | Number of images |
|---|---:|
| Potato Early Blight | 1,000 |
| Potato Late Blight | 1,000 |
| Potato Healthy | 152 |
| **Total** | **2,152** |

- Image dimensions: 256 × 256 pixels.
- Three classification categories.
- The dataset is imbalanced, particularly the healthy class.

The original dataset is not included in this repository. Users must download it separately and organize the images according to the project scripts.

## 4. Methodology

The proposed processing pipeline consists of the following stages:

### 4.1 Image Analysis and Preprocessing

- Dataset analysis.
- Image quality assessment.
- Image dimension verification.
- Color space conversion.

### 4.2 HSV Color Feature Extraction

Six statistical color features are extracted from the HSV color space:

- Mean_H
- Mean_S
- Mean_V
- Std_H
- Std_S
- Std_V

### 4.3 Texture Feature Extraction

Texture information is extracted using the Gray-Level Co-occurrence Matrix (GLCM).

Four descriptors are calculated:

- Contrast
- Correlation
- Energy
- Homogeneity

### 4.4 Feature Fusion

The six color features and four texture features are combined into a single feature vector containing **10 features per image**.

### 4.5 Machine Learning Classification

Three classification algorithms are evaluated:

- Support Vector Machine (SVM) with RBF kernel.
- K-Nearest Neighbors (KNN), with k = 5.
- Random Forest, with 100 trees.

The dataset is divided using a stratified 80% training and 20% testing split.

## 5. Experimental Results

The classifiers are evaluated using Accuracy and Macro-F1 score.

| Classifier | Accuracy | Macro-F1 |
|---|---:|---:|
| SVM (RBF) | 96.28% | 93.97% |
| KNN (k=5) | 92.79% | 87.84% |
| Random Forest | 95.35% | 93.02% |

### Best-performing model

The SVM classifier achieves the best overall results:

- Accuracy: **96.28%**
- Macro-F1: **93.97%**

Therefore, SVM is selected as the final classification model.

## 6. MATLAB and Simulink Implementation

The project implementation is developed using MATLAB and Simulink.

### MATLAB

The MATLAB scripts cover:

- Dataset analysis.
- Image quality and dimension analysis.
- RGB-to-HSV color conversion.
- Color feature extraction.
- GLCM texture feature extraction.
- Feature fusion.
- Dataset splitting.
- SVM, KNN and Random Forest classification.
- Model comparison and visualization.

### Simulink

The repository includes the Simulink model:

`simulink/potato_disease_detection.slx`

The model is intended to represent the image-processing and classification pipeline.

### Prediction functions

- `predictPotatoIndex.m`: predicts the class index using the trained SVM model.
- `showDisease.m`: displays the corresponding disease classification.

**Note:** The project focuses on software modeling and simulation. No physical FPGA implementation is claimed.

## 7. Repository Structure

```text
plant-leaf-disease-detection/
│
├── data/
│
├── docs/
│
├── report/
│
├── results/
│   ├── figures/
│   ├── models/
│   └── tables/
│
├── simulink/
│   └── potato_disease_detection.slx
│
├── src/
│   └── matlab/
│       ├── dataset_analysis_01.m
│       ├── image_quality_02.m
│       ├── visualization_03.m
│       ├── image_dimensions_04.m
│       ├── color_conversion_05.m
│       ├── color_features_06.m
│       ├── texture_features_07.m
│       ├── feature_fusion_08.m
│       ├── dataset_split_09.m
│       ├── svm_classification_10.m
│       ├── knn_classification_11.m
│       ├── random_forest_12.m
│       └── model_comparison_13.m
│
├── predictPotatoIndex.m
├── showDisease.m
├── README.md
└── .gitignore
```

## 8. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| MATLAB | Image processing and machine learning |
| Simulink | System modeling and simulation |
| Image Processing Toolbox | Image analysis and feature extraction |
| Statistics and Machine Learning Toolbox | Classification algorithms |
| PlantVillage | Image dataset |
| Git | Version control |
| GitHub | Source code and project documentation |

## 9. Project Status

**Current status: MATLAB implementation and experimental evaluation completed; Simulink model included.**

The repository contains the MATLAB source code, extracted feature datasets, trained classification models, experimental results, visualizations, and the Simulink model.

The SVM classifier achieved the best performance among the three evaluated algorithms.

## 10. Academic Context

- **University:** Université Ibn Zohr
- **Institution:** Faculté des Sciences à Agadir – Centre d'Excellence IT
- **Programme:** Master d'Excellence – Ingénierie Informatique et Systèmes Embarqués (IISE)
- **Module:** FPGA, VHDL and Digital Signal Processing
- **Academic Year:** 2026–2027

**Project Team:**
- Elmir Nassima
- Harrat Abderrahim
- Elmenani Yassine

**Supervisor:** Pr. A. El Farnane
