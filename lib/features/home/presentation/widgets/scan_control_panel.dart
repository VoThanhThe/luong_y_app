import 'package:flutter/material.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../shared/widgets/app_text.dart';

/// Bảng điều khiển dưới màn quét: thu phóng, thư viện ảnh, đèn flash, đổi camera.
/// Callback `null` thì nút tương ứng mờ đi và không bấm được.
class ScanControlPanel extends StatelessWidget {
  const ScanControlPanel({
    super.key,
    required this.zoom,
    required this.minZoom,
    required this.maxZoom,
    required this.onZoomChanged,
    required this.isFlashOn,
    required this.onFlashTap,
    required this.onSwitchCameraTap,
    required this.onGalleryTap,
  });

  static const _zoomStep = 0.5;

  final double zoom;
  final double minZoom;
  final double maxZoom;
  final ValueChanged<double>? onZoomChanged;
  final bool isFlashOn;
  final VoidCallback? onFlashTap;
  final VoidCallback? onSwitchCameraTap;
  final VoidCallback? onGalleryTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildZoomRow(context),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAction(
                    icon: Icons.photo_library_outlined,
                    label: l10n.scanGallery,
                    onTap: onGalleryTap,
                  ),
                  _buildAction(
                    icon: isFlashOn ? Icons.flash_on : Icons.flash_off,
                    label: l10n.scanFlash,
                    onTap: onFlashTap,
                    isActive: isFlashOn,
                  ),
                  _buildAction(
                    icon: Icons.cameraswitch_outlined,
                    label: l10n.scanSwitchCamera,
                    onTap: onSwitchCameraTap,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildZoomRow(BuildContext context) {
    final l10n = context.l10n;
    final onChanged = onZoomChanged;
    return Row(
      children: [
        IconButton(
          tooltip: l10n.zoomOut,
          onPressed: onChanged == null || zoom <= minZoom
              ? null
              : () => onChanged(zoom - _zoomStep),
          icon: const Icon(Icons.remove),
          color: AppColors.primaryColor,
        ),
        Expanded(
          child: Slider(
            value: zoom,
            min: minZoom,
            max: maxZoom,
            onChanged: onChanged,
            activeColor: AppColors.primaryColor,
            inactiveColor: AppColors.primaryColor.withValues(alpha: 0.2),
          ),
        ),
        IconButton(
          tooltip: l10n.zoomIn,
          onPressed: onChanged == null || zoom >= maxZoom
              ? null
              : () => onChanged(zoom + _zoomStep),
          icon: const Icon(Icons.add),
          color: AppColors.primaryColor,
        ),
        SizedBox(
          width: 44,
          child: AppText(
            '${zoom.toStringAsFixed(1)}x',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.primaryDarkColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAction({
    required IconData icon,
    required String label,
    required VoidCallback? onTap,
    bool isActive = false,
  }) {
    return Expanded(
      child: Opacity(
        opacity: onTap == null ? 0.4 : 1,
        child: InkResponse(
          onTap: onTap,
          radius: 48,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isActive
                      ? AppColors.primaryColor
                      : AppColors.primaryColor.withValues(alpha: 0.1),
                ),
                child: Icon(
                  icon,
                  color: isActive
                      ? AppColors.whiteColor
                      : AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 6),
              AppText(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.blackColor, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
