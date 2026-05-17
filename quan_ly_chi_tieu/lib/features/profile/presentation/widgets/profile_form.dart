import 'package:flutter/material.dart';

import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/user_entity.dart';

/// Profile form with name, birth year, and password fields.
class ProfileForm extends StatelessWidget {
  final UserEntity user;
  final ValueChanged<String> onNameChanged;
  final ValueChanged<int> onBirthYearChanged;

  const ProfileForm({
    super.key,
    required this.user,
    required this.onNameChanged,
    required this.onBirthYearChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppTextField(
          label: AppStrings.fullName,
          controller: TextEditingController(text: user.name),
          onChanged: onNameChanged,
        ),
        const SizedBox(height: AppValues.spaceLG),
        AppTextField(
          label: AppStrings.birthYear,
          controller: TextEditingController(text: user.birthYear.toString()),
          keyboardType: TextInputType.number,
          onChanged: (val) {
            final year = int.tryParse(val);
            if (year != null) onBirthYearChanged(year);
          },
        ),
        const SizedBox(height: AppValues.spaceLG),
        AppTextField(
          label: AppStrings.password,
          controller: TextEditingController(text: 'password123'),
          obscureText: true,
          suffixIcon: const Icon(Icons.visibility_off_outlined),
        ),
      ],
    );
  }
}
