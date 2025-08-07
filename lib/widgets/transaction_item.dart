import 'package:flutter/material.dart';
import '../constants/colors.dart';

class TransactionItem extends StatelessWidget {
  final String title;
  final String location;
  final String time;
  final String amount;
  final String? batteryId;
  final VoidCallback? onTap;

  const TransactionItem({
    Key? key,
    required this.title,
    required this.location,
    required this.time,
    required this.amount,
    this.batteryId,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 40,
              color: AppColors.primary,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    '$location\n$time',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              batteryId ?? amount,
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}