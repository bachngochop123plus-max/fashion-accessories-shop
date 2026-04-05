import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/base_screen.dart';

class _StoreLocation {
  final String name;
  final String address;
  final String phone;
  final String hours;
  final double lat;
  final double lng;

  const _StoreLocation({
    required this.name,
    required this.address,
    required this.phone,
    required this.hours,
    required this.lat,
    required this.lng,
  });
}

class StoreLocatorPage extends StatefulWidget {
  const StoreLocatorPage({super.key});

  @override
  State<StoreLocatorPage> createState() => _StoreLocatorPageState();
}

class _StoreLocatorPageState extends State<StoreLocatorPage> {
  static const List<_StoreLocation> _stores = [
    _StoreLocation(
      name: 'Fashion Shop - Quận 1',
      address: '123 Nguyễn Huệ, Quận 1, TP.HCM',
      phone: '028 1234 5678',
      hours: 'T2-CN: 9:00 - 22:00',
      lat: 10.7769,
      lng: 106.7009,
    ),
    _StoreLocation(
      name: 'Fashion Shop - Quận 3',
      address: '456 Võ Văn Tần, Quận 3, TP.HCM',
      phone: '028 2345 6789',
      hours: 'T2-CN: 9:00 - 21:30',
      lat: 10.7750,
      lng: 106.6880,
    ),
    _StoreLocation(
      name: 'Fashion Shop - Quận 7',
      address: '789 Nguyễn Thị Thập, Quận 7, TP.HCM',
      phone: '028 3456 7890',
      hours: 'T2-CN: 9:30 - 22:00',
      lat: 10.7344,
      lng: 106.7197,
    ),
    _StoreLocation(
      name: 'Fashion Shop - Hà Nội',
      address: '321 Hàng Bài, Hoàn Kiếm, Hà Nội',
      phone: '024 4567 8901',
      hours: 'T2-CN: 9:00 - 21:00',
      lat: 21.0245,
      lng: 105.8412,
    ),
    _StoreLocation(
      name: 'Fashion Shop - Đà Nẵng',
      address: '654 Trần Phú, Hải Châu, Đà Nẵng',
      phone: '0236 5678 901',
      hours: 'T2-CN: 9:00 - 21:00',
      lat: 16.0678,
      lng: 108.2208,
    ),
  ];

  int? _selectedStoreIndex;

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      title: 'Tìm cửa hàng 📍',
      body: Column(
        children: [
          _buildMapPlaceholder(),
          Expanded(child: _buildStoreList()),
        ],
      ),
    );
  }

  Widget _buildMapPlaceholder() {
    return Container(
      height: 200,
      width: double.infinity,
      color: const Color(0xFFE8F4F8),
      child: Stack(
        children: [
          // Map placeholder with grid lines to simulate a map
          CustomPaint(
            size: const Size(double.infinity, 200),
            painter: _MapGridPainter(),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.map_outlined,
                  size: 48,
                  color: Color(0xFF4A90A4),
                ),
                const SizedBox(height: 8),
                Text(
                  'Bản đồ cửa hàng',
                  style: AppTextStyles.titleMedium.copyWith(
                    color: const Color(0xFF4A90A4),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Tích hợp Google Maps',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          // Store pins
          ...List.generate(
            _stores.length,
            (i) => Positioned(
              left: 40.0 + i * 60,
              top: 60.0 + (i % 2) * 40,
              child: GestureDetector(
                onTap: () => setState(() => _selectedStoreIndex = i),
                child: Icon(
                  Icons.location_pin,
                  color: _selectedStoreIndex == i
                      ? AppColors.accent
                      : AppColors.primary,
                  size: 28,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoreList() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _stores.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) => _StoreCard(
        store: _stores[i],
        isSelected: _selectedStoreIndex == i,
        onTap: () => setState(() => _selectedStoreIndex = i),
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB8D4E0)
      ..strokeWidth = 0.5;

    const spacing = 30.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_MapGridPainter oldDelegate) => false;
}

class _StoreCard extends StatelessWidget {
  const _StoreCard({
    required this.store,
    required this.isSelected,
    required this.onTap,
  });

  final _StoreLocation store;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? AppColors.primary.withOpacity(0.15)
                  : AppColors.cardShadow,
              blurRadius: isSelected ? 12 : 8,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.store_rounded,
                    size: 20,
                    color: isSelected ? AppColors.white : AppColors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    store.name,
                    style: AppTextStyles.titleLarge,
                  ),
                ),
                if (isSelected)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.success.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Đã chọn',
                      style: AppTextStyles.labelSmall.copyWith(
                        color: AppColors.success,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            _buildInfoRow(Icons.location_on_outlined, store.address),
            const SizedBox(height: 6),
            _buildInfoRow(Icons.phone_outlined, store.phone),
            const SizedBox(height: 6),
            _buildInfoRow(Icons.access_time_outlined, store.hours),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.bodySmall,
          ),
        ),
      ],
    );
  }
}
