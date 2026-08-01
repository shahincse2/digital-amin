import 'package:flutter/material.dart';

import '../../../app/theme/theme.dart';

enum AppButtonType {
  filled,
  outlined,
  text,
}

class AppButton extends StatelessWidget {
  const AppButton.filled({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.isExpanded = true,
  }) : type = AppButtonType.filled;

  const AppButton.outlined({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.isExpanded = true,
  }) : type = AppButtonType.outlined;

  const AppButton.text({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.isExpanded = false,
  }) : type = AppButtonType.text;

  final AppButtonType type;

  final String text;

  final VoidCallback? onPressed;

  final Widget? icon;

  final bool isLoading;

  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final Widget child = _buildButton(context);

    if (!isExpanded) {
      return child;
    }

    return SizedBox(
      width: double.infinity,
      height: AppSizes.buttonHeight,
      child: child,
    );
  }

  Widget _buildButton(BuildContext context) {
    switch (type) {
      case AppButtonType.filled:
        return _buildFilledButton(context);

      case AppButtonType.outlined:
        return _buildOutlinedButton(context);

      case AppButtonType.text:
        return _buildTextButton(context);
    }
  }

  Widget _buildFilledButton(BuildContext context) {
    if (icon != null && !isLoading) {
      return FilledButton.icon(
        onPressed: isLoading ? null : onPressed,
        icon: icon!,
        label: Text(text),
      );
    }

    return FilledButton(
      onPressed: isLoading ? null : onPressed,
      child: _buttonChild(context),
    );
  }

  Widget _buildOutlinedButton(BuildContext context) {
    if (icon != null && !isLoading) {
      return OutlinedButton.icon(
        onPressed: isLoading ? null : onPressed,
        icon: icon!,
        label: Text(text),
      );
    }

    return OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      child: _buttonChild(context),
    );
  }

  Widget _buildTextButton(BuildContext context) {
    if (icon != null && !isLoading) {
      return TextButton.icon(
        onPressed: isLoading ? null : onPressed,
        icon: icon!,
        label: Text(text),
      );
    }

    return TextButton(
      onPressed: isLoading ? null : onPressed,
      child: _buttonChild(context),
    );
  }

  Widget _buttonChild(BuildContext context) {
    if (isLoading) {
      return SizedBox(
        width: AppSizes.iconLg,
        height: AppSizes.iconLg,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: _loadingColor(context),
        ),
      );
    }

    return Text(text);
  }

  Color _loadingColor(BuildContext context) {
    switch (type) {
      case AppButtonType.filled:
        return Theme.of(context).colorScheme.onPrimary;

      case AppButtonType.outlined:
      case AppButtonType.text:
        return Theme.of(context).colorScheme.primary;
    }
  }
}