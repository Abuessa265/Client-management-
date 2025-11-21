import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_icons.dart';
import 'package:thibaudbdx_flutter/features/contact_main/client_contact/contact_screen/widgets/client_activity_widgets.dart';
import 'package:thibaudbdx_flutter/networks/api_acess.dart';

class ClientActivityListWidgets extends StatelessWidget {
  const ClientActivityListWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: GetClientActivityRXObj.dataFetcher,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(
              color: AppColor.c5F57FF,
            ),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Text('Error: ${snapshot.error}'),
          );
        }

        if (!snapshot.hasData || snapshot.data == null) {
          return Center(
            child: Text('No data available'),
          );
        }

        final activityList = snapshot.data?.data;
        if (activityList == null || activityList.isEmpty) {
          return Center(
            child: Text('No activity list available'),
          );
        }

        return SizedBox(
          height: 500.h,
          child: ListView.builder(
            shrinkWrap: true,
            primary: false,
            itemCount: activityList.length,
            itemBuilder: (context, index) {
              final activityData = activityList[index];

              // Use fallback values if null
              final name = activityData.name ?? 'No name';
              final title = activityData.title ?? 'Notitle';
              final date = activityData.date?.toString() ?? 'No Date';
              final time = activityData.time ?? 'No Time';
              final type = activityData.type ?? 'unknown';

              return ClientActivityWidgets(
                icons: getIconForType(type),
                // tittle: name,
                tittle: type.toLowerCase() == 'voice' ? title : name,
                date: _formatDate(date),
                time: _formatTime(time),
              );
            },
          ),
        );
      },
    );
  }

  /// Returns icon based on type
  String getIconForType(String type) {
    switch (type.toLowerCase()) {
      case 'task':
        return AppIcons.task;
      case 'meeting':
        return AppIcons.meeting;
      case 'tasting':
        return AppIcons.tasting;
      case 'voice':
        return AppIcons.voice;
      default:
        return AppIcons.task;
    }
  }

  String _formatDate(String? rawDate) {
    if (rawDate == null || rawDate.isEmpty) return 'N/A';
    try {
      DateTime parsedDate = DateTime.parse(rawDate);
      return DateFormat('MMM d, yyyy').format(parsedDate);
    } catch (e) {
      return rawDate;
    }
  }
  // Add this inside your ClientActivityListWidgets class

  String _formatTime(String? rawTime) {
    if (rawTime == null || rawTime.isEmpty) return 'N/A';
    try {
      final parsedTime = DateFormat('HH:mm:ss').parse(rawTime);
      return DateFormat('h:mm a').format(parsedTime); // 8:30 PM
    } catch (e) {
      return rawTime;
    }
  }
}
