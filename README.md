CW1 - Flutter App
📍 Project Tasks
Task 1: Counter Button
•	Displayed an initial counter value on the screen.
•	Added an Increment button that increases the counter by 1 on press.
•	Implemented using:
o	Text widget for displaying the counter.
o	ElevatedButton widget for the increment action.
o	A variable to track the counter state.
o	onPressed event handler to update the counter value.
Task 2: Image Toggle
•	Displayed an initial image on the screen.
•	Added a Toggle Image button to switch between two images.
•	Enabled Light Mode and Dark Mode toggle using Flutter’s ThemeData.
•	Implemented using:
o	Image widget to display images.
o	ElevatedButton to toggle images.
o	Boolean variable to track current image state.
o	setState() to update UI dynamically.
•	Added smooth image transition using:
o	AnimationController
o	CurvedAnimation
o	FadeTransition
o	_toggleImage method to animate image changes.
Graduate-Level Task: Reset Button
•	Added a Reset button with a user confirmation dialog.
•	Integrated SharedPreferences to persist counter value and image state across app sessions.
•	Implemented functionality to:
o	Reset counter to 0.
o	Revert image to initial state.
o	Clear all stored data on confirmation.
________________________________________
🛠 Commands Used
Flutter Project Setup
flutter create cw1
cd cw1
flutter pub get
Run App on Emulator or Device
flutter run
Build Release APK
flutter clean
flutter pub get
flutter build apk --release
•	The APK will be available at:
<project_folder>/build/app/outputs/flutter-apk/app-release.apk
________________________________________
Notes: - This README focuses on tasks completed and important commands for reference.
