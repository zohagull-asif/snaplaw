# SnapLaw - Quick Start Guide

## 🚀 Quick Setup (5 Minutes)

### Prerequisites
- Flutter SDK 3.7+
- Dart 3.7.2+
- VS Code or Android Studio
- Android Emulator or iOS Simulator

### Installation
```bash
# 1. Navigate to project directory
cd snaplaw

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

---

## 🎯 Test the App in 2 Minutes

### Step 1: Create Test Accounts

#### Test Client Account
1. Launch app → Click **"Get Started"**
2. Select **"Client"** role
3. Fill form:
   - Name: `Test Client`
   - Email: `client@test.com`
   - Password: `Client123!`
   - Phone: Auto-formats to `+92 300 1234567`
4. Click **"Sign Up"**
5. ✅ You're in the Client Dashboard!

#### Test Lawyer Account
1. Logout → Sign Up
2. Select **"Lawyer"** role
3. Fill form:
   - Name: `Test Lawyer`
   - Email: `lawyer@test.com`
   - Password: `Lawyer123!`
   - Phone: `+92 321 9876543`
   - CNIC: Auto-formats to `12345-1234567-1`
   - Expertise: Select `Criminal Law`
4. Click **"Sign Up"**
5. ✅ You're in the Lawyer Dashboard!

#### Test Citizen Account
1. Logout → Sign Up
2. Select **"Citizen"** role
3. Fill form:
   - Name: `Test Citizen`
   - Email: `citizen@test.com`
   - Password: `Citizen123!`
   - Phone: `+92 333 5555555`
4. Click **"Sign Up"**
5. ✅ You're in the Citizen Dashboard!

### Step 2: Test Login Features
1. Logout
2. Go to Login screen
3. Type: `client@test.com`
4. 🟢 Watch the green box appear: **"Account found: Client"**
5. Type wrong email: `wrong@test.com`
6. 🟠 Watch orange box: **"No account found"**
7. Enter correct password → Login success!

---

## 🎨 UI Components Quick Reference

### Colors
```dart
// Primary
Color(0xFF1A237E)  // Navy Blue
Color(0xFF2196F3)  // Accent Blue

// Background
Color(0xFFF8F9FD)  // Light Gray
```

### Fonts
```dart
// Import
import 'package:google_fonts/google_fonts.dart';

// Usage
GoogleFonts.poppins(
  fontSize: 16,
  fontWeight: FontWeight.w500,
)
```

### Common Widgets
```dart
// Custom Button
CustomButton(
  text: 'Click Me',
  onPressed: () {},
  isLoading: false,
)

// Custom Card
CustomCard(
  title: 'Card Title',
  subtitle: 'Subtitle',
  icon: Icons.star,
  onTap: () {},
)
```

---

## 🔐 Authentication Quick Reference

### Check Login Status
```dart
final authProvider = Provider.of<AuthProvider>(context);
if (authProvider.isLoggedIn) {
  // User is logged in
  String role = authProvider.userRole;  // 'Client', 'Lawyer', or 'Citizen'
}
```

### Get Current User
```dart
final user = authProvider.currentUser;
String name = user?['fullName'];
String email = user?['email'];
String phone = user?['phone'];
```

### Navigate Based on Role
```dart
String route = '/client-dashboard';
if (role == 'Lawyer') {
  route = '/lawyer-dashboard';
} else if (role == 'Citizen') {
  route = '/citizen-dashboard';
}
Navigator.pushNamedAndRemoveUntil(context, route, (route) => false);
```

---

## ✅ Validation Quick Reference

### Use Validators
```dart
import 'package:snaplaw/utils/validators.dart';

// Email
validator: Validators.validateEmail,

// Password
validator: Validators.validatePassword,

// Phone
validator: Validators.validatePhoneNumber,

// CNIC
validator: Validators.validateCNIC,

// Full Name
validator: Validators.validateFullName,
```

### Use Input Formatters
```dart
import 'package:snaplaw/utils/input_formatters.dart';

// Phone Number
TextFormField(
  inputFormatters: [PhoneNumberFormatter()],
  // Auto-formats to: +92 XXX XXXXXXX
)

// CNIC
TextFormField(
  inputFormatters: [CNICFormatter()],
  // Auto-formats to: XXXXX-XXXXXXX-X
)
```

---

## 🐛 Common Issues & Solutions

### Issue: "Pixel Overflow"
**Solution**: Already fixed in dashboards. Use `SizedBox(height: 24)` for dropdowns.

### Issue: "Provider not found"
**Solution**: Wrap your app with `ChangeNotifierProvider`:
```dart
runApp(
  ChangeNotifierProvider(
    create: (_) => AuthProvider(),
    child: MyApp(),
  ),
);
```

### Issue: "Asset not found"
**Solution**: Run `flutter pub get` and restart app.

### Issue: Phone/CNIC not formatting
**Solution**: Make sure to import:
```dart
import 'package:flutter/services.dart';
import 'package:snaplaw/utils/input_formatters.dart';
```

---

## 📱 Navigation Routes

```dart
// Splash & Welcome
'/splash'              → Splash Screen
'/welcome'             → Welcome/Landing Page

// Authentication
'/role-selection'      → Choose role
'/signup'              → Signup form (dynamic)
'/login'               → Login screen

// Dashboards
'/client-dashboard'    → Client main screen
'/lawyer-dashboard'    → Lawyer main screen
'/citizen-dashboard'   → Citizen main screen

// Client Features
'/lawyer-list'         → Browse lawyers
'/lawyer-profile'      → Lawyer details
'/post-case'           → Submit case

// Common Features
'/chat'                → LawBot AI chat

// Citizen Features
'/guides'              → Legal guides
'/guide-detail'        → Article reader
```

---

## 🎓 Code Snippets

### Show SnackBar
```dart
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(
    content: Text('Success!'),
    backgroundColor: Colors.green,
  ),
);
```

### Navigate with Data
```dart
Navigator.pushNamed(
  context,
  '/signup',
  arguments: 'Client',  // Pass role
);
```

### Form Validation
```dart
final _formKey = GlobalKey<FormState>();

// In build:
Form(
  key: _formKey,
  child: Column(
    children: [
      TextFormField(
        validator: Validators.validateEmail,
      ),
    ],
  ),
)

// On submit:
if (_formKey.currentState!.validate()) {
  // All fields valid
}
```

### TextEditingController
```dart
final _controller = TextEditingController();

// Initialize with value
@override
void initState() {
  super.initState();
  _controller.text = '+92';
}

// Get value
String value = _controller.text;

// Dispose
@override
void dispose() {
  _controller.dispose();
  super.dispose();
}
```

---

## 📊 Dashboard Customization

### Add New Stat Card
```dart
_buildSmallStatCard(
  'Your Title',
  '123',                      // Value
  Icons.your_icon,
  Color(0xFF2196F3),          // Color
)
```

### Add New Dropdown Filter
```dart
_buildDropdown(
  'Filter Name',
  selectedValue,              // Current value
  ['Option 1', 'Option 2'],   // Options list
  (value) {
    setState(() => selectedValue = value);
  },
)
```

### Add Sidebar Menu Item
```dart
_buildMenuItem(
  icon: Icons.your_icon,
  label: 'Menu Item',
  index: 5,                   // Menu position
)
```

---

## 🔧 Useful Commands

```bash
# Get dependencies
flutter pub get

# Clean build
flutter clean && flutter pub get

# Run on specific device
flutter run -d <device-id>

# List devices
flutter devices

# Analyze code
flutter analyze

# Format code
flutter format .

# Build APK
flutter build apk

# Build iOS
flutter build ios
```

---

## 📝 File Templates

### New Screen Template
```dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyScreen extends StatefulWidget {
  const MyScreen({super.key});

  @override
  State<MyScreen> createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Screen Title',
          style: GoogleFonts.poppins(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // Your widgets here
            ],
          ),
        ),
      ),
    );
  }
}
```

### New Widget Template
```dart
class CustomWidget extends StatelessWidget {
  final String title;
  final VoidCallback onPressed;

  const CustomWidget({
    super.key,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // Your widget implementation
    );
  }
}
```

---

## 🎯 Next Steps

### For Developers
1. ✅ Setup complete
2. ✅ Test all 3 roles
3. 📚 Read [PROJECT_DOCUMENTATION.md](PROJECT_DOCUMENTATION.md)
4. 📚 Read [VALIDATION_IMPLEMENTATION.md](VALIDATION_IMPLEMENTATION.md)
5. 🎨 Download Lottie files (see [LOTTIE_FILES_NEEDED.md](LOTTIE_FILES_NEEDED.md))
6. 🚀 Start building new features!

### For Testers
1. ✅ Create test accounts
2. ✅ Test all validations
3. ✅ Test navigation
4. 🐛 Report bugs
5. 💡 Suggest improvements

### For Project Managers
1. ✅ Review progress (30% complete)
2. 📋 Plan next phase (backend integration)
3. 👥 Assign tasks
4. 📊 Track milestones

---

## 💡 Pro Tips

### 1. Hot Reload
Press `r` in terminal during development for instant updates!

### 2. Debug Mode
Use Flutter DevTools:
```bash
flutter run --debug
# Then open: http://localhost:9100
```

### 3. Performance
Use `const` constructors whenever possible:
```dart
const SizedBox(height: 16)  // ✅ Good
SizedBox(height: 16)         // ❌ Less efficient
```

### 4. State Management
Always dispose controllers:
```dart
@override
void dispose() {
  _controller.dispose();  // Prevent memory leaks
  super.dispose();
}
```

### 5. Error Handling
Wrap async operations:
```dart
try {
  await riskyOperation();
} catch (e) {
  // Handle error gracefully
}
```

---

## 📞 Need Help?

- 📖 **Full Documentation**: [PROJECT_DOCUMENTATION.md](PROJECT_DOCUMENTATION.md)
- ✅ **Validation Guide**: [VALIDATION_IMPLEMENTATION.md](VALIDATION_IMPLEMENTATION.md)
- 🎨 **Lottie Guide**: [LOTTIE_FILES_NEEDED.md](LOTTIE_FILES_NEEDED.md)
- 🐛 **Report Issues**: GitHub Issues
- 💬 **Ask Questions**: Development team

---

**Happy Coding! 🚀**
