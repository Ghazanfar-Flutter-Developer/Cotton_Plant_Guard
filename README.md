# 🌱 Cotton Plant Guard

> **AI-powered Flutter application for detecting cotton leaf diseases using on-device deep learning.**

Cotton Plant Guard is a cross-platform Flutter application designed to help identify diseases in cotton plants from leaf images.

The application uses **TensorFlow Lite** to perform image classification directly on the device, allowing users to provide an image through the camera or gallery and receive a disease prediction along with treatment guidance.

---

## ✨ Features

* 📷 Capture cotton leaf images using the device camera
* 🖼️ Select leaf images from the device gallery
* 🧠 On-device disease detection using TensorFlow Lite
* 🌿 Classification across **8 categories**
* 🩺 Detects **6 cotton leaf diseases + healthy leaves + non_leafs**
* 💊 Provides disease-specific treatment guidance
* ⚡ Fast on-device inference
* 📱 Responsive Flutter user interface
* 🔄 Riverpod-based state management

---

## 🧠 Machine Learning

The application integrates a deep learning image-classification model using **TensorFlow Lite**.

### Classification

The model classifies cotton leaves into:

* 6 disease categories
* 1 healthy category
* non_leafs category

According to the project evaluation, the model achieved **97% overall accuracy** and can return a diagnosis in **under 3 seconds**.

---

## 🛠️ Tech Stack

| Technology          | Usage                             |
| ------------------- | --------------------------------- |
| **Flutter**         | Cross-platform mobile application |
| **Dart**            | Application development           |
| **TensorFlow Lite** | On-device image classification    |
| **Riverpod**        | State management                  |
| **Camera**          | Leaf image capture                |
| **Gallery**         | Image selection                   |
| **Deep Learning**   | Cotton disease classification     |

---

## 🔄 Application Flow

```text
Select / Capture Leaf Image
            ↓
     Image Preprocessing
            ↓
   TensorFlow Lite Model
            ↓
     Disease Prediction
            ↓
     Detection Result
            ↓
   Treatment Guidance
```


## 🎥 Demo

A complete demonstration of **Cotton Plant Guard** is available on my LinkedIn profile.

👉 **[Watch the Demo on LinkedIn](https://lnkd.in/p/dpKvp2kb)**

---

## 🚀 Getting Started

### Prerequisites

Before running the project, make sure you have:

* Flutter SDK installed
* Dart SDK
* Android Studio or VS Code
* An Android/iOS device or emulator

### Installation

Clone the repository:

```bash
git clone https://github.com/Ghazanfar-Flutter-Developer/cotton_plant_guard.git
```

Navigate to the project:

```bash
cd cotton_plant_guard
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

---

## 📂 Project Purpose

This project was developed as a **Flutter-based AI/ML mobile application** demonstrating how a deep learning image-classification model can be integrated into a mobile application for real-world agricultural use.

---

## 🔮 Future Improvements

Potential future improvements include:

* Expanding the disease dataset
* Improving model accuracy
* Adding more crop disease categories
* Providing richer treatment and prevention information
* Adding historical detection records
* Supporting additional languages

---

## 👨‍💻 Developer

**Ghazanfar Hussain**

Flutter Developer | Cross-Platform Mobile App Developer

* 🌐 [Portfolio](https://ghazanfar-flutter-developer.github.io/)
* 💼 [LinkedIn](https://www.linkedin.com/in/ghazanfar-flutter/)
* 🐙 [GitHub](https://github.com/Ghazanfar-Flutter-Developer)

---

⭐ If you find this project interesting, consider giving the repository a star.
