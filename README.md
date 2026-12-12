# BMI Calculator

A Flutter Body Mass Index (BMI) calculator application built with a clean folder structure (`core`, `screens`, and `widgets`).

## Screens

- **Home Screen (`lib/screens/home_screen.dart`)**: Select gender (`Male` or `Female`), adjust height (`cm`) using a slider, and update `Weight` and `Age` values before navigating to the result screen.
- **Result Screen (`lib/screens/result_screen.dart`)**: Displays the result view and allows returning to the home screen via the `Re - Calculate` button.

## Project Structure

- `lib/main.dart`: Application entry point and theme configuration.
- `lib/core/app_colors.dart`: Color palette definitions.
- `lib/core/app_styles.dart`: Reusable text styles.
- `lib/screens/home_screen.dart`: Input screen.
- `lib/screens/result_screen.dart`: Result screen.
- `lib/widgets/gender_card.dart`: Gender selection card widget.
- `lib/widgets/height_card.dart`: Height slider card widget.
- `lib/widgets/counter_card.dart`: Weight and age counter card widget.
- `lib/widgets/bottom_button.dart`: Full-width action button widget.