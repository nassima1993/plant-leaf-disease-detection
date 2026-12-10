# Potato Leaf Disease Detection

**Detection of Potato Leaf Diseases Using Color and Texture Feature Extraction**

## 1. Project Overview

This project focuses on the detection and classification of potato leaf diseases using digital image processing, color feature extraction, texture analysis, and machine learning techniques.

The proposed approach combines HSV color descriptors and Gray-Level Co-occurrence Matrix (GLCM) texture features to classify potato leaf images into three categories:

- **Potato Early Blight**
- **Potato Late Blight**
- **Potato Healthy**

The project is developed as part of the FPGA, VHDL and Digital Signal Processing module within the Master's programme in Computer Engineering and Embedded Systems (IISE).

## 2. Problem Statement

Potato diseases can significantly affect agricultural production and plant health. Early identification of symptoms is important for reducing crop losses.

Manual visual inspection can be difficult and time-consuming. This project aims to develop an image-based classification system that extracts relevant color and texture information from potato leaf images to distinguish healthy leaves from diseased ones.

## 3. Project Objectives

The main objectives are:

- Analyze potato leaf images from the PlantVillage dataset.
- Study image quality and image dimensions.
- Convert RGB images into the HSV color space.
- Extract statistical color features.
- Extract texture descriptors using GLCM.
- Combine color and texture features into a unified feature vector.
- Train machine learning classification models.
- Compare SVM, KNN and Random Forest algorithms.
- Evaluate classification performance using Accuracy and Macro-F1.
- Select the best-performing classification model.
- Develop a Simulink model representing the detection process.

## 3. Dataset

The project uses a filtered subset of the PlantVillage dataset containing potato leaf images.

**Dataset source:** [PlantVillage Dataset – Kaggle](https://www.kaggle.com/datasets/mohitsingh1804/plantvillage)

### Dataset Distribution

| Class | Number of Images |
|---|---:|
| Potato Early Blight | 1,000 |
| Potato Late Blight | 1,000 |
| Potato Healthy | 152 |
| **Total** | **2,152** |

Dataset characteristics:

- Total images: 2,152.
- Image dimensions: 256 × 256 pixels.
- Number of classes: 3.
- The dataset is imbalanced, particularly the healthy class.

The original dataset is not included in this repository because of its size. It must be downloaded separately and organized according to the project scripts.

The original dataset is not included in this repository. Users must download it separately and organize the images according to the project scripts.

The proposed processing pipeline consists of the following stages.

### 5.1 Image Analysis and Preprocessing

The dataset is analyzed to understand its characteristics.

The preprocessing stage includes:

- Image quality assessment.
- Image dimension analysis.
- Color space conversion.
- Preparation of images for feature extraction.

### 5.2 HSV Color Feature Extraction

The RGB images are converted into the HSV color space to analyze color information.

Six statistical features are extracted:

- Mean_H
- Mean_S
- Mean_V
- Std_H
- Std_S
- Std_V

These features describe the average color information and its variation across the image.

### 5.3 Texture Feature Extraction Using GLCM

Texture information is extracted using the Gray-Level Co-occurrence Matrix (GLCM).

Four texture descriptors are calculated:

- **Contrast:** measures local intensity variation.
- **Correlation:** measures the relationship between neighboring pixel intensities.
- **Energy:** measures textural uniformity.
- **Homogeneity:** measures the closeness of elements in the GLCM to its diagonal.

### 5.4 Feature Fusion

The six HSV color features and four GLCM texture features are combined into a single feature vector.

Each image is represented by **10 numerical features**:

- 6 color features.
- 4 texture features.

### 5.5 Dataset Splitting

The dataset is divided into training and testing subsets using a stratified 80/20 split.

| Subset | Number of Images |
|---|---:|
| Training | 1,722 |
| Testing | 430 |
| **Total** | **2,152** |

The stratified strategy preserves the class distribution in both subsets.

### 5.6 Machine Learning Classification

Three classification algorithms are implemented and evaluated:

- **Support Vector Machine (SVM):** using an RBF kernel and ECOC classification.
- **K-Nearest Neighbors (KNN):** using k = 5.
- **Random Forest:** using 100 trees.

The classifiers are evaluated using Accuracy and Macro-F1 score.

## 6. Experimental Results

The experimental results obtained from the testing dataset are presented below.

### 6.1 Model Comparison

| Classifier | Accuracy | Macro-F1 |
|---|---:|---:|
| SVM (RBF) | **96.28%** | **93.97%** |
| KNN (k = 5) | 92.79% | 87.84% |
| Random Forest | 95.35% | 93.02% |

### 6.2 Selected Model

The SVM classifier achieves the best overall performance among the three evaluated algorithms.

- Accuracy: **96.28%**
- Macro-F1: **93.97%**

Therefore, SVM is selected as the final classification model.

### 6.3 Results Visualization

The repository includes visualizations of:

- Dataset class distribution.
- Model accuracy comparison.
- Model Macro-F1 comparison.
- Confusion matrices for the evaluated classifiers.

These results are available in the `results/figures/` and `results/tables/` directories.

## 7. MATLAB and Simulink Implementation

The project is implemented using MATLAB and Simulink.

### 7.1 MATLAB Implementation

The MATLAB scripts cover the complete processing workflow:

- Dataset analysis.
- Image quality assessment.
- Image dimension analysis.
- Color space conversion.
- HSV color feature extraction.
- GLCM texture feature extraction.
- Feature fusion.
- Dataset splitting.
- SVM classification.
- KNN classification.
- Random Forest classification.
- Model comparison and visualization.

### 7.2 Simulink Modeling

The repository includes the Simulink model:

`simulink/potato_disease_detection.slx`

It represents the image-processing and classification pipeline.

### 7.3 Prediction Functions

Two MATLAB functions support the prediction process:

- `predictPotatoIndex.m`: loads the trained SVM model and returns the predicted class index.
- `showDisease.m`: displays the corresponding potato leaf disease category.

The classification categories are:

1. Potato Early Blight.
2. Potato Late Blight.
3. Potato Healthy.

**Note:** The project focuses on MATLAB implementation and software modeling and simulation. No physical FPGA implementation is claimed.

## 8. Repository Structure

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
│   │   ├── dataset_distribution.png
│   │   ├── model_accuracy_comparison.png
│   │   └── model_macro_f1_comparison.png
│   │
│   ├── models/
│   │   ├── svm_model.mat
│   │   ├── knn_model.mat
│   │   └── random_forest_model.mat
│   │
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

## 9. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| MATLAB | Image processing and algorithm development |
| Simulink | System modeling and simulation |
| Image Processing Toolbox | Image analysis and feature extraction |
| Statistics and Machine Learning Toolbox | Machine learning classification |
| PlantVillage | Image dataset |
| Git | Version control |
| GitHub | Source code management and documentation |

## 10. Project Status

**Current status: MATLAB implementation and experimental evaluation completed; Simulink model included.**

The repository contains:

- MATLAB source code.
- Extracted color and texture features.
- Training and testing datasets.
- Trained classification models.
- Experimental results and visualizations.
- Simulink model.
- Prediction helper functions.

The SVM classifier achieved the best performance among the evaluated models, with an accuracy of 96.28% and a Macro-F1 score of 93.97%.

## 11. Academic Context

**University:** Université Ibn Zohr

**Institution:** Faculté des Sciences à Agadir – Centre d'Excellence IT

**Programme:** Master d'Excellence – Ingénierie Informatique et Systèmes Embarqués (IISE)

**Module:** FPGA, VHDL and Digital Signal Processing

**Academic Year:** 2026–2027

**Project Team:**
- Elmir Nassima
- Harrat Abderrahim
- Elmenani Yassine

**Supervisor:** Pr. A. El Farnane
