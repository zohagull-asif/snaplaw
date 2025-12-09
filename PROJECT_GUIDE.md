# SnapLaw - 30% Milestone Complete ⚖️

**Legal Help at Your Fingertips**

A comprehensive Flutter-based legal assistance platform connecting clients with lawyers and providing legal education to citizens.

---

## 🎯 Project Status: 30% Complete

This represents the **30% completion milestone** of the SnapLaw Final Year Project (FYP) with complete UI implementation and local authentication.

---

## ✅ Implemented Features

### 🔐 Authentication (Local Storage)
- **Role-based signup**: Client, Lawyer, Citizen
- **Dynamic signup forms**: Fields change based on selected role
- **Local authentication**: In-memory user storage (no backend)
- **Auto-login**: Automatic dashboard navigation after signup
- **Validation**: Email, password, and role-specific field validation

### 👤 User Roles & Dashboards

#### 1. **Client Dashboard**
- Find Lawyers (with filters)
- Post Case
- LawBot AI Assistant
- Legal Awareness Articles
- Beautiful gradient cards with animations

#### 2. **Lawyer Dashboard**
- Case Requests (UI ready)
- My Clients Management
- Profile View
- Precedent Finder (UI placeholder)
- Statistics cards

#### 3. **Citizen Dashboard**
- Law Guides with detailed content
- Learning Quiz (UI placeholder)
- LawBot Chat
- Latest Legal News
- Popular topics section

### 📱 All Screens Built

#### Core Screens
- ✅ Splash Screen (animated)
- ✅ Welcome Screen
- ✅ Login Screen
- ✅ Role Selection Screen
- ✅ Dynamic Signup Screen

#### Client Features
- ✅ Lawyer List (with category filters)
- ✅ Lawyer Profile (detailed view)
- ✅ Post Case Screen

#### Educational Features
- ✅ Law Guides List
- ✅ Guide Detail Screen
- ✅ LawBot Chat (dummy responses)

### 🎨 UI/UX Features
- Material 3 Design
- Navy blue color scheme (#1A237E)
- Gradient headers on all screens
- Custom reusable widgets
- Smooth animations and transitions
- Beautiful card designs
- Rating stars for lawyers
- Category filters with chips
- Chat bubbles with typing indicator

### 🗂️ Project Structure

```
lib/
├── main.dart                    # App entry point
├── routes.dart                  # Navigation routes
├── data/
│   ├── dummy_lawyers.dart       # Sample lawyer data
│   └── dummy_guides.dart        # Legal guides content
├── providers/
│   └── auth_provider.dart       # Local authentication
├── screens/
│   ├── splash/
│   │   └── splash_screen.dart
│   ├── welcome/
│   │   └── welcome_screen.dart
│   ├── auth/
│   │   ├── login_screen.dart
│   │   ├── signup_screen.dart
│   │   └── role_selection.dart
│   ├── dashboards/
│   │   ├── client_dashboard.dart
│   │   ├── lawyer_dashboard.dart
│   │   └── citizen_dashboard.dart
│   ├── client/
│   │   ├── lawyer_list.dart
│   │   ├── lawyer_profile.dart
│   │   └── post_case.dart
│   ├── citizen/
│   │   ├── guides_list.dart
│   │   └── guide_detail.dart
│   └── bot/
│       └── chat_screen.dart
└── widgets/
    ├── custom_button.dart       # Reusable button
    ├── custom_card.dart         # Gradient card widget
    └── gradient_header.dart     # Screen headers
```

---

## 🚀 How to Run

### Prerequisites
- Flutter SDK (>= 3.18.0)
- Dart SDK (>= 3.7.2)

### Steps

1. **Navigate to project directory:**
```bash
cd snaplaw
```

2. **Dependencies are already installed**, but if needed:
```bash
flutter pub get
```

3. **Run the app:**
```bash
flutter run
```

4. **Select your device** (Android Emulator, iOS Simulator, or Chrome)

---

## 📝 How to Use the App

### First Time Setup

1. **App opens** → Splash Screen (2 seconds)
2. **Welcome Screen** → Two options:
   - **Login**: For existing users
   - **Sign Up**: Create new account

### Creating an Account

1. Click **"Sign Up"**
2. **Select your role:**
   - **Client**: To find lawyers
   - **Lawyer**: To offer legal services
   - **Citizen**: To learn about laws
3. **Fill the form** (fields change based on role):
   - **All roles**: Name, Email, Password, Phone
   - **Lawyer only**: CNIC, Expertise dropdown
4. Click **"Sign Up"**
5. **Auto-navigate** to your dashboard

### Login

1. Enter **email** and **password**
2. App auto-detects your role
3. Redirects to correct dashboard

### Exploring Features

#### As a Client:
- **Find Lawyers**: Browse by expertise, view profiles, request consultation
- **Post Case**: Submit legal case details
- **LawBot**: Chat with AI assistant (dummy responses)
- **Guides**: Read legal awareness articles

#### As a Lawyer:
- View **profile details**
- Check **case requests** (UI ready)
- Manage **clients** (placeholder)

#### As a Citizen:
- Read **Law Guides** (6 detailed articles)
- Chat with **LawBot**
- View **Legal News**

---

## 🎨 Design Highlights

### Color Scheme
- **Primary**: Navy Blue (#1A237E)
- **Gradients**: Blue shades (#1A237E → #3949AB)
- **Background**: Light gray (#F5F7FA)
- **Accents**: Red, Green, Orange for different categories

### Typography
- **Font**: Google Fonts - Poppins
- Clean, modern, and highly readable

### Animations
- Fade and scale transitions
- Smooth page navigation
- Loading indicators
- Chat typing animation
- Gradient backgrounds

---

## 📦 Dependencies Used

```yaml
dependencies:
  flutter: sdk
  provider: ^6.0.5                # State management
  google_fonts: ^6.1.0            # Typography
  lottie: ^3.1.0                  # Animations (ready for use)
  flutter_rating_bar: ^4.0.1      # Star ratings
  file_picker: ^6.1.1             # File upload (UI ready)
  image_picker: ^1.0.7            # Image selection (UI ready)
```

---

## ⚠️ Important Notes

### What's NOT Implemented (Coming in Future Milestones)

- ❌ **Backend integration** (no Supabase/Firebase)
- ❌ **Database persistence** (data resets on app restart)
- ❌ **Real AI chatbot** (LawBot gives dummy responses)
- ❌ **File uploads** (UI exists, functionality pending)
- ❌ **Real lawyer-client matching**
- ❌ **Payment integration**
- ❌ **Push notifications**
- ❌ **Real-time chat**

### Dummy Data

The app includes:
- **6 sample lawyers** with profiles
- **6 detailed legal guides**
- All stored in local files

### Authentication Behavior

- Users stored in **in-memory list**
- Data **clears on app restart**
- No password encryption (local only)
- For testing: Create any email/password

---

## 🧪 Testing the App

### Test Accounts
Since data resets, **create your own accounts** with any details:

**Example:**
```
Email: test@example.com
Password: 123456
Role: Client
```

### Features to Test

1. ✅ Signup for all 3 roles
2. ✅ Login with created account
3. ✅ Browse lawyers list
4. ✅ View lawyer profiles
5. ✅ Post a case
6. ✅ Read law guides
7. ✅ Chat with LawBot
8. ✅ Logout and switch roles

---

## 🎯 Next Milestones (40%-100%)

### 40% Milestone
- Backend integration (Supabase)
- Database persistence
- User profile management

### 60% Milestone
- Real lawyer-client matching
- Case management system
- AI chatbot integration

### 80% Milestone
- Payment integration
- Document upload/download
- Search and filters

### 100% Final
- Push notifications
- Real-time chat
- Analytics dashboard
- Admin panel

---

## 🐛 Known Issues

1. **Lottie animations** not used (icons used instead)
   - Reason: Need to add JSON files to `assets/lottie/`
   - Can be added later

2. **File picker** only shows UI
   - Backend needed for storage

3. **Data persistence** missing
   - Will be added with backend

---

## 👨‍💻 Development Info

### Built With
- **Flutter 3.7+**
- **Dart 3.7.2+**
- **Material Design 3**
- **Provider** for state management

### Code Quality
- Clean architecture
- Reusable widgets
- Proper folder structure
- Comments in complex logic
- Material 3 design patterns

---

## 📞 Support

For questions about this implementation:
1. Check the code comments
2. Review the folder structure
3. Test the app thoroughly

---

## ✨ Summary

This **30% milestone** represents a **fully functional UI prototype** with:
- ✅ Complete authentication flow
- ✅ All major screens implemented
- ✅ Beautiful, modern design
- ✅ Smooth navigation
- ✅ Role-based dashboards
- ✅ Dummy data for testing
- ✅ Clean, maintainable code

**Ready for backend integration in the next phase!** 🚀

---

**SnapLaw** - Making Legal Help Accessible to Everyone
