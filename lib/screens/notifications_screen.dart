import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../widgets/custom_widgets.dart';
import '../theme/app_theme.dart';
import '../providers/notification_provider.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notificationProvider = context.watch<NotificationProvider>();
    final alerts = notificationProvider.notifications;

    return RefreshIndicator(
      onRefresh: () => notificationProvider.fetchNotifications(),
      child: ListView.builder(
        primary: true,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppTheme.paddingMedium),
        itemCount: alerts.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const AppSectionTitle(
              title: 'Notifications',
              subtitle: 'Threshold Alerts & System Activity',
            );
          }
          
          final alert = alerts[index - 1];
          final bool isWarning = alert.type == 'WARNING';

          return AppCard(
            semanticLabel: "Alert: ${alert.title}, ${alert.message}, at ${alert.time}",
            padding: EdgeInsets.zero,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: (isWarning ? AppTheme.errorColor : AppTheme.primaryColor).withValues(alpha: 0.1),
                child: Icon(
                  isWarning ? Icons.warning_amber_rounded : Icons.info_outline, 
                  color: isWarning ? AppTheme.errorColor : AppTheme.primaryColor
                ),
              ),
              title: Text(alert.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(alert.message),
              trailing: Text(alert.time, style: const TextStyle(color: Colors.grey, fontSize: 10)),
            ),
          );
        },
      ),
    );
  }
}
