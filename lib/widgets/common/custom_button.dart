// TODO: Import Flutter Material package
// TODO: Import 'package:flutter/material.dart'

/// CustomButton is a reusable button widget with consistent styling
/// Supports loading state, outlined variant, icons, and custom colors
/// Same structure as SmartBooks AI's CustomButton
class CustomButton extends StatelessWidget {
  // TODO: Define required and optional properties
  // - final String text (button label)
  // - final VoidCallback onPressed (tap handler)
  // - final bool isLoading (show loading spinner)
  // - final bool isOutlined (outlined vs filled style)
  // - final Color? backgroundColor (custom background color)
  // - final Color? textColor (custom text color)
  // - final IconData? icon (optional icon before text)
  // - final double? width (optional fixed width)
  // - final double height (default 56)

  // TODO: Create constructor with all parameters
  // const CustomButton({
  //   super.key,
  //   required this.text,
  //   required this.onPressed,
  //   this.isLoading = false,
  //   this.isOutlined = false,
  //   this.backgroundColor,
  //   this.textColor,
  //   this.icon,
  //   this.width,
  //   this.height = 56,
  // });

  // TODO: Implement build method
  // @override
  // Widget build(BuildContext context) {
  //   // If isOutlined is true, return OutlinedButton
  //   // Otherwise, return ElevatedButton
  //   //
  //   // Both wrapped in SizedBox for consistent sizing
  //   //
  //   // Button content:
  //   // - If isLoading: show CircularProgressIndicator
  //   // - Else if icon != null: show Row with Icon and Text
  //   // - Else: show just Text
  //   //
  //   // Disable button (null onPressed) when isLoading is true
  // }

  // TODO: Create helper method for button content
  // Widget _buildChild(BuildContext context) {
  //   if (isLoading) {
  //     return const SizedBox(
  //       height: 24,
  //       width: 24,
  //       child: CircularProgressIndicator(
  //         strokeWidth: 2,
  //         valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
  //       ),
  //     );
  //   }
  //   if (icon != null) {
  //     return Row(
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       children: [
  //         Icon(icon, size: 20),
  //         const SizedBox(width: 8),
  //         Text(text),
  //       ],
  //     );
  //   }
  //   return Text(text);
  // }
}
