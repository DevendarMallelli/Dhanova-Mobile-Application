import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/resident_model.dart';
import '../providers/resident_provider.dart';
import '../providers/auth_provider.dart';
import '../utils/app_colors.dart';
import 'registration_screen.dart'; // Import the registration screen

class ResidentsScreen extends StatefulWidget {
  const ResidentsScreen({super.key});

  @override
  State<ResidentsScreen> createState() => _ResidentsScreenState();
}

class _ResidentsScreenState extends State<ResidentsScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch residents when the screen is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = context.read<AuthProvider>();
      final currentUser = authProvider.currentUser;
      final authToken = authProvider.authToken;
      final userRole = currentUser?.role.toString().split('.').last ?? 'admin';
      final email = currentUser?.email;
      final fullname = currentUser?.name;
      
      context.read<ResidentProvider>().fetchAllResidents(
        authToken: authToken,
        userRole: userRole,
        email: email,
        fullname: fullname,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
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
          'Residents',
          style: TextStyle(
            color: AppColors.textDark,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const RegistrationScreen(),
                ),
              );
            },
            icon: const Icon(Icons.add, color: AppColors.primary),
          ),
        ],
      ),
      body: Consumer<ResidentProvider>(
        builder: (context, residentProvider, child) {
          // Show loading indicator
          if (residentProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          // Show error message if any
          if (residentProvider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: AppColors.textLight,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    residentProvider.errorMessage!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppColors.textLight),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      final authProvider = context.read<AuthProvider>();
                      final currentUser = authProvider.currentUser;
                      final authToken = authProvider.authToken;
                      final userRole = currentUser?.role.toString().split('.').last ?? 'admin';
                      final email = currentUser?.email;
                      final fullname = currentUser?.name;
                      
                      residentProvider.fetchAllResidents(
                        authToken: authToken,
                        userRole: userRole,
                        email: email,
                        fullname: fullname,
                      );
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          // Show empty state
          if (residentProvider.residents.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.people_outline,
                    size: 64,
                    color: AppColors.textLight,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No residents found',
                    style: TextStyle(color: AppColors.textLight),
                  ),
                ],
              ),
            );
          }

          // Display list of residents
          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: residentProvider.residents.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final resident = residentProvider.residents[index];
              return ResidentCard(resident: resident);
            },
          );
        },
      ),
    );
  }
}

class ResidentCard extends StatelessWidget {
  final ResidentModel resident;

  const ResidentCard({
    super.key,
    required this.resident,
  });

  Color _getStatusColor() {
    switch (resident.status) {
      case ResidentStatus.verified:
        return Colors.green;
      case ResidentStatus.active:
        return Colors.green;
      case ResidentStatus.pending:
        return Colors.orange;
      case ResidentStatus.rejected:
        return Colors.red;
      case ResidentStatus.inactive:
        return Colors.grey;
    }
  }

  String _getStatusDisplayName() {
    return resident.statusDisplayName;
  }

  String _getName() {
    return resident.fullName;
  }

  String _getPhone() {
    return resident.phone;
  }

  String _getEmail() {
    return resident.email;
  }

  String _getFlatNumber() {
    return resident.flatNumber;
  }

  bool _isVerified() {
    return resident.status == ResidentStatus.verified;
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor();
    final name = _getName();
    final nameInitial = name.isNotEmpty ? name.substring(0, 1).toUpperCase() : '?';

    return Card(
      elevation: 2,
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Name with Avatar
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppColors.primary.withOpacity(0.1),
                  child: Text(
                    nameInitial,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                      Text(
                        'Unit ${_getFlatNumber()}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textLight,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Phone
            Row(
              children: [
                const Icon(Icons.phone, color: Colors.green, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _getPhone(),
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Email
            Row(
              children: [
                const Icon(Icons.email_outlined, size: 18, color: AppColors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _getEmail(),
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textDark,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),

            const Divider(height: 24),

            // Status Row with Switch
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Text(
                      'Status: ',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: AppColors.textDark,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _getStatusDisplayName(),
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                Switch(
                  value: _isVerified(),
                  onChanged: (value) {
                    // TODO: Handle status toggle
                  },
                  activeColor: statusColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
