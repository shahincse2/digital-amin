import 'package:digital_amin/app/app_colors.dart';
import 'package:flutter/material.dart';

import '../../app/extensions/utils_extension.dart';
import 'models/notification_item.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
    this.isOnline = false,
  });

  final NotificationItem notification;
  final bool isOnline;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Container(
        alignment: Alignment.topLeft,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.notificationModeColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text.rich(
          TextSpan(
            children: [
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Icon(
                    notification.icon,
                    color: isOnline
                        ? AppColors.primaryColor
                        : context.theme.colorScheme.onSecondaryContainer,
                    size: 18,
                  ),
                ),
              ),
              TextSpan(
                text: '${notification.mode} : ${notification.title}',
              ),
            ],
          ),
          style: TextStyle(fontSize: context.theme.textTheme.bodyMedium!.copyWith(
            color: context.theme.colorScheme.onSecondaryContainer,
            fontWeight: FontWeight.w500,
          ).fontSize),
        ),
      ),
    );
  }
}