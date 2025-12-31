import 'package:flutter/material.dart';
import 'package:hr_payroll_mobile/profile_state.dart';
import 'dart:io';
import 'app_colors.dart';
import 'profile_page.dart';
import 'notificationpage.dart';
import 'benefits_page.dart';
import 'payslip_page.dart';

class EmployeeDashboard extends StatefulWidget {
  const EmployeeDashboard({super.key});

  @override
  State<EmployeeDashboard> createState() => _EmployeeDashboardState();
}

class _EmployeeDashboardState extends State<EmployeeDashboard> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  DateTime _selectedDate = DateTime(2025, 11, 1); // Default to Nov 2025 as per original design

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: AppColors.background,
      drawer: _buildDrawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        GestureDetector(
                          onTap: () {
                            _scaffoldKey.currentState?.openDrawer();
                          },
                          child: const Icon(Icons.menu, color: AppColors.textPrimary, size: 28),
                        ),
                        ValueListenableBuilder<String?>(
                          valueListenable: ProfileState().profileImagePath,
                          builder: (context, imagePath, child) {
                            return CircleAvatar(
                              radius: 20,
                              backgroundColor: AppColors.primary,
                              backgroundImage: imagePath != null ? FileImage(File(imagePath)) : null,
                              child: imagePath == null
                                  ? ValueListenableBuilder<String>(
                                      valueListenable: ProfileState().fullName,
                                      builder: (context, name, _) {
                                        return Text(
                                         name.isNotEmpty ? name[0] : '?',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        );
                                      },
                                    )
                                  : null,
                            );
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    ValueListenableBuilder<String>(
                      valueListenable: ProfileState().fullName,
                      builder: (context, name, child) {
                        return Text(
                          'Hi, ${name.split(' ')[0]}',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Have a great day at work!',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Quick Stats Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Expanded(
                      child: _buildStatCard(
                        'Attendance',
                        '85%',
                        Icons.calendar_today,
                        AppColors.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildStatCard(
                        'Hours',
                        '160h',
                        Icons.access_time,
                        Colors.orange,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildStatCard(
                        'Leave',
                        '5 days',
                        Icons.beach_access,
                        Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Attendance Calendar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Attendance Calendar',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          Row(
                            children: [
                              // Month Dropdown
                              DropdownButton<int>(
                                value: _selectedDate.month,
                                underline: const SizedBox(),
                                icon: const Icon(Icons.arrow_drop_down, color: AppColors.textPrimary),
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                                onChanged: (int? newValue) {
                                  if (newValue != null) {
                                    setState(() {
                                      _selectedDate = DateTime(_selectedDate.year, newValue, 1);
                                    });
                                  }
                                },
                                items: List.generate(12, (index) {
                                  final monthIndex = index + 1;
                                  final monthName = [
                                    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
                                    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
                                  ][index];
                                  return DropdownMenuItem<int>(
                                    value: monthIndex,
                                    child: Text(monthName),
                                  );
                                }),
                              ),
                              const SizedBox(width: 8),
                              // Year Dropdown
                              DropdownButton<int>(
                                value: _selectedDate.year,
                                underline: const SizedBox(),
                                icon: const Icon(Icons.arrow_drop_down, color: AppColors.textPrimary),
                                style: const TextStyle(
                                  color: AppColors.textSecondary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                                onChanged: (int? newValue) {
                                  if (newValue != null) {
                                    setState(() {
                                      _selectedDate = DateTime(newValue, _selectedDate.month, 1);
                                    });
                                  }
                                },
                                items: List.generate(11, (index) { // 2020 - 2030
                                  final year = 2020 + index;
                                  return DropdownMenuItem<int>(
                                    value: year,
                                    child: Text(year.toString()),
                                  );
                                }),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _buildCalendar(),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // Drawer Widget
  Widget _buildDrawer() {
    return Drawer(
      child: Container(
        color: AppColors.background,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Drawer Header
            Container(
              padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
              decoration: const BoxDecoration(
                color: AppColors.primary,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder<String?>(
                    valueListenable: ProfileState().profileImagePath,
                    builder: (context, imagePath, child) {
                      return CircleAvatar(
                        radius: 35,
                        backgroundColor: Colors.white,
                        backgroundImage: imagePath != null ? FileImage(File(imagePath)) : null,
                        child: imagePath == null
                            ? ValueListenableBuilder<String>(
                                valueListenable: ProfileState().fullName,
                                builder: (context, name, _) {
                                  return Text(
                                    name.isNotEmpty ? name[0] : '?',
                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 28,
                                    ),
                                  );
                                },
                              )
                            : null,
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  ValueListenableBuilder<String>(
                    valueListenable: ProfileState().fullName,
                    builder: (context, name, child) {
                      return Text(
                        name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Software Engineer',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            // Profile Section
            _buildDrawerSection(
              'Profile',
              Icons.person_outline,
              () {
                Navigator.pop(context); // Close drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProfilePage(),
                  ),
                );
              },
            ),

            // Notifications Section
            _buildDrawerSection(
              'Notifications',
              Icons.notifications_none,
              () {
                Navigator.pop(context); // Close drawer first
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NotificationPage(),
                  ),
                );
              },
              badge: '3', // Number of notifications
            ),

            // Benefits Section
            _buildDrawerSection(
              'Benefits',
              Icons.card_giftcard_outlined,
              () {
                Navigator.pop(context); // Close drawer first
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const BenefitsPage(),
                  ),
                );
              },
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Divider(),
            ),

            // Recent Activities Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Text(
                'Recent Activities',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            _buildActivityItem(
              'Check In',
              '09:00 AM',
              'Today',
              Icons.login,
              AppColors.primary,
            ),
            _buildActivityItem(
              'Check Out',
              '05:30 PM',
              'Yesterday',
              Icons.logout,
              Colors.orange,
            ),
            _buildActivityItem(
              'Leave Request',
              'Approved',
              '2 days ago',
              Icons.check_circle,
              Colors.green,
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Divider(),
            ),

            // Quick Actions Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                     _buildActionButton(
                      'Request Leave',
                      Icons.event_busy,
                      AppColors.primary,
                      () {
                         // TODO: Implement Request Leave
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildActionButton(
                      'View Payslip',
                      Icons.receipt_long,
                      Colors.orange,
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PayslipPage(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Drawer Section Item
  Widget _buildDrawerSection(String title, IconData icon, VoidCallback onTap, {String? badge}) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary, size: 26),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),
      ),
      trailing: badge != null
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                badge,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          : const Icon(Icons.chevron_right, color: AppColors.textSecondary),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendar() {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    
    // Calculate calendar days
    final firstDayOfMonth = DateTime(_selectedDate.year, _selectedDate.month, 1);
    final lastDayOfMonth = DateTime(_selectedDate.year, _selectedDate.month + 1, 0);
    final daysInMonth = lastDayOfMonth.day;
    final startingWeekday = firstDayOfMonth.weekday; // 1 (Mon) - 7 (Sun)
    
    // Total cells needed = padding days + days in month
    // Padding days = startingWeekday - 1 (e.g., if starts on Tue(2), need 1 padding)
    final paddingDays = startingWeekday - 1;
    final totalCells = paddingDays + daysInMonth;

    return Column(
      children: [
        // Day headers
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: days.map((day) => SizedBox(
            width: 35,
            child: Text(
              day,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          )).toList(),
        ),
        const SizedBox(height: 12),
        // Calendar grid
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: List.generate(totalCells, (index) {
            if (index < paddingDays) {
              return const SizedBox(width: 35, height: 35);
            }
            
            final day = index - paddingDays + 1;
            
            // Mock attendance logic (randomize slightly based on month/day)
            final isWeekend = (index % 7 == 5) || (index % 7 == 6); // Sat or Sun
            final isHoliday = day == 15; // Mock holiday
            final isAbsent = (day + _selectedDate.month) % 13 == 0; // Pseudo random absent

            Color backgroundColor;
            Color textColor;
            Border? border;

            if (isWeekend) {
               backgroundColor = Colors.grey[50]!;
               textColor = Colors.grey[400]!;
            } else if (isAbsent) {
               backgroundColor = Colors.red.withOpacity(0.1);
               textColor = Colors.red;
            } else if (isHoliday) {
               backgroundColor = Colors.orange.withOpacity(0.1);
               textColor = Colors.orange;
            } else {
               // Normal Present
               backgroundColor = AppColors.primary.withOpacity(0.1);
               textColor = AppColors.primary;
            }

            // Highlight "Today" only if selected month/year matches current real date
            final now = DateTime.now();
            final isToday = day == now.day && 
                          _selectedDate.month == now.month && 
                          _selectedDate.year == now.year;
            
            if (isToday) {
              backgroundColor = AppColors.primary;
              textColor = Colors.white;
            }

            return Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(8),
                border: border,
              ),
              child: Center(
                child: Text(
                  '$day',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                    color: textColor,
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildActivityItem(String title, String subtitle, String time, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(String label, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
