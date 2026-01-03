import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({super.key});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {
  final List<Map<String, dynamic>> _emergencyContacts = [
    {
      'name': 'Security Office',
      'number': '+1 (555) 123-4567',
      'icon': Icons.security,
      'type': 'security'
    },
    {
      'name': 'Management Office',
      'number': '+1 (555) 234-5678',
      'icon': Icons.business,
      'type': 'management'
    },
    {
      'name': 'Fire Department',
      'number': '911',
      'icon': Icons.local_fire_department,
      'type': 'fire'
    },
    {
      'name': 'Police',
      'number': '911',
      'icon': Icons.local_police,
      'type': 'police'
    },
    {
      'name': 'Medical Emergency',
      'number': '911',
      'icon': Icons.local_hospital,
      'type': 'medical'
    },
    {
      'name': 'Maintenance Emergency',
      'number': '+1 (555) 345-6789',
      'icon': Icons.build,
      'type': 'maintenance'
    },
  ];

  final List<Map<String, dynamic>> _recentAlerts = [
    {
      'type': 'Fire Alarm Test',
      'time': '2 hours ago',
      'status': 'Resolved',
      'color': AppColors.success,
      'priority': 'Low'
    },
    {
      'type': 'Power Outage',
      'time': '1 day ago',
      'status': 'Resolved',
      'color': AppColors.success,
      'priority': 'Medium'
    },
    {
      'type': 'Water Leak',
      'time': '3 days ago',
      'status': 'Resolved',
      'color': AppColors.success,
      'priority': 'High'
    },
  ];

  bool _isEmergencyActive = false;
  int _emergencyCountdown = 30; // 30 seconds countdown

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: _isEmergencyActive ? _buildEmergencyActiveView() : _buildNormalView(),
      floatingActionButton: _buildQuickCallFAB(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: _isEmergencyActive ? AppColors.error : AppColors.surface,
      elevation: 0,
      leading: IconButton(
        onPressed: () {
          if (_isEmergencyActive) {
            _showCancelEmergencyDialog();
          } else {
            Navigator.pop(context);
          }
        },
        icon: Icon(
          Icons.arrow_back,
          color: _isEmergencyActive ? Colors.white : AppColors.textDark,
        ),
      ),
      title: Text(
        _isEmergencyActive ? 'EMERGENCY ACTIVE' : 'Emergency',
        style: TextStyle(
          color: _isEmergencyActive ? Colors.white : AppColors.textDark,
          fontWeight: FontWeight.bold,
          fontSize: _isEmergencyActive ? 18 : 20,
        ),
      ),
      actions: _isEmergencyActive ? [] : [
        IconButton(
          onPressed: _showEmergencyHistory,
          icon: const Icon(Icons.history, color: AppColors.textDark),
        ),
      ],
    );
  }

  Widget _buildNormalView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildEmergencyAlertCard(),
          const SizedBox(height: 24),
          _buildQuickActions(),
          const SizedBox(height: 24),
          _buildEmergencyContacts(),
          const SizedBox(height: 24),
          _buildRecentAlerts(),
          const SizedBox(height: 24),
          _buildEmergencyProcedures(),
        ],
      ),
    );
  }

  Widget _buildEmergencyActiveView() {
    return Container(
      color: AppColors.error.withOpacity(0.05),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.emergency,
                      size: 120,
                      color: AppColors.error,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'EMERGENCY ALERT ACTIVATED',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.error,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Emergency services have been notified and are on their way.\nStay calm and follow emergency procedures.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.textDark,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 32),
                    _buildCountdownTimer(),
                    const SizedBox(height: 32),
                    _buildEmergencyUpdates(),
                  ],
                ),
              ),
            ),
          ),
          _buildEmergencyActions(),
        ],
      ),
    );
  }

  Widget _buildEmergencyAlertCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.error.withOpacity(0.1),
            AppColors.error.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.error.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: AppColors.error.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          const Icon(
            Icons.emergency,
            size: 64,
            color: AppColors.error,
          ),
          const SizedBox(height: 16),
          const Text(
            'Emergency Alert System',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.error,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Press this button only in case of genuine emergency. This will immediately notify security, management, and emergency services.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textLight,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _activateEmergency,
                  icon: const Icon(Icons.emergency),
                  label: const Text('ACTIVATE EMERGENCY'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              IconButton(
                onPressed: _testEmergencySystem,
                icon: const Icon(Icons.build),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.surface,
                  foregroundColor: AppColors.textDark,
                  padding: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: AppColors.textLight.withOpacity(0.3)),
                  ),
                ),
                tooltip: 'Test System',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    final quickActions = [
      {
        'title': 'Medical Help',
        'icon': Icons.medical_services,
        'color': AppColors.error,
        'onTap': () => _contactEmergencyService('medical'),
      },
      {
        'title': 'Fire Emergency',
        'icon': Icons.local_fire_department,
        'color': Colors.orange,
        'onTap': () => _contactEmergencyService('fire'),
      },
      {
        'title': 'Security',
        'icon': Icons.security,
        'color': AppColors.primary,
        'onTap': () => _contactEmergencyService('security'),
      },
      {
        'title': 'Quick Message',
        'icon': Icons.message,
        'color': AppColors.info,
        'onTap': _sendQuickEmergencyMessage,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Quick Actions',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textDark,
          ),
        ),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
          ),
          itemCount: quickActions.length,
          itemBuilder: (context, index) {
            final action = quickActions[index];
            return Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: InkWell(
                onTap: action['onTap'] as VoidCallback?,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        (action['color'] as Color).withOpacity(0.9),
                        (action['color'] as Color).withOpacity(0.7),
                      ],
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        action['icon'] as IconData,
                        size: 32,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        action['title'] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildEmergencyContacts() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(Icons.contacts, color: AppColors.primary, size: 20),
                SizedBox(width: 8),
                Text(
                  'Emergency Contacts',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          ..._emergencyContacts.map((contact) => _buildContactTile(contact)),
        ],
      ),
    );
  }

  Widget _buildContactTile(Map<String, dynamic> contact) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          contact['icon'] as IconData,
          color: AppColors.primary,
          size: 20,
        ),
      ),
      title: Text(
        contact['name'] as String,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.textDark,
        ),
      ),
      subtitle: Text(
        contact['number'] as String,
        style: const TextStyle(color: AppColors.textLight),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: () => _makePhoneCall(contact['number'] as String),
            icon: const Icon(Icons.phone, color: AppColors.success),
            tooltip: 'Call',
          ),
          IconButton(
            onPressed: () => _sendMessage(contact['number'] as String),
            icon: const Icon(Icons.message, color: AppColors.info),
            tooltip: 'Message',
          ),
        ],
      ),
    );
  }

  Widget _buildRecentAlerts() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Row(
              children: [
                Icon(Icons.history, color: AppColors.primary, size: 20),
                SizedBox(width: 8),
                Text(
                  'Recent Alerts',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
          ..._recentAlerts.map((alert) => _buildAlertTile(alert)),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _showEmergencyHistory,
                child: const Text('View Full History'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertTile(Map<String, dynamic> alert) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: (alert['color'] as Color).withOpacity(0.1),
        child: Icon(
          Icons.warning,
          color: alert['color'] as Color,
          size: 20,
        ),
      ),
      title: Text(
        alert['type'] as String,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          color: AppColors.textDark,
        ),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(alert['time'] as String),
          const SizedBox(height: 2),
          Text(
            'Priority: ${alert['priority']}',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textLight,
            ),
          ),
        ],
      ),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: (alert['color'] as Color).withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          alert['status'] as String,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: alert['color'] as Color,
          ),
        ),
      ),
    );
  }

  Widget _buildEmergencyProcedures() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.list_alt, color: AppColors.primary, size: 20),
              SizedBox(width: 8),
              Text(
                'Emergency Procedures',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildProcedureStep('1. Stay Calm', 'Take a deep breath and assess the situation.'),
          _buildProcedureStep('2. Activate Alert', 'Press the emergency button if immediate help is needed.'),
          _buildProcedureStep('3. Follow Instructions', 'Listen to emergency personnel and follow building procedures.'),
          _buildProcedureStep('4. Evacuate if Necessary', 'Use designated emergency exits and assembly points.'),
        ],
      ),
    );
  }

  Widget _buildProcedureStep(String step, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                step.substring(0, 1),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  description,
                  style: const TextStyle(
                    color: AppColors.textLight,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountdownTimer() {
    return Column(
      children: [
        const Text(
          'Emergency services arriving in:',
          style: TextStyle(
            fontSize: 16,
            color: AppColors.textLight,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '$_emergencyCountdown seconds',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: AppColors.error,
          ),
        ),
      ],
    );
  }

  Widget _buildEmergencyUpdates() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.error.withOpacity(0.2)),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Latest Update:',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Security team dispatched. Emergency services notified. Estimated arrival: 5-7 minutes.',
            style: TextStyle(
              color: AppColors.textLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyActions() {
    return Container(
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(color: AppColors.textLight.withOpacity(0.1)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: _updateEmergencyStatus,
              icon: const Icon(Icons.update),
              label: const Text('Update Status'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.textDark,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: _deactivateEmergency,
              icon: const Icon(Icons.check),
              label: const Text('Resolve'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickCallFAB() {
    return FloatingActionButton(
      onPressed: _showQuickCallMenu,
      backgroundColor: AppColors.error,
      foregroundColor: Colors.white,
      child: const Icon(Icons.phone),
    );
  }

  // Event Handlers
  void _activateEmergency() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Activate Emergency Alert?'),
        content: const Text(
          'This will immediately notify:\n\n• Security Personnel\n• Management Office\n• Emergency Services\n• All Residents\n\nAre you sure this is an emergency situation?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _isEmergencyActive = true;
                _startCountdown();
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Emergency alert activated! Help is on the way.'),
                  backgroundColor: AppColors.error,
                  duration: Duration(seconds: 5),
                ),
              );
            },
            child: const Text(
              'ACTIVATE',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  void _deactivateEmergency() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Resolve Emergency?'),
        content: const Text('Is the emergency situation now under control?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _isEmergencyActive = false;
                _emergencyCountdown = 30;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Emergency resolved. Situation normalized.'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            child: const Text('Yes'),
          ),
        ],
      ),
    );
  }

  void _showCancelEmergencyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Emergency?'),
        content: const Text('Are you sure you want to cancel the emergency alert?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _isEmergencyActive = false;
                _emergencyCountdown = 30;
              });
            },
            child: const Text('Yes'),
          ),
        ],
      ),
    );
  }

  void _startCountdown() {
    // Simulate countdown timer
    Future.delayed(const Duration(seconds: 1), () {
      if (_isEmergencyActive && _emergencyCountdown > 0) {
        setState(() {
          _emergencyCountdown--;
        });
        _startCountdown();
      }
    });
  }

  void _testEmergencySystem() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Test Emergency System'),
        content: const Text('This will test the emergency notification system without activating real alerts.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Emergency system test completed successfully.'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            child: const Text('Test'),
          ),
        ],
      ),
    );
  }

  void _contactEmergencyService(String service) {
    // Implementation for contacting specific emergency services
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Connecting to $service emergency...'),
        backgroundColor: AppColors.info,
      ),
    );
  }

  void _sendQuickEmergencyMessage() {
    // Implementation for sending quick emergency messages
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quick Emergency Message'),
        content: const Text('Send a pre-defined emergency message to contacts.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Emergency message sent to all contacts.'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            child: const Text('Send'),
          ),
        ],
      ),
    );
  }

  void _makePhoneCall(String number) {
    // Implementation for making phone calls
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Calling $number...'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _sendMessage(String number) {
    // Implementation for sending messages
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Messaging $number...'),
        backgroundColor: AppColors.info,
      ),
    );
  }

  void _showEmergencyHistory() {
    // Implementation for showing emergency history
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Opening emergency history...'),
        backgroundColor: AppColors.info,
      ),
    );
  }

  void _showQuickCallMenu() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Quick Call',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _emergencyContacts.take(4).map((contact) {
                return ActionChip(
                  avatar: Icon(contact['icon'] as IconData, size: 16),
                  label: Text(contact['name'] as String),
                  onPressed: () => _makePhoneCall(contact['number'] as String),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _updateEmergencyStatus() {
    // Implementation for updating emergency status
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Emergency status updated.'),
        backgroundColor: AppColors.info,
      ),
    );
  }
}