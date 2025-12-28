# AI Assistant 🤖

<div align="center">

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/OpenAI-412991?style=for-the-badge&logo=openai&logoColor=white)

Your intelligent AI companion powered by advanced language models.

[Features](#-features) • [Installation](#-installation) • [Usage](#-usage)

</div>

---

## 📖 Introduction
AI Assistant is a cross-platform mobile app that brings the power of advanced AI models (ChatGPT, DALL-E, Gemini) to your pocket. Have intelligent conversations, generate images, translate languages, and boost your productivity—all in one beautiful, easy-to-use interface.

---

## ✨ Features
### 🤖 AI Capabilities
- **Smart Conversations**: Context-aware chat with GPT-4, GPT-3.5, or Gemini
- **Image Generation**: Create stunning visuals with DALL-E
- **Multi-Language Translation**: Translate text instantly between 100+ languages
- **Code Assistant**: Write, debug, and explain code
- **Voice Input** Speak your questions naturally

### 💬 Chat Experience
- **Message History**: Access all your previous conversations
- **Export Chats**: Save conversations as text or PDF
- **Code Highlighting**: Beautiful syntax highlighting for code blocks
- **Copy & Share**: Easily copy responses or share them

### 🎨 Interface
- **Dark/Light Mode**: Easy on your eyes, day or night
- **Clean Design**: Minimal, distraction-free interface
- **Smooth Animations**: Fluid transitions and interactions
- **Customizable**: Adjust fonts, colors, and themes

### 🔐 Privacy & Security
- **Local Storage**: Conversations stored securely on your device
- **API Key Protection**: Your keys are encrypted
- **No Tracking**: Your data stays private

---

## 🛠️ Tech Stack
    # Core
    flutter: ^3.0.0
    dart: ^3.0.0
    
    # State Management
    flutter_bloc: ^latest          # State management
    equatable: ^latest             # Value equality
    
    # AI Integration
    http: ^latest                  # HTTP client
    dart_openai: ^latest           # OpenAI API
    
    # Storage
    hive: ^latest                  # Local database
    flutter_secure_storage: ^latest # Secure storage
    
    # UI
    google_fonts: ^latest          # Custom fonts
    flutter_markdown: ^latest      # Markdown rendering
    cached_network_image: ^latest  # Image caching
    lottie: ^latest               # Animations
    
    # Utilities
    speech_to_text: ^latest        # Voice input
    share_plus: ^latest            # Sharing

---

## 🚀 Installation
- Flutter SDK (3.0+)
- OpenAI API Key ([Get one here](https://platform.openai.com/api-keys))

## Setup
    # 1. Clone repository
    git clone https://github.com/zoh01/ai_assistant.git
    cd ai_assistant
    
    # 2. Install dependencies
    flutter pub get
    
    # 3. Run the app
    flutter run

## Configuration
1. Launch the app
2. Go to **Settings** → **API Keys**
3. Enter your OpenAI API key
4. Start chatting!

## 💡 Usage
### Basic Chat
    You: "Explain quantum computing simply"
    AI: "Quantum computing uses quantum mechanics..."
### Code Generation    
    You: "Write a Python function to reverse a string"
    AI: [Provides code with explanation]
### Image Creation
    You: "Generate an image of a sunset over mountains"
    AI: [Creates and displays the image]
### Translation
    You: "Translate 'Hello, how are you?' to French"
    AI: "Bonjour, comment allez-vous?"

---

## 📱 Screenshots

---

## 🏗️ Architecture

Built with **Clean Architecture** and **BLoC** pattern:

    lib/
    ├── features/
    │   ├── chat/           # Chat functionality
    │   ├── image/          # Image generation
    │   └── settings/       # App settings
    ├── core/
    │   ├── utils/          # Utilities
    │   └── constants/      # Constants
    └── main.dart

---

## 🗺️ Roadmap
-  ✅ GPT-4 & GPT-3.5 integration
-  ✅ DALL-E image generation
-  ✅ Voice input
-  📋 Multiple AI model support (Claude, Gemini)
-  📋 Conversation folders
-  📋 Cloud sync
-  📋 Custom AI personas

---

## 🤝 Contributing
### Contributions are welcome!
    # 1. Fork the repo
    # 2. Create feature branch
    git checkout -b feature/AmazingFeature
    
    # 3. Commit changes
    git commit -m 'Add AmazingFeature'
    
    # 4. Push to branch
    git push origin feature/AmazingFeature
    
    # 5. Open Pull Request

---

## 🙏 Acknowledgments
- [OpenAI](https://openai.com) - For powerful AI models
- [Flutter](https://flutter.dev) - For the amazing framework
- Open Source Community - For incredible packages

---

## 👤 Author
**Adebayo Wariz**  

## 📧 Contact
Whatsapp: +234 702 513 6608

Email: adebayozoh@gmail.com

LinkedIn: https://www.linkedin.com/in/adebayo-wariz-a8ab9a310/

GitHub: [https://github.com/zoh01](https://github.com/zoh01)

Project Link: [https://github.com/zoh01/ai_assistant](https://github.com/zoh01/ai_assistant)

---

## 📄 License
This project is licensed under the MIT License - see LICENSE file.

    MIT License
    
    Copyright (c) 2025 [Adebayo Wariz]
    
    Permission is hereby granted, free of charge, to any person obtaining a copy
    of this software and associated documentation files (the "Software"), to deal
    in the Software without restriction...

---

<div align="center">

### Built with ❤️ using Flutter
⭐ Star this repo if you find it helpful!
![Firebase](https://img.shields.io/github/stars/zoh01/ai_assistant?style=social)
![Firebase](https://img.shields.io/github/forks/zoh01/ai_assistant?style=social)


</div>
