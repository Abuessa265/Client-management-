import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:intl/intl.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/helpers/ui_helpers.dart';

class ImportRecordCardWidgets extends StatelessWidget {
  final String fileName;
  final String dateTime;
  final String status;
  final int records;
  final VoidCallback onViewDetails;

  const ImportRecordCardWidgets({
    super.key,
    required this.fileName,
    required this.dateTime,
    required this.status,
    required this.records,
    required this.onViewDetails,
  });

  /// ✅ Helper method to format datetime string
  String _formatDateTime(String rawDateTime) {
    try {
      // Parse API datetime and convert to local timezone
      DateTime parsed = DateTime.parse(rawDateTime).toLocal();

      // Format: Aug 28, 2025 • 11:12 AM
      return DateFormat("MMM d, yyyy • h:mm a").format(parsed);
    } catch (e) {
      return rawDateTime; // fallback if parsing fails
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      color: AppColor.cFFFFFF,
      margin: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Top Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(fileName,
                          style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                              color: AppColor.c000000)),
                      Text(_formatDateTime(dateTime),
                          style:
                              TextStyle(color: Colors.grey[600], fontSize: 13)),
                    ],
                  ),
                ),

                /// Status
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: status == "complated"
                        ? Colors.green.shade50
                        : Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color:
                          status == "complated" ? Colors.green : Colors.orange,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                )
              ],
            ),

            UIHelper.verticalSpace(20.w),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("$records records imported",
                    style: TextStyle(color: Colors.grey[700], fontSize: 14)),
                ElevatedButton(
                  onPressed: onViewDetails,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.c5F57FF,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text("View Details".tr),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
