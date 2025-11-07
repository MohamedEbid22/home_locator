import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CityRow extends StatelessWidget {
  final String city;
  const CityRow({required this.city});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.location_on, size: 16.sp, color: Colors.grey),
        SizedBox(width: 5.w),
        Flexible(
          child: Text(
            (city).split(',').first.trim(),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
          ),
        ),
      ],
    );
  }
}
