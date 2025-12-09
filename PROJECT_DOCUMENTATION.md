# SnapLaw - Complete Project Documentation

## 📋 Table of Contents
1. [Project Overview](#project-overview)
2. [Architecture & Technology Stack](#architecture--technology-stack)
3. [Features Implemented](#features-implemented)
4. [File Structure](#file-structure)
5. [Authentication System](#authentication-system)
6. [User Roles & Dashboards](#user-roles--dashboards)
7. [Validation System](#validation-system)
8. [UI/UX Improvements](#uiux-improvements)
9. [Bug Fixes](#bug-fixes)
10. [Testing Guidelines](#testing-guidelines)
11. [Future Enhancements](#future-enhancements)

---

## 🎯 Project Overview

**SnapLaw** is a comprehensive legal services Flutter application that connects clients, lawyers, and citizens with legal resources and services. This is a **30% MVP version** with **NO backend** - all authentication and data storage is handled locally in memory.

### Project Scope (30% Version)
- ✅ Complete authentication system (signup/login)
- ✅ Three role-based dashboards (Client, Lawyer, Citizen)
- ✅ Modern UI with Material Design 3
- ✅ Comprehensive form validation
- ✅ Dynamic features and charts
- ✅ Lottie animations support
- ❌ No backend/database (local storage only)
- ❌ No real payment processing
- ❌ No actual case management

---

## 🏗 Architecture & Technology Stack

### Framework
- **Flutter**: 3.7+
- **Dart**: 3.7.2+

### State Management
- **Provider**: ^6.1.5+1 - For authentication and app state

### UI/Design
- **Material Design 3**: Latest Flutter material design
- **Google Fonts**: ^6.3.2 (Poppins typography)
- **Lottie**: ^3.3.1 (Animated illustrations with fallbacks)

### Charts & Visualization
- **fl_chart**: ^0.69.0 (Beautiful charts for dashboards)
- **percent_indicator**: ^4.2.3 (Progress indicators)

### File Handling
- **file_picker**: ^6.2.1 (Document selection)
- **image_picker**: ^1.2.1 (Profile photos, case images)

### Other Dependencies
- **flutter_rating_bar**: ^4.0.1 (Lawyer ratings)

---

## ✨ Features Implemented

### 1. Authentication System

#### Signup Flow
- **Role Selection Screen**: Choose between Client, Lawyer, or Citizen
- **Dynamic Forms**: Different fields based on selected role
  - **All Roles**: Full Name, Email, Password, Phone Number
  - **Lawyer Only**: CNIC (13 digits), Expertise (dropdown)
- **Local Storage**: In-memory user storage (no database)
- **Auto Login**: Automatic login after successful signup

#### Login Flow
- **Email Validation**: Real-time email format checking
- **Account Detection**: Shows if account exists and displays user role
- **Visual Feedback**:
  - 🟢 Green box: "Account found: [Role]"
  - 🟠 Orange box: "No account found. Please sign up first."
- **Smart Error Messages**:
  - "No account found with email: [email]" → Includes Sign Up button
  - "Incorrect password. Please try again."

#### Password Security
- Minimum 8 characters
- Must include:
  - At least one letter (a-z, A-Z)
  - At least one number (0-9)
  - At least one special character (!@#$%^&*(),.?":{}|<>)

### 2. User Roles

#### 👤 Client (Legal Service Seeker)
**Purpose**: Individuals or organizations seeking legal assistance

**Features**:
- Find and connect with lawyers
- Post legal cases
- View lawyer profiles and ratings
- Access legal chatbot (LawBot)
- Track case statistics

#### ⚖️ Lawyer (Legal Professional)
**Purpose**: Licensed attorneys providing legal services

**Features**:
- Professional dashboard with case management
- Client statistics and analytics
- Expertise-based categorization
- CNIC verification (13-digit Pakistani ID)
- Performance metrics and charts

#### 🏛️ Citizen (General Public)
**Purpose**: Anyone seeking legal information and guidance

**Features**:
- Access legal guides and articles
- Browse law categories
- Use legal chatbot for basic queries
- No registration required for browsing
- Educational resources

### 3. Dashboard Features

#### Client Dashboard
**Sections**:
1. **Header**: Welcome message with user name
2. **Quick Stats**:
   - Total Cases
   - Active Lawyers
   - Pending Reviews
   - Completed Cases
3. **Filter Controls**:
   - Lead Attorney dropdown
   - Practice Area dropdown
   - Office location dropdown
4. **Case Statistics** (Last 30 days):
   - New Cases
   - Cases Closed
   - Cases Changed
   - Cases Opened
   - Total Open Cases
5. **Navigation Menu**:
   - Dashboard (Home)
   - Find Lawyers
   - My Cases
   - Post Case
   - LawBot (AI Chat)
   - Settings
6. **Sidebar**: Modern collapsible menu with icons

#### Lawyer Dashboard
**Sections**:
1. **Header**: Professional greeting with lawyer name
2. **Quick Stats**:
   - Total Clients
   - Active Cases
   - Win Rate %
   - Revenue (PKR)
3. **Filter Controls**: Same as Client Dashboard
4. **Performance Metrics**:
   - Case statistics (Last 30 days)
   - Revenue trends
   - Client satisfaction
5. **Case Charts**: Visual representation using fl_chart
6. **Navigation Menu**:
   - Dashboard (Home)
   - My Clients
   - Case Management
   - Calendar
   - Analytics
   - Settings

#### Citizen Dashboard
**Sections**:
1. **Header**: Welcome to Legal Resources
2. **Categories**:
   - Family Law
   - Criminal Law
   - Property Law
   - Business Law
   - Civil Rights
   - Tax Law
3. **Legal Guides**: Browse and read articles
4. **Quick Access**:
   - LawBot
   - Emergency Contacts
   - Legal Dictionary
5. **Navigation Menu**:
   - Dashboard (Home)
   - Legal Guides
   - Law Categories
   - LawBot
   - Resources

### 4. Validation System

#### Email Validation
**Rules**:
- Required field
- Valid email format: `name@domain.com`
- Regex pattern: `^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$`

**Implementation**:
```dart
static String? validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return 'Email is required';
  }
  final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
  if (!emailRegex.hasMatch(value)) {
    return 'Please enter a valid email address';
  }
  return null;
}
```

#### Password Validation
**Rules**:
- Minimum 8 characters
- At least one letter (a-z, A-Z)
- At least one number (0-9)
- At least one special character (!@#$%^&*(),.?":{}|<>)

**Implementation**:
```dart
static String? validatePassword(String? value) {
  if (value == null || value.isEmpty) return 'Password is required';
  if (value.length < 8) return 'Password must be at least 8 characters';
  if (!RegExp(r'[a-zA-Z]').hasMatch(value)) return 'Password must contain at least one letter';
  if (!RegExp(r'[0-9]').hasMatch(value)) return 'Password must contain at least one number';
  if (!RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value)) {
    return 'Password must contain at least one special character';
  }
  return null;
}
```

#### Phone Number Validation
**Format**: `+92 XXX XXXXXXX` (Pakistan)

**Rules**:
- Must start with +92
- Exactly 10 digits after country code
- Auto-formatted with spaces
- Cannot delete country code

**Input Formatter**:
```dart
class PhoneNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text;
    if (!text.startsWith('+92')) text = '+92';
    String digitsOnly = text.substring(3).replaceAll(RegExp(r'[^0-9]'), '');
    if (digitsOnly.length > 10) digitsOnly = digitsOnly.substring(0, 10);

    String formatted = '+92';
    if (digitsOnly.isNotEmpty) {
      formatted += ' ';
      if (digitsOnly.length <= 3) {
        formatted += digitsOnly;
      } else {
        formatted += digitsOnly.substring(0, 3) + ' ' + digitsOnly.substring(3);
      }
    }
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
```

#### CNIC Validation (Pakistani National ID)
**Format**: `XXXXX-XXXXXXX-X` (13 digits)

**Rules**:
- Exactly 13 numeric digits
- Auto-formatted with dashes
- Format: 5 digits - 7 digits - 1 digit

**Input Formatter**:
```dart
class CNICFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String digitsOnly = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digitsOnly.length > 13) digitsOnly = digitsOnly.substring(0, 13);

    String formatted = '';
    if (digitsOnly.isNotEmpty) {
      if (digitsOnly.length <= 5) {
        formatted = digitsOnly;
      } else {
        formatted = digitsOnly.substring(0, 5) + '-';
        if (digitsOnly.length <= 12) {
          formatted += digitsOnly.substring(5);
        } else {
          formatted += digitsOnly.substring(5, 12) + '-' + digitsOnly.substring(12);
        }
      }
    }
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
```

---

## 📁 File Structure

```
snaplaw/
├── lib/
│   ├── main.dart                          # App entry point with routes
│   ├── providers/
│   │   └── auth_provider.dart             # Authentication state management
│   ├── screens/
│   │   ├── auth/
│   │   │   ├── role_selection.dart        # Choose user role
│   │   │   └── signup_screen.dart         # Dynamic signup form
│   │   ├── login_screen.dart              # Login with account detection
│   │   ├── splash/
│   │   │   └── splash_screen.dart         # App launch screen
│   │   ├── welcome/
│   │   │   └── welcome_screen.dart        # Landing page
│   │   ├── dashboards/
│   │   │   ├── client_dashboard.dart      # Client main screen
│   │   │   ├── lawyer_dashboard.dart      # Lawyer main screen
│   │   │   └── citizen_dashboard.dart     # Citizen main screen
│   │   ├── client/
│   │   │   ├── lawyer_list.dart           # Browse lawyers
│   │   │   ├── lawyer_profile.dart        # Lawyer details
│   │   │   └── post_case.dart             # Submit new case
│   │   ├── bot/
│   │   │   └── chat_screen.dart           # LawBot AI assistant
│   │   └── citizen/
│   │       ├── guides_list.dart           # Legal articles
│   │       └── guide_detail.dart          # Article reader
│   ├── widgets/
│   │   ├── custom_button.dart             # Reusable button component
│   │   ├── custom_card.dart               # Card layouts
│   │   └── gradient_header.dart           # Styled headers
│   └── utils/
│       ├── validators.dart                # Form validation utilities
│       └── input_formatters.dart          # Phone & CNIC formatters
├── assets/
│   └── lottie/
│       └── welcome.json                   # Animated illustrations
├── pubspec.yaml                           # Dependencies & assets
├── PROJECT_DOCUMENTATION.md               # This file
├── VALIDATION_IMPLEMENTATION.md           # Validation details
└── LOTTIE_FILES_NEEDED.md                # Animation guide
```

---

## 🔐 Authentication System Details

### AuthProvider Class
**Location**: `lib/providers/auth_provider.dart`

**Purpose**: Manages user authentication and session state

**Properties**:
```dart
final List<Map<String, dynamic>> _users = [];  // In-memory user storage
Map<String, dynamic>? _currentUser;             // Currently logged-in user
bool get isLoggedIn => _currentUser != null;    // Login status
String? get userRole => _currentUser?['role'];  // User's role
```

**Methods**:

1. **signup()**
```dart
Future<bool> signup({
  required String email,
  required String password,
  required String fullName,
  required String phone,
  required String role,
  String? cnic,          // Lawyer only
  String? expertise,     // Lawyer only
}) async {
  // Check if email exists
  // Create new user
  // Auto-login
  // Return success
}
```

2. **login()**
```dart
Future<bool> login(String email, String password) async {
  // Find user by email and password
  // Set as current user
  // Notify listeners
  // Return success
}
```

3. **getUserByEmail()**
```dart
Map<String, dynamic>? getUserByEmail(String email) {
  // Check if email exists
  // Return user data or null
}
```

4. **logout()**
```dart
Future<void> logout() async {
  // Clear current user
  // Notify listeners
}
```

### User Data Structure
```dart
{
  'email': 'user@example.com',
  'password': 'SecurePass123!',
  'fullName': 'John Doe',
  'phone': '+92 300 1234567',
  'role': 'Client',              // or 'Lawyer' or 'Citizen'
  'cnic': '12345-1234567-1',     // Lawyer only
  'expertise': 'Criminal Law',    // Lawyer only
  'createdAt': '2024-01-15...',
}
```

---

## 🎨 UI/UX Improvements

### 1. Modern Sidebar Navigation
**Features**:
- Collapsible menu
- Icon-based navigation
- Active state highlighting
- Smooth animations
- Logout button at bottom

**Design**:
- Navy blue gradient background
- White icons and text
- Hover effects
- Professional spacing

### 2. Dashboard Cards
**Components**:
- Stat cards with icons
- Color-coded metrics
- Shadow effects
- Rounded corners
- Gradient backgrounds

### 3. Form Design
**Features**:
- Floating labels
- Icon prefixes
- Error state styling
- Focus animations
- Consistent spacing

### 4. Color Scheme
**Primary Colors**:
- Navy Blue: `#1A237E`
- Medium Blue: `#283593`
- Light Blue: `#3949AB`
- Accent Blue: `#2196F3`

**Background**:
- Main: `#F8F9FD`
- Cards: `#FFFFFF`

**Text**:
- Primary: `#000000` (87% opacity)
- Secondary: `#000000` (54% opacity)
- Disabled: `#000000` (38% opacity)

### 5. Typography
**Font Family**: Poppins (Google Fonts)

**Sizes**:
- Headings: 24-32px
- Subheadings: 18-20px
- Body: 14-16px
- Captions: 12-13px

**Weights**:
- Bold: 700 (Headings)
- SemiBold: 600 (Subheadings)
- Medium: 500 (Buttons, Labels)
- Regular: 400 (Body text)

---

## 🐛 Bug Fixes

### 1. Dropdown Overflow Error
**Issue**: "BOTTOM OVERFLOWED BY 10.0 PIXELS" on Client and Lawyer dashboards

**Root Cause**:
- Dropdown widget trying to display both label and value inside each dropdown item
- Limited vertical space causing overflow

**Solution**:
```dart
Widget _buildDropdown(String label, String value, List<String> items, Function(String) onChanged) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.black12),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Label OUTSIDE dropdown
        Text(label, style: GoogleFonts.poppins(fontSize: 10, color: Colors.black54)),
        const SizedBox(height: 2),
        // Dropdown with fixed height
        SizedBox(
          height: 24,  // ← Fixed height prevents overflow
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down, size: 16),
              style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500),
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(item, overflow: TextOverflow.ellipsis),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) onChanged(newValue);
              },
            ),
          ),
        ),
      ],
    ),
  );
}
```

**Files Fixed**:
- `lib/screens/dashboards/client_dashboard.dart:418-462`
- `lib/screens/dashboards/lawyer_dashboard.dart:474-518`

---

## 🧪 Testing Guidelines

### Manual Testing Checklist

#### Authentication Tests
- [ ] **Signup as Client**
  - Fill all fields with valid data
  - Test email validation (invalid formats)
  - Test password requirements (8+ chars, special chars, numbers)
  - Test phone number auto-formatting (+92 prefix)
  - Verify auto-login after signup

- [ ] **Signup as Lawyer**
  - All Client tests +
  - Test CNIC validation (13 digits)
  - Test CNIC auto-formatting (XXXXX-XXXXXXX-X)
  - Select expertise from dropdown

- [ ] **Signup as Citizen**
  - Same as Client tests

- [ ] **Login Tests**
  - Enter valid email → Check role display
  - Enter invalid email → Check "No account" message
  - Enter correct password → Verify navigation to correct dashboard
  - Enter wrong password → Check "Incorrect password" message
  - Click "Sign Up" action from error message

#### Dashboard Tests
- [ ] **Client Dashboard**
  - Verify user name displays correctly
  - Test all dropdown filters
  - Check stat cards update
  - Test sidebar navigation
  - Verify logout button works

- [ ] **Lawyer Dashboard**
  - Same as Client Dashboard +
  - Check professional metrics
  - Verify case statistics
  - Test chart displays

- [ ] **Citizen Dashboard**
  - Test legal guides navigation
  - Browse law categories
  - Access LawBot

#### Validation Tests
- [ ] **Email Field**
  - Empty: "Email is required"
  - Invalid format: "Please enter a valid email address"
  - Valid: No error

- [ ] **Password Field**
  - Empty: "Password is required"
  - < 8 chars: "Password must be at least 8 characters"
  - No letters: "Password must contain at least one letter"
  - No numbers: "Password must contain at least one number"
  - No special chars: "Password must contain at least one special character"
  - Valid: No error

- [ ] **Phone Field**
  - Auto-adds +92 on focus
  - Cannot delete country code
  - Formats as +92 XXX XXXXXXX
  - Limits to 13 characters total

- [ ] **CNIC Field** (Lawyer only)
  - Auto-formats with dashes
  - Accepts only numbers
  - Exactly 13 digits required
  - Format: XXXXX-XXXXXXX-X

### Test Data

#### Valid Test Users
```dart
// Client
Email: client@test.com
Password: Client123!
Phone: +92 300 1234567

// Lawyer
Email: lawyer@test.com
Password: Lawyer123!
Phone: +92 321 9876543
CNIC: 12345-1234567-1
Expertise: Criminal Law

// Citizen
Email: citizen@test.com
Password: Citizen123!
Phone: +92 333 5555555
```

#### Invalid Test Cases
```dart
// Email
"notanemail"           → Invalid format
"test@"                → Invalid format
"@example.com"         → Invalid format

// Password
"short1!"              → Too short (7 chars)
"NoNumbers!"           → No numbers
"NoSpecialChars123"    → No special characters
"noletters123!"        → No letters

// Phone
"+93 300 1234567"      → Wrong country code
"+92 12 34"            → Too few digits
"300 1234567"          → No country code

// CNIC
"123456"               → Too few digits
"12345123456789"       → Too many digits
"12345-ABCD567-1"      → Contains letters
```

---

## 🚀 Future Enhancements

### Phase 1: Backend Integration (40-50%)
- [ ] Firebase/Supabase authentication
- [ ] User profile storage
- [ ] Case management database
- [ ] Real-time chat between clients and lawyers
- [ ] File upload and storage
- [ ] Email verification
- [ ] Password reset functionality

### Phase 2: Advanced Features (50-70%)
- [ ] Payment gateway integration
- [ ] Video consultation booking
- [ ] Document generation (contracts, agreements)
- [ ] Case timeline tracking
- [ ] Notification system
- [ ] Search and filter improvements
- [ ] Advanced analytics dashboard
- [ ] Review and rating system

### Phase 3: AI & Automation (70-90%)
- [ ] Real AI chatbot (GPT integration)
- [ ] Document analysis
- [ ] Legal precedent search
- [ ] Automated case categorization
- [ ] Smart matching (clients ↔ lawyers)
- [ ] Predictive case outcomes

### Phase 4: Polish & Optimization (90-100%)
- [ ] Performance optimization
- [ ] Offline mode
- [ ] Multi-language support (Urdu, English)
- [ ] Accessibility improvements
- [ ] Comprehensive testing suite
- [ ] Production deployment
- [ ] App store submission

---

## 📊 Current Progress

### Completed (30%)
- ✅ Project setup and architecture
- ✅ Authentication system (signup/login)
- ✅ Three role-based dashboards
- ✅ Form validation system
- ✅ Input formatters (phone, CNIC)
- ✅ Modern UI/UX design
- ✅ Navigation system
- ✅ State management (Provider)
- ✅ Lottie animation support
- ✅ Bug fixes (dropdown overflow)

### In Progress (0%)
- ⏳ None currently

### Planned (70%)
- 📋 Backend integration
- 📋 Real database
- 📋 Payment processing
- 📋 Video consultations
- 📋 Advanced features
- 📋 AI integration
- 📋 Production deployment

---

## 💡 Key Technical Decisions

### 1. Why Provider for State Management?
**Decision**: Use Provider instead of Riverpod/Bloc

**Reasons**:
- Simple learning curve
- Sufficient for 30% MVP
- Native Flutter support
- Easy to understand for beginners
- Quick implementation

### 2. Why No Backend?
**Decision**: In-memory storage for 30% version

**Reasons**:
- Focus on UI/UX first
- Rapid prototyping
- No server costs
- Easy testing
- Backend planned for later phases

### 3. Why Material Design 3?
**Decision**: Use latest Material Design

**Reasons**:
- Modern look and feel
- Better accessibility
- Consistent across platforms
- Future-proof
- Google's design language

### 4. Why Lottie Animations?
**Decision**: Use Lottie with fallbacks

**Reasons**:
- Beautiful animations
- Small file sizes
- Graceful degradation
- Optional enhancement
- Professional appearance

---

## 📝 Code Standards

### Naming Conventions
- **Files**: `snake_case.dart`
- **Classes**: `PascalCase`
- **Variables**: `camelCase`
- **Constants**: `SCREAMING_SNAKE_CASE`
- **Private members**: `_prefixWithUnderscore`

### File Organization
```dart
// 1. Imports (grouped)
import 'package:flutter/material.dart';        // Flutter
import 'package:provider/provider.dart';       // Packages
import 'package:snaplaw/widgets/...';          // Local

// 2. Class declaration
class MyScreen extends StatefulWidget { }

// 3. State class
class _MyScreenState extends State<MyScreen> {
  // 3.1 Properties
  final _controller = TextEditingController();

  // 3.2 Lifecycle methods
  @override
  void initState() { }

  // 3.3 Event handlers
  void _handleAction() { }

  // 3.4 Build method
  @override
  Widget build(BuildContext context) { }

  // 3.5 Helper widgets
  Widget _buildComponent() { }
}
```

### Widget Building
```dart
// ✅ Good: Extracted widget methods
Widget _buildHeader() {
  return Container(...);
}

// ❌ Bad: Nested widgets
return Container(
  child: Column(
    children: [
      Container(...),  // Extract this
      Row(...),        // Extract this
    ],
  ),
);
```

### Error Handling
```dart
// Always provide user-friendly messages
try {
  await operation();
} catch (e) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Operation failed. Please try again.')),
  );
}
```

---

## 🎓 Learning Resources

### Flutter Documentation
- [Flutter Official Docs](https://flutter.dev/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Material Design 3](https://m3.material.io/)

### State Management
- [Provider Package](https://pub.dev/packages/provider)
- [Provider Official Guide](https://flutter.dev/docs/development/data-and-backend/state-mgmt/simple)

### UI/UX
- [Google Fonts](https://pub.dev/packages/google_fonts)
- [Lottie Files](https://lottiefiles.com/)
- [Material Color Tool](https://material.io/resources/color/)

### Charts & Visualization
- [FL Chart Documentation](https://pub.dev/packages/fl_chart)
- [Percent Indicator](https://pub.dev/packages/percent_indicator)

---

## 📞 Support & Contribution

### Getting Started
1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd snaplaw
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

4. **Run tests** (when available)
   ```bash
   flutter test
   ```

### Reporting Issues
- Use GitHub Issues
- Provide clear description
- Include screenshots
- Specify device/OS
- List steps to reproduce

### Contributing
1. Fork the repository
2. Create feature branch
3. Make changes
4. Test thoroughly
5. Submit pull request

---

## 📄 License

This project is for educational purposes as part of a Final Year Project (FYP).

---

## 🙏 Acknowledgments

- **Flutter Team** - Amazing framework
- **Material Design** - Beautiful design system
- **Google Fonts** - Typography
- **LottieFiles** - Animations
- **Open Source Community** - Packages and support

---

## 📅 Version History

### v0.3.0 (Current - 30% Complete)
**Date**: January 2025

**Added**:
- Complete authentication system
- Three role-based dashboards
- Comprehensive validation
- Phone number formatting (+92)
- CNIC formatting (13 digits)
- Account detection on login
- Role display on login
- Modern UI/UX design
- Bug fixes (dropdown overflow)

**Changed**:
- Improved form validation messages
- Enhanced error handling
- Better visual feedback

**Fixed**:
- Dropdown overflow on dashboards
- Input formatter type errors
- Email validation regex

---

**Last Updated**: January 9, 2025
**Documentation Version**: 1.0
**Project Version**: 0.3.0 (30%)
