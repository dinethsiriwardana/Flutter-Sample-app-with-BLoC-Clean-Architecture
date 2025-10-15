# Round UI Components

This guide explains how to use the round text fields and buttons in the Sample Mobile app.

## Round Text Fields

### Basic Usage

```dart
import 'package:Sample_mobile/shared/widgets/widgets.dart';

// Basic text field with round borders
RoundTextField(
  controller: myController,
  labelText: 'Your Label',
  hintText: 'Enter text here',
  prefixIcon: Icons.text_fields,
)
```

### Specialized Fields

```dart
// Email field with validation
RoundEmailField(
  controller: emailController,
  // Built-in email validation
)

// Password field with toggle visibility
RoundPasswordField(
  controller: passwordController,
  // Built-in password toggle
)
```

### Customization Options

```dart
RoundTextField(
  controller: controller,
  labelText: 'Custom Field',
  hintText: 'Custom styling',
  prefixIcon: Icons.person,
  suffixIcon: IconButton(
    icon: Icon(Icons.clear),
    onPressed: () => controller.clear(),
  ),
  borderRadius: 20.0,        // Custom border radius
  fillColor: Colors.grey[50], // Custom background color
  borderColor: Colors.blue,   // Custom border color
  maxLines: 3,               // For multiline text
  validator: (value) {
    // Custom validation
    if (value?.isEmpty ?? true) {
      return 'Field is required';
    }
    return null;
  },
)
```

## Round Buttons

### Button Types

```dart
// Primary button (default)
RoundButton.primary(
  text: 'Primary Action',
  onPressed: () => doSomething(),
)

// Secondary button
RoundButton.secondary(
  text: 'Secondary Action',
  onPressed: () => doSomething(),
)

// Outline button
RoundButton.outline(
  text: 'Outline Action',
  onPressed: () => doSomething(),
)

// Text button
RoundButton.text(
  text: 'Text Action',
  onPressed: () => doSomething(),
)

// Semantic buttons
RoundButton.danger(
  text: 'Delete',
  icon: Icons.delete,
  onPressed: () => deleteItem(),
)

RoundButton.success(
  text: 'Save',
  icon: Icons.check,
  onPressed: () => saveItem(),
)

RoundButton.warning(
  text: 'Warning',
  icon: Icons.warning,
  onPressed: () => showWarning(),
)
```

### Button Sizes

```dart
// Small button
RoundButton.primary(
  text: 'Small',
  size: RoundButtonSize.small,
  onPressed: () => doSomething(),
)

// Medium button (default)
RoundButton.primary(
  text: 'Medium',
  size: RoundButtonSize.medium,
  onPressed: () => doSomething(),
)

// Large button
RoundButton.primary(
  text: 'Large',
  size: RoundButtonSize.large,
  onPressed: () => doSomething(),
)
```

### Loading Buttons

```dart
// Loading button that shows spinner when loading
RoundLoadingButton(
  text: 'Submit',
  loadingText: 'Submitting...', // Optional different text while loading
  isLoading: isSubmitting,
  onPressed: () => submitForm(),
)

// Manual loading state
RoundButton.primary(
  text: 'Processing',
  isLoading: true,
  onPressed: () {}, // Will be disabled while loading
)
```

### Icon Buttons

```dart
// Round icon-only button
RoundIconButton(
  icon: Icons.edit,
  tooltip: 'Edit Item',
  onPressed: () => editItem(),
)

// Different types and sizes
RoundIconButton(
  icon: Icons.delete,
  type: RoundButtonType.danger,
  size: RoundButtonSize.small,
  tooltip: 'Delete Item',
  onPressed: () => deleteItem(),
)
```

### Button with Icons

```dart
// Button with icon and text
RoundButton.primary(
  text: 'Login',
  icon: Icons.login,
  onPressed: () => login(),
)
```

### Full Width Buttons

```dart
// Button that takes full width of container
RoundButton.primary(
  text: 'Full Width Button',
  width: double.infinity,
  onPressed: () => doSomething(),
)
```

### Disabled Buttons

```dart
// Disabled by setting onPressed to null
RoundButton.primary(
  text: 'Disabled',
  onPressed: null,
)

// Disabled using enabled property
RoundButton.primary(
  text: 'Conditionally Disabled',
  enabled: someCondition,
  onPressed: () => doSomething(),
)
```

## Color Schemes

The components automatically adapt to light and dark themes:

- **Light Theme**: Uses `AppColors.primaryBlue`, `AppColors.white`, etc.
- **Dark Theme**: Uses `AppColors.darkPrimaryBlue`, `AppColors.darkSurface`, etc.

## Responsive Design

All components use the responsive system:

- Font sizes adapt to screen size
- Button heights scale appropriately
- Spacing adjusts for different devices
- Icon sizes are responsive

## Example Login Form

```dart
Column(
  children: [
    RoundEmailField(
      controller: emailController,
      validator: (value) {
        if (value?.isEmpty ?? true) return 'Email required';
        return null;
      },
    ),
    SizedBox(height: 16),

    RoundPasswordField(
      controller: passwordController,
      validator: (value) {
        if (value?.isEmpty ?? true) return 'Password required';
        if (value!.length < 6) return 'Password too short';
        return null;
      },
    ),
    SizedBox(height: 24),

    RoundLoadingButton(
      text: 'Sign In',
      width: double.infinity,
      isLoading: isLoggingIn,
      onPressed: () => signIn(),
    ),
    SizedBox(height: 16),

    RoundButton.text(
      text: 'Forgot Password?',
      size: RoundButtonSize.small,
      onPressed: () => navigateToForgotPassword(),
    ),
  ],
)
```

## Integration

Import the widgets:

```dart
import 'package:Sample_mobile/shared/widgets/widgets.dart';
```

This imports all the round components:

- `RoundTextField`
- `RoundEmailField`
- `RoundPasswordField`
- `RoundButton`
- `RoundLoadingButton`
- `RoundIconButton`

All components follow the app's design system and automatically adapt to themes and screen sizes.
