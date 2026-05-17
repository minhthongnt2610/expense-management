import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/user_entity.dart';

/// Profile header with avatar (supports NetworkImage from Firebase Storage),
/// name, email, and member since label. Tap avatar to upload.
class ProfileHeader extends StatelessWidget {
  final UserEntity user;
  final bool isUploadingAvatar;
  final ValueChanged<File>? onAvatarPicked;

  const ProfileHeader({
    super.key,
    required this.user,
    this.isUploadingAvatar = false,
    this.onAvatarPicked,
  });

  Future<void> _pickAvatar(BuildContext context) async {
    final picker = ImagePicker();
    final image = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 80,
    );
    if (image != null && onAvatarPicked != null) {
      onAvatarPicked!(File(image.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // ─── Avatar ──────────────────────────────────────────
        GestureDetector(
          onTap: () => _pickAvatar(context),
          child: Stack(
            children: [
              Container(
                width: AppValues.avatarSizeLG,
                height: AppValues.avatarSizeLG,
                decoration: BoxDecoration(
                  color: AppColors.primarySurface,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary, width: 3),
                  image: user.avatarUrl != null && user.avatarUrl!.isNotEmpty
                      ? DecorationImage(
                          image: NetworkImage(user.avatarUrl!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: user.avatarUrl == null || user.avatarUrl!.isEmpty
                    ? const Icon(
                        Icons.person,
                        size: AppValues.iconXXL,
                        color: AppColors.primaryDark,
                      )
                    : null,
              ),
              // Upload indicator
              if (isUploadingAvatar)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.4),
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation(Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              // Camera badge
              if (!isUploadingAvatar)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.background, width: 2),
                    ),
                    child: const Icon(
                      Icons.camera_alt,
                      size: 14,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppValues.spaceMD),

        // ─── Name ────────────────────────────────────────────
        Text(
          user.name,
          style: AppTextStyles.headlineSmall,
        ),
        const SizedBox(height: AppValues.spaceXXS),

        // ─── Email ───────────────────────────────────────────
        Text(
          user.email,
          style: AppTextStyles.bodySmall,
        ),
        const SizedBox(height: AppValues.spaceXXS),

        // ─── Member Since ────────────────────────────────────
        Text(
          '${AppStrings.memberSince} ${user.memberSince}',
          style: AppTextStyles.bodySmall.copyWith(
            letterSpacing: 0.5,
          ),
        ),
      ],
    );
  }
}
