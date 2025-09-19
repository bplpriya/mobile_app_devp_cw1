# CW1 - Flutter App

## ★ Project Tasks

### ★ Task 1: Counter Button
- Displayed an initial counter value on the screen.
- Added an **Increment** button to increase the counter by 1 each time it is pressed.
- Implemented using:
  - `Text` widget to show the counter.
  - `ElevatedButton` widget for the increment action.
  - A variable to track the counter state.
  - `onPressed` event handler to update the counter.

### ★ Task 2: Image Toggle
- Displayed an initial image on the screen.
- Added a **Toggle Image** button to switch between two images.
- Enabled **Light Mode** and **Dark Mode** toggle using Flutter’s `ThemeData`.
- Implemented using:
  - `Image` widget to show the image.
  - `ElevatedButton` for toggling.
  - Boolean variable to track current image state.
  - `setState()` to dynamically update UI.
- Added smooth image transition with:
  - `AnimationController`
  - `CurvedAnimation`
  - `FadeTransition`
  - `_toggleImage` method to animate image changes.

### ★ Graduate-Level Task: Reset Button
- Added a **Reset** button with a user confirmation dialog.
- Integrated **SharedPreferences** to save the counter and image state across app sessions.
- Implemented functionality to:
  - Reset counter to 0.
  - Revert image to initial state.
  - Clear all saved data upon confirmation.

---
