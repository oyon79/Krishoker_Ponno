// core/widgets/custom_app_bar.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/theme_provider.dart';
import 'voice_button.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showVoiceButton;
  final Function(String)? onVoiceResult;

  const CustomAppBar({
    required this.title,
    this.actions,
    this.showVoiceButton = true,
    this.onVoiceResult,
  });

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      actions: [
        if (showVoiceButton && onVoiceResult != null)
          VoiceButton(onResult: onVoiceResult!),
        IconButton(
          icon: Icon(themeProvider.themeMode == ThemeMode.dark
              ? Icons.light_mode
              : Icons.dark_mode),
          onPressed: () {
            themeProvider.toggleTheme(themeProvider.themeMode != ThemeMode.dark);
          },
        ),
        ...?actions,
      ],
    );
  }
}