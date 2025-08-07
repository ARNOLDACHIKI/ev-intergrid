import 'package:flutter/material.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../constants/colors.dart';

class BatteryIndicator extends StatelessWidget {
  final int percentage;
  final String remainingKm;
  final String? health;

  const BatteryIndicator({
    Key? key,
    required this.percentage,
    required this.remainingKm,
    this.health,
  }) : super(key: key);

  Color get _batteryColor {
    if (percentage > 60) return AppColors.primary;
    if (percentage > 30) return AppColors.warning;
    return AppColors.error;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              '$percentage%',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: LinearPercentIndicator(
                lineHeight: 10.0,
                percent: percentage / 100,
                backgroundColor: Colors.grey[300],
                progressColor: _batteryColor,
                barRadius: Radius.circular(5),
                padding: EdgeInsets.zero,
              ),
            ),
          ],
        ),
        SizedBox(height: 4),
        Row(
          children: [
            Text(
              '~$remainingKm km remaining',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
            if (health != null) ...[
              Spacer(),
              Text(
                'Health: $health',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}