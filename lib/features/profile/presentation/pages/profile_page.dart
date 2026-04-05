import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/base_screen.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      showAppBar: false,
      body: CustomScrollView(
        slivers: [
          _buildSliverHeader(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildStatsRow(),
                  const SizedBox(height: 20),
                  _buildMenuSection(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverHeader() {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      backgroundColor: AppColors.primary,
      surfaceTintColor: Colors.transparent,
      title: Text(
        'Hồ sơ của tôi',
        style: AppTextStyles.headlineSmall.copyWith(color: AppColors.white),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primary, AppColors.primaryDark],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                CircleAvatar(
                  radius: 44,
                  backgroundColor: AppColors.white.withOpacity(0.2),
                  child: const Icon(
                    Icons.person_rounded,
                    size: 50,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Khách hàng',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'guest@fashion.com',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        Expanded(child: _StatCard(label: 'Đơn hàng', value: '0')),
        const SizedBox(width: 12),
        Expanded(child: _StatCard(label: 'Yêu thích', value: '0')),
        const SizedBox(width: 12),
        Expanded(child: _StatCard(label: 'Đánh giá', value: '0')),
      ],
    );
  }

  Widget _buildMenuSection(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: AppColors.cardShadow, blurRadius: 8),
        ],
      ),
      child: Column(
        children: [
          _MenuItem(
            icon: Icons.person_outline_rounded,
            label: 'Thông tin cá nhân',
            onTap: () {},
          ),
          _divider(),
          _MenuItem(
            icon: Icons.location_on_outlined,
            label: 'Địa chỉ giao hàng',
            onTap: () {},
          ),
          _divider(),
          _MenuItem(
            icon: Icons.receipt_long_outlined,
            label: 'Lịch sử đơn hàng',
            onTap: () {},
          ),
          _divider(),
          _MenuItem(
            icon: Icons.notifications_outlined,
            label: 'Thông báo',
            onTap: () {},
          ),
          _divider(),
          _MenuItem(
            icon: Icons.help_outline_rounded,
            label: 'Hỗ trợ & Trợ giúp',
            onTap: () {},
          ),
          _divider(),
          _MenuItem(
            icon: Icons.info_outline_rounded,
            label: 'Về ứng dụng',
            onTap: () => _showAboutDialog(context),
          ),
          _divider(),
          _MenuItem(
            icon: Icons.logout_rounded,
            label: 'Đăng xuất',
            onTap: () {},
            color: AppColors.error,
          ),
        ],
      ),
    );
  }

  Widget _divider() => const Divider(
        height: 1,
        color: AppColors.divider,
        indent: 56,
      );

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'Fashion Accessories Shop',
      applicationVersion: '1.0.0',
      applicationLegalese: '© 2026 Fashion Shop. All rights reserved.',
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: AppColors.cardShadow, blurRadius: 8),
        ],
      ),
      child: Column(
        children: [
          Text(value, style: AppTextStyles.headlineMedium),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.textPrimary;
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: c, size: 22),
      title: Text(
        label,
        style: AppTextStyles.bodyMedium.copyWith(color: c),
      ),
      trailing: Icon(
        Icons.chevron_right_rounded,
        color: AppColors.textHint,
        size: 20,
      ),
    );
  }
}
