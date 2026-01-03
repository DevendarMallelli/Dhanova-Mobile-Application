import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class VisitorLogsScreen extends StatelessWidget {
  const VisitorLogsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final visitors = [
      {
        'name': 'John Doe',
        'purpose': 'Delivery',
        'unit': 'A-101',
        'time': '10:30 AM',
        'date': 'Today',
        'status': 'Approved',
        'color': AppColors.success,
      },
      {
        'name': 'Sarah Wilson',
        'purpose': 'Guest Visit',
        'unit': 'B-205',
        'time': '2:15 PM',
        'date': 'Today',
        'status': 'Pending',
        'color': AppColors.warning,
      },
      {
        'name': 'Mike Johnson',
        'purpose': 'Maintenance',
        'unit': 'C-301',
        'time': '4:45 PM',
        'date': 'Yesterday',
        'status': 'Rejected',
        'color': AppColors.error,
      },
      {
        'name': 'Emma Davis',
        'purpose': 'Guest Visit',
        'unit': 'A-102',
        'time': '11:20 AM',
        'date': 'Yesterday',
        'status': 'Approved',
        'color': AppColors.success,
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
        ),
        title: const Text(
          'Visitor Logs',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              _showFilterDialog(context);
            },
            icon: const Icon(Icons.filter_list, color: AppColors.primary),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: visitors.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final visitor = visitors[index];
          return _buildVisitorCard(visitor);
        },
      ),
    );
  }

  Widget _buildVisitorCard(Map<String, dynamic> visitor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: (visitor['color'] as Color).withOpacity(0.1),
            child: Text(
              visitor['name']!.substring(0, 1),
              style: TextStyle(
                color: visitor['color'] as Color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  visitor['name']!,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${visitor['purpose']} • Unit ${visitor['unit']}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textLight,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${visitor['date']} at ${visitor['time']}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: (visitor['color'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              visitor['status']!,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: visitor['color'] as Color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Filter Logs'),
          content: const Text('This would show filter options for visitor logs.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Apply'),
            ),
          ],
        );
      },
    );
  }
}