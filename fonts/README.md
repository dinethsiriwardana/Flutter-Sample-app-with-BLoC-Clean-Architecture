# Font Setup Instructions

Your Flutter app now has custom fonts properly configured! 🎉

## Current Font Files:

### Inter Variable Font:

- `Inter-VariableFont_opsz,wght.ttf` - Variable font supporting:
  - **Optical Size (opsz)**: 14pt to 32pt for optimal readability
  - **Weight (wght)**: 100 to 900 for flexible typography

### JetBrains Mono:

- `JetBrainsMono-Regular.ttf` - Monospace font for code and technical text

## Font Features:

### Inter Variable Font Benefits:

- **Responsive Typography**: Automatically adjusts optical size based on font size
- **Flexible Weights**: Smooth weight transitions from thin (100) to black (900)
- **Better Readability**: Optical sizing ensures optimal letterforms at any size
- **Smaller Bundle Size**: Single file replaces multiple static font files

### Usage in Theme:

The theme is configured to use these fonts with:

- **Primary Font**: Inter (for UI text)
- **Monospace Font**: JetBrains Mono (for code/technical content)
- **Responsive Sizing**: Font sizes adapt to different screen sizes
- **Proper Line Heights**: Optimized for readability
- **Letter Spacing**: Fine-tuned for visual harmony

## Font Loading:

The fonts are automatically loaded when you run:

```bash
flutter pub get
```

## Testing the Fonts:

1. Run your app
2. Check that text appears with the new Inter font
3. Verify different font weights are working (400, 500, 600, 700)
4. Test on different screen sizes to see responsive typography

## Troubleshooting:

If fonts don't load:

1. Restart the Flutter app completely
2. Run `flutter clean` then `flutter pub get`
3. Check that font file paths in `pubspec.yaml` match exactly

## Customization:

You can adjust font properties in `/lib/shared/theme/theme.dart`:

- Font sizes
- Font weights
- Line heights
- Letter spacing
- Color schemes
