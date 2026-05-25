import 'package:flutter/material.dart';
import '../models/pet_model.dart';
import '../theme/app_theme.dart';
import '../widgets/quick_action_button.dart';
import '../widgets/daily_report_banner.dart';
import '../widgets/pet_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<PetModel> _pets = [
    PetModel(
      name: 'Cello',
      age: '1 Tahun',
      imagePath: 'assets/images/dog.png', // replace with your asset
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // ── Top Bar ──────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Bell icon
                  Stack(
                    children: [
                      const Icon(Icons.notifications_outlined, size: 28),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Location
                  Row(
                    children: const [
                      Icon(Icons.location_on, size: 18, color: AppColors.textDark),
                      SizedBox(width: 4),
                      Text(
                        'Kota Bogor, Indonesia',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),

                  // Logout icon
                  const Icon(Icons.logout, size: 26),
                ],
              ),

              const SizedBox(height: 28),

              // ── Greeting ─────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Halo, Naresa!',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textDark,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Ayo Titipkan dan Rawat Peliharaan Anda!',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.textGrey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  // Avatar
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: const Color(0xFFEEE0FF),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/avatar.png',
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.person,
                          size: 28,
                          color: Colors.purple,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // ── Quick Actions ─────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  QuickActionButton(
                    icon: Icons.star_border_rounded,
                    label: 'Titip',
                    backgroundColor: AppColors.iconBlueBg,
                  ),
                  QuickActionButton(
                    icon: Icons.favorite_border_rounded,
                    label: 'Info',
                    backgroundColor: AppColors.iconOrangeBg,
                  ),
                  QuickActionButton(
                    icon: Icons.chat_bubble_outline_rounded,
                    label: 'Chat',
                    backgroundColor: AppColors.iconPinkBg,
                  ),
                  QuickActionButton(
                    icon: Icons.sync_rounded,
                    label: 'Riwayat',
                    backgroundColor: AppColors.iconYellowBg,
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // ── Daily Report Banner ───────────────────────────
              const DailyReportBanner(),

              const SizedBox(height: 32),

              // ── Peliharaan Ku ─────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Peliharaan Ku',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.add, color: Colors.white, size: 24),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ── Pet Cards horizontal list ─────────────────────
              SizedBox(
                height: 230,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _pets.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (context, index) => PetCard(pet: _pets[index]),
                ),
              ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
