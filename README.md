# SnapLaw ⚖️

> A comprehensive legal services platform connecting clients, lawyers, and citizens with legal resources and services.

![Flutter](https://img.shields.io/badge/Flutter-3.7+-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.7.2+-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-Educational-green)
![Progress](https://img.shields.io/badge/Progress-30%25-orange)

---

## 📖 Overview

**SnapLaw** is a modern Flutter application designed to bridge the gap between legal professionals and those seeking legal assistance. This 30% MVP version focuses on core authentication, role-based dashboards, and comprehensive form validation.

### 🎯 Current Features (v0.3.0)

- ✅ **Complete Authentication System** with signup and login
- ✅ **Three Role-Based Dashboards** (Client, Lawyer, Citizen)
- ✅ **Comprehensive Validation** for all form inputs
- ✅ **Smart Input Formatting** (Pakistani phone numbers & CNIC)
- ✅ **Account Detection** on login with role display
- ✅ **Modern UI/UX** with Material Design 3
- ✅ **Lottie Animations** with graceful fallbacks
- ✅ **Dynamic Dashboards** with charts and statistics

---

## 🚀 Quick Start

### Prerequisites
- Flutter SDK 3.7 or higher
- Dart 3.7.2 or higher
- Android Studio / VS Code
- Android Emulator or iOS Simulator

### Installation

```bash
# Clone the repository
git clone <repository-url>
cd snaplaw

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Test Credentials

```
📧 Client Account
Email: client@test.com
Password: Client123!

📧 Lawyer Account
Email: lawyer@test.com
Password: Lawyer123!

📧 Citizen Account
Email: citizen@test.com
Password: Citizen123!
```

---

## 📱 Screenshots

### Authentication Flow
```
Splash Screen → Welcome Screen → Role Selection → Signup → Login → Dashboard
```

### User Roles

| Role | Purpose | Dashboard Features |
|------|---------|-------------------|
| **Client** | Seek legal services | Find lawyers, Post cases, Chat with LawBot |
| **Lawyer** | Provide legal services | Manage clients, Case analytics, Performance metrics |
| **Citizen** | Access legal info | Legal guides, Law categories, Educational resources |

---

## 🏗 Architecture

```
lib/
├── main.dart                    # App entry point
├── providers/                   # State management
│   └── auth_provider.dart
├── screens/                     # UI screens
│   ├── auth/                    # Authentication screens
│   ├── dashboards/              # Role-based dashboards
│   ├── client/                  # Client features
│   ├── bot/                     # AI chatbot
│   └── citizen/                 # Citizen features
├── widgets/                     # Reusable components
└── utils/                       # Utilities
    ├── validators.dart          # Form validation
    └── input_formatters.dart    # Input formatting
```

---

## 🔐 Validation Features

### Email Validation
- ✅ Valid format: `name@domain.com`
- ✅ Real-time validation
- ✅ Clear error messages

### Password Security
- ✅ Minimum 8 characters
- ✅ Must include letters (a-z, A-Z)
- ✅ Must include numbers (0-9)
- ✅ Must include special characters (!@#$%^&*...)

### Phone Number (Pakistan)
- ✅ Auto-formats to: `+92 XXX XXXXXXX`
- ✅ Cannot delete country code
- ✅ Exactly 10 digits after +92

### CNIC (National ID)
- ✅ Auto-formats to: `XXXXX-XXXXXXX-X`
- ✅ Exactly 13 digits
- ✅ Only numeric input

---

## 🎨 Technology Stack

| Category | Technology | Version |
|----------|-----------|---------|
| **Framework** | Flutter | 3.7+ |
| **Language** | Dart | 3.7.2+ |
| **State Management** | Provider | ^6.1.5 |
| **UI/Design** | Material Design 3 | Latest |
| **Typography** | Google Fonts | ^6.3.2 |
| **Animations** | Lottie | ^3.3.1 |
| **Charts** | FL Chart | ^0.69.0 |
| **File Handling** | file_picker, image_picker | Latest |

---

## 📚 Documentation

| Document | Description | Link |
|----------|-------------|------|
| **Project Documentation** | Complete project overview and features | [PROJECT_DOCUMENTATION.md](PROJECT_DOCUMENTATION.md) |
| **Quick Start Guide** | Get started in 5 minutes | [QUICK_START_GUIDE.md](QUICK_START_GUIDE.md) |
| **Validation Implementation** | Detailed validation guide | [VALIDATION_IMPLEMENTATION.md](VALIDATION_IMPLEMENTATION.md) |
| **Lottie Files Guide** | How to add animations | [LOTTIE_FILES_NEEDED.md](LOTTIE_FILES_NEEDED.md) |

---

## ✨ Key Highlights

### 1. Smart Login System
- **Account Detection**: Shows if email exists before login
- **Role Display**: Displays user's role (Client/Lawyer/Citizen)
- **Visual Feedback**: Green box for existing accounts, orange for new
- **Better Errors**: "No account found" vs "Incorrect password"

### 2. Auto-Formatting Inputs
- **Phone Numbers**: Automatically adds +92 and formats spaces
- **CNIC**: Auto-formats with dashes (XXXXX-XXXXXXX-X)
- **Cannot Break Format**: Users can't delete country codes or dashes

### 3. Role-Based Experience
- **Dynamic Forms**: Different fields based on user role
- **Custom Dashboards**: Tailored features for each role
- **Smart Navigation**: Automatic routing to correct dashboard

---

## 🐛 Known Issues

✅ All major bugs fixed!

### Recent Fixes
- ✅ Dropdown overflow on dashboards (Fixed: Jan 2025)
- ✅ Input formatter type errors (Fixed: Jan 2025)
- ✅ Email validation regex (Fixed: Jan 2025)

---

## 🚀 Roadmap

### Phase 1: Backend Integration (40-50%)
- [ ] Firebase/Supabase authentication
- [ ] User profile storage
- [ ] Case management database
- [ ] Real-time chat
- [ ] File upload and storage

### Phase 2: Advanced Features (50-70%)
- [ ] Payment gateway
- [ ] Video consultations
- [ ] Document generation
- [ ] Notification system
- [ ] Advanced analytics

### Phase 3: AI & Automation (70-90%)
- [ ] Real AI chatbot (GPT integration)
- [ ] Document analysis
- [ ] Legal precedent search
- [ ] Smart matching algorithm

### Phase 4: Production Ready (90-100%)
- [ ] Performance optimization
- [ ] Multi-language support
- [ ] Comprehensive testing
- [ ] App store deployment

---

## 🤝 Contributing

### For Developers
1. Read [QUICK_START_GUIDE.md](QUICK_START_GUIDE.md)
2. Read [PROJECT_DOCUMENTATION.md](PROJECT_DOCUMENTATION.md)
3. Create a feature branch
4. Make your changes
5. Test thoroughly
6. Submit a pull request

### For Testers
1. Test all three user roles
2. Verify all validations
3. Report bugs with screenshots
4. Suggest improvements

### Code Standards
- Follow Flutter/Dart style guide
- Use meaningful variable names
- Comment complex logic
- Keep widgets small and focused
- Always dispose controllers

---

## 📊 Project Status

### Completed ✅
- Authentication system
- Role-based dashboards
- Form validation
- Input formatting
- Modern UI/UX
- Navigation system
- Bug fixes

### In Progress ⏳
- None currently (30% milestone achieved!)

### Planned 📋
- Backend integration (next phase)
- Real database
- Payment processing
- Advanced features

---

## 📞 Support

### Documentation
- 📖 [Full Documentation](PROJECT_DOCUMENTATION.md)
- 🚀 [Quick Start Guide](QUICK_START_GUIDE.md)
- ✅ [Validation Guide](VALIDATION_IMPLEMENTATION.md)

### Issues
- 🐛 Report bugs via GitHub Issues
- 💡 Suggest features via GitHub Issues
- ❓ Ask questions via GitHub Discussions

---

## 📄 License

This project is developed for educational purposes as part of a Final Year Project (FYP).

**© 2025 SnapLaw Team. All rights reserved.**

---

## 🙏 Acknowledgments

- **Flutter Team** - For the amazing framework
- **Material Design** - For beautiful design guidelines
- **Google Fonts** - For Poppins typography
- **LottieFiles** - For animation assets
- **Open Source Community** - For incredible packages

---

## 📈 Progress Tracking

```
[████████░░░░░░░░░░░░░░░░░░░░] 30% Complete

✅ Phase 0: Setup & Planning (10%)
✅ Phase 1: Authentication (30%)
⏳ Phase 2: Backend Integration (50%)
📋 Phase 3: Advanced Features (70%)
📋 Phase 4: AI & Automation (90%)
📋 Phase 5: Production Ready (100%)
```

---

## 🎯 Next Milestone: 50% (Backend Integration)

**Target Date**: TBD

**Key Features**:
- Firebase authentication
- Cloud Firestore database
- Real-time data sync
- User profile management
- Case storage and retrieval

---

## 📱 Platform Support

| Platform | Status | Notes |
|----------|--------|-------|
| **Android** | ✅ Supported | Tested on Android 8+ |
| **iOS** | ✅ Supported | Tested on iOS 12+ |
| **Web** | ⚠️ Partial | UI works, some features limited |
| **Windows** | ⚠️ Partial | UI works, file pickers limited |
| **macOS** | ⚠️ Partial | UI works, file pickers limited |
| **Linux** | ⚠️ Partial | UI works, file pickers limited |

---

## 🔒 Security Notes

**Current (v0.3.0 - NO BACKEND)**:
- ⚠️ Passwords stored in plain text (in-memory only)
- ⚠️ No encryption
- ⚠️ Data lost on app restart
- ✅ No network exposure
- ✅ Local-only storage

**Future (Backend Integration)**:
- ✅ Encrypted password storage
- ✅ HTTPS communication
- ✅ JWT authentication
- ✅ Secure file upload
- ✅ Data persistence

---

<div align="center">

**Built with ❤️ using Flutter**

[Documentation](PROJECT_DOCUMENTATION.md) • [Quick Start](QUICK_START_GUIDE.md) • [Report Bug](https://github.com/issues) • [Request Feature](https://github.com/issues)

</div>

---

**Version**: 0.3.0 (30% Complete)
**Last Updated**: January 9, 2025
**Status**: Active Development 🚧
