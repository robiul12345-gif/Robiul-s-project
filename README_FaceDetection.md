# Face Detection - MATLAB Project

## 📌 Project Overview
This project implements a **Face Detection** system using MATLAB.
It uses the **Viola-Jones Algorithm** (Cascade Object Detector) to detect
human faces in images and optionally via live webcam feed.

## 🧠 How It Works
1. Loads MATLAB's built-in face detector (Viola-Jones / Haar cascade)
2. Processes multiple images to detect faces
3. Draws green bounding boxes around detected faces
4. Optionally runs **live webcam detection** in real time

## 📁 Files
| File | Description |
|------|-------------|
| `face_detection_main.m` | Main script — run this to start |
| `generate_test_image.m` | Generates a synthetic test image |
| `run_webcam_detection.m` | Live real-time face detection via webcam |
| `README.md` | Project documentation |

## ▶️ How to Run
1. Open MATLAB
2. Set the project folder as your **Current Folder**
3. Run the main script:
```matlab
face_detection_main
```
4. Results shown:
   - 🟩 Green boxes around detected faces
   - Face count per image
   - Optional live webcam window

## 📊 Expected Output
- Annotated images with green rectangles on detected faces
- Console output showing number of faces per image
- (Optional) Real-time webcam face detection window

## 🛠️ Requirements
- MATLAB R2018b or later
- **Computer Vision Toolbox** (for `vision.CascadeObjectDetector`)
- **Image Processing Toolbox** (for `insertShape`, `insertText`)
- *(Optional)* MATLAB Support Package for USB Webcams (for live detection)

## 🔍 Algorithm Used
**Viola-Jones (Haar Cascade)** — a fast and reliable face detection algorithm that:
- Uses Haar-like features
- Trained on thousands of face/non-face images
- Works in real-time even on older hardware

## 👤 Author
MD ROBIUL ISLAM
GitHub: https://github.com/robiul12345-gif
