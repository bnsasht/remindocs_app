import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:remindocs_app/constants/app_colors.dart';
import 'package:remindocs_app/models/reminder_model.dart';

class HomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final String userName = 'Binisha';

  final List<ReminderModel> reminders = [
    ReminderModel(
      day: '18',
      month: 'OCT',
      title: 'Electricity bill',
      subtitle: 'NEA · NPR 750.75 · in 3 days',
    ),
    ReminderModel(
      day: '21',
      month: 'OCT',
      title: 'Home insurance renewal',
      subtitle: 'Evergreen Insurance · in 6 days',
    ),
    ReminderModel(
      day: '24',
      month: 'OCT',
      title: 'Internet bill',
      subtitle: 'FiberConnect · NPR 1250 · in 9 days',
    ),
  ];

  Widget _reminderTile(ReminderModel reminder) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.dateChipBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  reminder.day,
                  style: const TextStyle(
                    fontFamily: 'Manrope ExtraBold',
                    fontSize: 16,
                    color: AppColors.dateChipText,
                  ),
                ),
                Text(
                  reminder.month,
                  style: const TextStyle(
                    fontFamily: 'Inter SemiBold',
                    fontSize: 9,
                    color: AppColors.dateChipText,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  reminder.title,
                  style: const TextStyle(
                    fontFamily: 'Inter SemiBold',
                    fontSize: 15,
                    color: AppColors.darkNavy,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  reminder.subtitle,
                  style: const TextStyle(
                    fontFamily: 'Inter Regular',
                    fontSize: 12,
                    color: AppColors.greyText,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.greyText),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // top bar
              Row(
                children: [
                  Image.asset('assets/images/logo.png', width: 32),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Remindocs',
                      style: TextStyle(
                        fontFamily: 'Manrope Bold',
                        fontSize: 20,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                  ),
                  Container(
                    width: 38,
                    height: 38,
                    decoration: const BoxDecoration(
                      color: AppColors.background,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.notifications_none,
                      color: AppColors.primaryBlue,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Container(
                    width: 38,
                    height: 38,
                    decoration: const BoxDecoration(
                      color: AppColors.background,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        'BS',
                        style: TextStyle(
                          fontFamily: 'Inter SemiBold',
                          fontSize: 12,
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // date and greeting
              const Text(
                'THURSDAY, OCTOBER 15, 2026',
                style: TextStyle(
                  fontFamily: 'Inter SemiBold',
                  fontSize: 11,
                  letterSpacing: 0.6,
                  color: AppColors.greyText,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'A little peace of\nmind, $userName.',
                style: const TextStyle(
                  fontFamily: 'Manrope ExtraBold',
                  fontSize: 28,
                  height: 1.2,
                  color: AppColors.darkNavy,
                ),
              ),
              const SizedBox(height: 20),

              // summary card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Center(
                        child: Text(
                          '6',
                          style: TextStyle(
                            fontFamily: 'Manrope ExtraBold',
                            fontSize: 26,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Reminders this month',
                          style: TextStyle(
                            fontFamily: 'Inter SemiBold',
                            fontSize: 15,
                            color: AppColors.darkNavy,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          '2 need your attention this week',
                          style: TextStyle(
                            fontFamily: 'Inter Regular',
                            fontSize: 12,
                            color: AppColors.greyText,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // two buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        minimumSize: const Size(0, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text(
                        'Add reminder',
                        style: TextStyle(
                          fontFamily: 'Inter SemiBold',
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.darkNavy,
                        minimumSize: const Size(0, 48),
                        side: const BorderSide(color: AppColors.fieldBorder),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.upload_outlined, size: 18),
                      label: const Text(
                        'Upload document',
                        style: TextStyle(
                          fontFamily: 'Inter SemiBold',
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // coming up next
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Coming up next',
                    style: TextStyle(
                      fontFamily: 'Manrope Bold',
                      fontSize: 18,
                      color: AppColors.darkNavy,
                    ),
                  ),
                  Text(
                    'View all',
                    style: TextStyle(
                      fontFamily: 'Inter SemiBold',
                      fontSize: 13,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              for (final reminder in reminders) ...[
                _reminderTile(reminder),
                const Divider(height: 1, color: AppColors.fieldBorder),
              ],
              const SizedBox(height: 20),

              // utilities card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.power_outlined,
                            color: AppColors.primaryBlue,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Utilities',
                                style: TextStyle(
                                  fontFamily: 'Inter SemiBold',
                                  fontSize: 15,
                                  color: AppColors.darkNavy,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                '2 bills to pay this month',
                                style: TextStyle(
                                  fontFamily: 'Inter Regular',
                                  fontSize: 12,
                                  color: AppColors.greyText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right,
                          color: AppColors.primaryBlue,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _chip('Electricity'),
                        const SizedBox(width: 8),
                        _chip('Internet'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: 'Inter SemiBold',
          fontSize: 11,
          color: AppColors.primaryBlue,
        ),
      ),
    );
  }
}