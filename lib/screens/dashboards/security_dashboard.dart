import '../../models/visitor_models.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../utils/app_colors.dart';
import '../../widgets/stat_card.dart';

class SecurityDashboard extends StatefulWidget {
  const SecurityDashboard({super.key});

  @override
  State<SecurityDashboard> createState() => _SecurityDashboardState();
}

class _SecurityDashboardState extends State<SecurityDashboard> {
  final List<Visitor> _todayVisitors = [
    Visitor(
      name: 'John Doe',
      purpose: 'Delivery',
      unit: 'A-101',
      time: '10:30 AM',
      status: 'Approved',
      color: AppColors.success,
      visitorType: 'Delivery',
      phone: '+1 234-567-8900',
      idNumber: 'DL123456',
      vehicleNumber: 'ABC123',
    ),
    Visitor(
      name: 'Sarah Wilson',
      purpose: 'Guest Visit',
      unit: 'B-205',
      time: '2:15 PM',
      status: 'Pending',
      color: AppColors.warning,
      visitorType: 'Guest',
      phone: '+1 234-567-8901',
      idNumber: 'AAD789012',
    ),
    Visitor(
      name: 'Mike Johnson',
      purpose: 'Maintenance',
      unit: 'C-301',
      time: '4:45 PM',
      status: 'Rejected',
      color: AppColors.error,
      visitorType: 'Service',
      phone: '+1 234-567-8902',
      idNumber: 'EMP456789',
      company: 'QuickFix Services',
    ),
    Visitor(
      name: 'Emily Chen',
      purpose: 'Meeting',
      unit: 'D-102',
      time: '11:00 AM',
      status: 'Approved',
      color: AppColors.success,
      visitorType: 'Business',
      phone: '+1 234-567-8903',
      idNumber: 'VIS987654',
    ),
  ];

  final List<Map<String, dynamic>> _quickStats = [
    {'title': 'Total Visitors', 'value': '47', 'icon': Icons.people, 'color': AppColors.primary},
    {'title': 'Pending', 'value': '3', 'icon': Icons.pending_actions, 'color': AppColors.warning},
    {'title': 'Today', 'value': '12', 'icon': Icons.today, 'color': AppColors.success},
    {'title': 'Emergency', 'value': '0', 'icon': Icons.emergency, 'color': AppColors.error},
  ];

  int _currentShift = 1; // 1: Morning, 2: Afternoon, 3: Night
  bool _isEmergencyMode = false;
  final List<String> _shifts = ['Morning (6AM-2PM)', 'Afternoon (2PM-10PM)', 'Night (10PM-6AM)'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: _isEmergencyMode ? _buildEmergencyView() : _buildNormalView(),
      floatingActionButton: _buildQuickActionsFAB(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.surface,
      elevation: 2,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Security Dashboard',
            style: TextStyle(
              color: AppColors.textDark,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            _shifts[_currentShift - 1],
            style: TextStyle(
              color: AppColors.textLight,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      actions: [
        _buildShiftSelector(),
        IconButton(
          onPressed: _handleNotifications,
          icon: Stack(
            children: [
              const Icon(Icons.notifications_outlined, color: AppColors.textDark),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 16,
                    minHeight: 16,
                  ),
                  child: const Text(
                    '2',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ],
          ),
        ),
        _buildProfileMenu(),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildShiftSelector() {
    return PopupMenuButton<int>(
      icon: const Icon(Icons.schedule, color: AppColors.textDark),
      onSelected: (shift) {
        setState(() {
          _currentShift = shift;
        });
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem<int>(
          value: 1,
          child: Row(
            children: [
              Icon(Icons.wb_sunny, color: _currentShift == 1 ? AppColors.primary : AppColors.textLight),
              const SizedBox(width: 8),
              const Text('Morning Shift'),
            ],
          ),
        ),
        PopupMenuItem<int>(
          value: 2,
          child: Row(
            children: [
              Icon(Icons.brightness_5, color: _currentShift == 2 ? AppColors.primary : AppColors.textLight),
              const SizedBox(width: 8),
              const Text('Afternoon Shift'),
            ],
          ),
        ),
        PopupMenuItem<int>(
          value: 3,
          child: Row(
            children: [
              Icon(Icons.nights_stay, color: _currentShift == 3 ? AppColors.primary : AppColors.textLight),
              const SizedBox(width: 8),
              const Text('Night Shift'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProfileMenu() {
    return PopupMenuButton<String>(
      icon: CircleAvatar(
        backgroundColor: AppColors.primary,
        radius: 16,
        child: Consumer<AuthProvider>(
          builder: (context, authProvider, child) {
            final user = authProvider.currentUser;
            return Text(
              user?.name.substring(0, 1).toUpperCase() ?? 'S',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            );
          },
        ),
      ),
      onSelected: _handleProfileMenuSelect,
      itemBuilder: (BuildContext context) => [
        const PopupMenuItem<String>(
          value: 'profile',
          child: Row(
            children: [
              Icon(Icons.person, color: AppColors.textDark),
              SizedBox(width: 8),
              Text('My Profile'),
            ],
          ),
        ),
        const PopupMenuItem<String>(
          value: 'reports',
          child: Row(
            children: [
              Icon(Icons.assessment, color: AppColors.textDark),
              SizedBox(width: 8),
              Text('Daily Reports'),
            ],
          ),
        ),
        const PopupMenuDivider(),
        const PopupMenuItem<String>(
          value: 'logout',
          child: Row(
            children: [
              Icon(Icons.logout, color: AppColors.error),
              SizedBox(width: 8),
              Text('Logout'),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNormalView() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildQuickStats(),
          const SizedBox(height: 24),
          _buildQRScannerSection(),
          const SizedBox(height: 24),
          _buildQuickActions(),
          const SizedBox(height: 24),
          _buildVisitorLogsSection(),
          const SizedBox(height: 24),
          _buildEmergencySection(),
        ],
      ),
    );
  }

  Widget _buildEmergencyView() {
    return Container(
      color: AppColors.error.withOpacity(0.05),
      child: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.emergency,
                    size: 100,
                    color: AppColors.error,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'EMERGENCY MODE ACTIVATED',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.error,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'All emergency protocols have been initiated.\nAuthorities have been notified.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 30),
                  _buildEmergencyCountdown(),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _deactivateEmergency,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.success,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'DEACTIVATE EMERGENCY',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.2,
      ),
      itemCount: _quickStats.length,
      itemBuilder: (context, index) {
        final stat = _quickStats[index];
        return StatCard(
          title: stat['title'] as String,
          value: stat['value'] as String,
          icon: stat['icon'] as IconData,
          color: stat['color'] as Color,
          onTap: () => _handleStatTap(stat['title'] as String),
        );
      },
    );
  }

  Widget _buildQRScannerSection() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.qr_code_scanner,
              size: 70,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Visitor QR Scanner',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Scan visitor QR codes to verify entry and manage access',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textLight,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _openQRScanner,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Scan QR Code'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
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
                onPressed: _showManualEntry,
                icon: const Icon(Icons.keyboard),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.surface,
                  foregroundColor: AppColors.textDark,
                  padding: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: AppColors.textLight.withOpacity(0.3)),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {
        'title': 'Check In',
        'icon': Icons.login,
        'color': AppColors.success,
        'onTap': _handleCheckIn,
      },
      {
        'title': 'Check Out',
        'icon': Icons.logout,
        'color': AppColors.warning,
        'onTap': _handleCheckOut,
      },
      {
        'title': 'Add Visitor',
        'icon': Icons.person_add,
        'color': AppColors.primary,
        'onTap': _handleAddVisitor,
      },
      {
        'title': 'Reports',
        'icon': Icons.assessment,
        'color': AppColors.info,
        'onTap': _handleReports,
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
          itemCount: actions.length,
          itemBuilder: (context, index) {
            final action = actions[index];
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

  Widget _buildVisitorLogsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Today's Visitor Logs",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            TextButton(
              onPressed: _viewAllVisitors,
              child: const Row(
                children: [
                  Text(
                    'View All',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 12,
                    color: AppColors.primary,
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _todayVisitors.length,
            separatorBuilder: (context, index) => Divider(
              height: 1,
              color: AppColors.textLight.withOpacity(0.1),
            ),
            itemBuilder: (context, index) {
              final visitor = _todayVisitors[index];
              return ListTile(
                onTap: () => _showVisitorDetails(visitor),
                leading: CircleAvatar(
                  backgroundColor: visitor.color.withOpacity(0.1),
                  child: Text(
                    visitor.name.substring(0, 1),
                    style: TextStyle(
                      color: visitor.color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(
                  visitor.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${visitor.purpose} • Unit ${visitor.unit}'),
                    Text(
                      visitor.time,
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: visitor.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        visitor.status,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: visitor.color,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      _getVisitorTypeIcon(visitor.visitorType),
                      size: 16,
                      color: AppColors.textLight,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildEmergencySection() {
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
            size: 60,
            color: AppColors.error,
          ),
          const SizedBox(height: 16),
          const Text(
            'Emergency Alert System',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.error,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Press this button only in case of genuine emergency. This will alert all security personnel and emergency services.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textLight,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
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

  Widget _buildQuickActionsFAB() {
    return FloatingActionButton(
      onPressed: _showQuickActions,
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Icon(Icons.bolt, size: 28),
    );
  }

  Widget _buildEmergencyCountdown() {
    return TweenAnimationBuilder<Duration>(
      duration: const Duration(minutes: 5),
      tween: Tween(begin: const Duration(minutes: 5), end: Duration.zero),
      builder: (BuildContext context, Duration value, Widget? child) {
        final minutes = value.inMinutes;
        final seconds = value.inSeconds % 60;
        return Column(
          children: [
            Text(
              'Next status update in:',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textLight,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$minutes:${seconds.toString().padLeft(2, '0')}',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.error,
              ),
            ),
          ],
        );
      },
    );
  }

  // Helper Methods
  IconData _getVisitorTypeIcon(String type) {
    switch (type) {
      case 'Delivery':
        return Icons.local_shipping;
      case 'Guest':
        return Icons.people;
      case 'Service':
        return Icons.build;
      case 'Business':
        return Icons.business_center;
      default:
        return Icons.person;
    }
  }

  // Event Handlers
  void _handleProfileMenuSelect(String value) {
    switch (value) {
      case 'profile':
        Navigator.pushNamed(context, '/security-profile');
        break;
      case 'reports':
        Navigator.pushNamed(context, '/security-reports');
        break;
      case 'logout':
        _handleLogout();
        break;
    }
  }

  void _handleLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AuthProvider>().logout();
              Navigator.pushNamedAndRemoveUntil(
                context, 
                '/', 
                (route) => false,
              );
            },
            child: const Text(
              'Logout',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  void _handleNotifications() {
    Navigator.pushNamed(context, '/security-notifications');
  }

  void _handleStatTap(String title) {
    // Handle stat card taps
    switch (title) {
      case 'Total Visitors':
        _viewAllVisitors();
        break;
      case 'Pending':
        _showPendingVisitors();
        break;
      case 'Today':
        _showTodaysVisitors();
        break;
      case 'Emergency':
        _showEmergencyHistory();
        break;
    }
  }

  void _openQRScanner() {
    Navigator.pushNamed(context, '/qr-scanner');
  }

  void _showManualEntry() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: const ManualVisitorEntry(),
      ),
    );
  }

  void _activateEmergency() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Activate Emergency?'),
        content: const Text('This will trigger emergency protocols and notify all authorities. Only use in genuine emergencies.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _isEmergencyMode = true;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Emergency mode activated!'),
                  backgroundColor: AppColors.error,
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
    setState(() {
      _isEmergencyMode = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Emergency mode deactivated'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _testEmergencySystem() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Emergency system test initiated'),
        backgroundColor: AppColors.info,
      ),
    );
  }

  void _showVisitorDetails(Visitor visitor) {
    showDialog(
      context: context,
      builder: (context) => VisitorDetailsDialog(visitor: visitor),
    );
  }

  void _showQuickActions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textLight.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              children: [
                _buildQuickActionItem('Patrol', Icons.directions_walk),
                _buildQuickActionItem('Incidents', Icons.report),
                _buildQuickActionItem('Cameras', Icons.videocam),
                _buildQuickActionItem('Gates', Icons.fence),
                _buildQuickActionItem('Alarms', Icons.alarm),
                _buildQuickActionItem('Backup', Icons.backup),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionItem(String title, IconData icon) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: AppColors.primary,
            size: 24,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.textDark,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // Placeholder methods for other actions
  void _handleCheckIn() => _showComingSoon('Check In');
  void _handleCheckOut() => _showComingSoon('Check Out');
  void _handleAddVisitor() => _showComingSoon('Add Visitor');
  void _handleReports() => _showComingSoon('Reports');
  void _viewAllVisitors() => _showComingSoon('All Visitors');
  void _showPendingVisitors() => _showComingSoon('Pending Visitors');
  void _showTodaysVisitors() => _showComingSoon("Today's Visitors");
  void _showEmergencyHistory() => _showComingSoon('Emergency History');

  void _showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature feature coming soon!'),
        backgroundColor: AppColors.info,
      ),
    );
  }
}

// Additional Widgets
class ManualVisitorEntry extends StatelessWidget {
  const ManualVisitorEntry({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            'Manual Visitor Entry',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 20),
          // Add form fields for manual entry
          Text('Manual entry form would go here...'),
        ],
      ),
    );
  }
}

class VisitorDetailsDialog extends StatelessWidget {
  final Visitor visitor;

  const VisitorDetailsDialog({super.key, required this.visitor});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Visitor Details - ${visitor.name}'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Purpose: ${visitor.purpose}'),
          Text('Unit: ${visitor.unit}'),
          Text('Time: ${visitor.time}'),
          Text('Status: ${visitor.status}'),
          Text('Type: ${visitor.visitorType}'),
          if (visitor.phone != null) Text('Phone: ${visitor.phone}'),
          if (visitor.idNumber != null) Text('ID: ${visitor.idNumber}'),
          if (visitor.vehicleNumber != null) Text('Vehicle: ${visitor.vehicleNumber}'),
          if (visitor.company != null) Text('Company: ${visitor.company}'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }
}