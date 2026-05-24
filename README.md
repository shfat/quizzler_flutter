# 📱 Quizzler - True/False Quiz App

A modern, interactive True/False quiz application built with Flutter. Test your knowledge with interesting facts while tracking your performance with real-time visual feedback.

## 🎯 Project Overview

This is a practice project demonstrating core Flutter concepts including state management, custom classes, and interactive UI components. The app presents a series of True/False questions, tracks user answers visually, and provides detailed performance statistics upon completion.

## ✨ Features

- **13 Engaging Questions** - Interesting facts ranging from science to geography
- **Real-time Visual Feedback** - Green checkmarks for correct answers, red crosses for incorrect ones
- **Score Tracking** - Automatic calculation of correct/incorrect answers
- **Performance Statistics** - Final results with score percentage and personalized feedback
- **Restart Functionality** - Complete reset to play again
- **Modern UI** - Clean dark-themed interface with responsive buttons

## 📁 Project Structure

```
lib/
├── main.dart           # UI components and quiz flow logic
├── quiz_brain.dart     # Business logic and question bank
└── question.dart       # Question data model
```

## 📱 How to Play
1. Read the question displayed on screen
2. Click **TRUE** if you believe the statement is correct
3. Click **FALSE** if you believe the statement is incorrect
4. Watch the scorekeeper row fill with ✅ or ❌ icons
5. After answering all questions, view your:
    - Total correct answers
    - Total wrong answers
    - Final score percentage
    - Personalized performance message
6. Click **RESTART** to play again


## 🛠️ Technologies & Concepts Used

### Flutter & Dart
- **StatefulWidget** - Dynamic UI updates for score tracking
- **StatelessWidget** - Main app structure
- **setState()** - Real-time UI state management

### Dart Programming
- **Custom Classes** - `Question` model with named parameters
- **Lists** - Question bank and score keeper storage
- **Private Variables** - Encapsulation with `_questionNumber`, `_score`

### Architecture
- **Separation of Concerns** - UI (`main.dart`) separated from logic (`quiz_brain.dart`)
- **Model-View (MV)** pattern implementation

### 3rd Party Packages
- **rflutter_alert** - Custom alert dialogs with dynamic styling

### Key Features Implemented
- Score calculation (correct/wrong answers)
- Percentage-based performance evaluation
- Visual feedback (✅ green check / ❌ red cross)
- Quiz completion detection
- Restart functionality without app reload
