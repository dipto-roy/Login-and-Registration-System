import 'package:flutter/material.dart';

class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final double? maxWidth;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth,
    this.padding,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    // Determine max width based on screen size
    double containerMaxWidth = maxWidth ?? _getMaxWidth(screenWidth);

    return Container(
      width: double.infinity,
      margin: margin ?? const EdgeInsets.symmetric(horizontal: 16),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: containerMaxWidth),
          child: Container(
            padding: padding ?? _getPadding(screenWidth),
            child: child,
          ),
        ),
      ),
    );
  }

  double _getMaxWidth(double screenWidth) {
    if (screenWidth < 600) {
      // Mobile
      return screenWidth - 32;
    } else if (screenWidth < 1200) {
      // Tablet
      return 500;
    } else {
      // Desktop
      return 600;
    }
  }

  EdgeInsetsGeometry _getPadding(double screenWidth) {
    if (screenWidth < 600) {
      // Mobile
      return const EdgeInsets.all(16);
    } else if (screenWidth < 1200) {
      // Tablet
      return const EdgeInsets.all(24);
    } else {
      // Desktop
      return const EdgeInsets.all(32);
    }
  }
}

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          return mobile;
        } else if (constraints.maxWidth < 1200) {
          return tablet ?? mobile;
        } else {
          return desktop;
        }
      },
    );
  }
}
