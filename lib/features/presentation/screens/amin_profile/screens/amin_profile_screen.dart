import 'dart:async';

import 'package:digital_amin/app/app_scaffold.dart';
import 'package:digital_amin/core/l10n/l10n_context.dart';
import 'package:digital_amin/core/utils/digit_input_formatter.dart';
import 'package:digital_amin/core/utils/digit_style.dart';
import 'package:digital_amin/core/utils/number_parser.dart';
import 'package:digital_amin/shared/utils/app_snack_bar.dart';
import 'package:digital_amin/shared/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/amin_profile.dart';
import '../providers/amin_profile_provider.dart';
import '../widgets/amin_text_field.dart';

/// আমিনের নিজের তথ্য লেখার পাতা। এই তথ্য PDF রিপোর্টে ছাপা হয়।
class AminProfileScreen extends ConsumerStatefulWidget {
  const AminProfileScreen({super.key});

  @override
  ConsumerState<AminProfileScreen> createState() => _AminProfileScreenState();
}

class _AminProfileScreenState extends ConsumerState<AminProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final AminProfile _saved = ref.read(aminProfileProvider);

  late final _name = TextEditingController(text: _saved.name);
  late final _father = TextEditingController(text: _saved.fatherName);
  late final _mobile = TextEditingController(text: _saved.mobile.localized);
  late final _office = TextEditingController(text: _saved.officeName);
  late final _address = TextEditingController(text: _saved.address);
  late final _license = TextEditingController(text: _saved.licenseNumber);
  late final _authority = TextEditingController(text: _saved.licenseAuthority);

  @override
  void dispose() {
    _name.dispose();
    _father.dispose();
    _mobile.dispose();
    _office.dispose();
    _address.dispose();
    _license.dispose();
    _authority.dispose();
    super.dispose();
  }

  String? _required(String? value, String message) =>
      (value ?? '').trim().isEmpty ? message : null;

  /// মোবাইল লাগবে এবং ১১ অঙ্ক হতে হবে (যেমন ০১৭১২৩৪৫৬৭৮)।
  String? _validateMobile(String? value) {
    final digits = NumberParser.normalize((value ?? '').trim());
    if (digits.isEmpty) return context.l10n.aminMobileRequired;
    return RegExp(r'^01[0-9]{9}$').hasMatch(digits)
        ? null
        : context.l10n.aminMobileInvalid;
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final messenger = ScaffoldMessenger.of(context);
    final message = context.l10n.aminSaved;
    final navigator = Navigator.of(context);

    await ref
        .read(aminProfileProvider.notifier)
        .save(
          AminProfile(
            name: _name.text,
            fatherName: _father.text,
            mobile: NumberParser.normalize(_mobile.text.trim()),
            officeName: _office.text,
            address: _address.text,
            licenseNumber: _license.text,
            licenseAuthority: _authority.text,
          ),
        );

    AppSnackBar.showOn(messenger, message);
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const gap = SizedBox(height: 14);

    return AppScaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppBarWidget(
              title: l10n.aminProfileTitle,
              leadingIcon: Icons.arrow_back_ios_new_outlined,
              onLeadingPressed: () => Navigator.pop(context),
            ),
            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(l10n.aminProfileHint),
                    gap,
                    AminTextField(
                      controller: _name,
                      label: l10n.aminName,
                      isRequired: true,
                      validator: (value) =>
                          _required(value, l10n.aminNameRequired),
                    ),
                    gap,
                    AminTextField(
                      controller: _father,
                      label: l10n.aminFatherName,
                      isRequired: true,
                      validator: (value) =>
                          _required(value, l10n.aminFatherRequired),
                    ),
                    gap,
                    AminTextField(
                      controller: _mobile,
                      label: l10n.aminMobile,
                      isRequired: true,
                      keyboardType: TextInputType.phone,
                      inputFormatters: const [DigitInputFormatter.integer()],
                      validator: _validateMobile,
                    ),
                    gap,
                    AminTextField(controller: _office, label: l10n.aminOffice),
                    gap,
                    AminTextField(
                      controller: _address,
                      label: l10n.aminAddress,
                      isRequired: true,
                      validator: (value) =>
                          _required(value, l10n.aminAddressRequired),
                      maxLines: 3,
                      textCapitalization: TextCapitalization.sentences,
                    ),
                    gap,
                    AminTextField(
                      controller: _license,
                      label: l10n.aminLicenseNumber,
                      isRequired: true,
                      validator: (value) =>
                          _required(value, l10n.aminLicenseRequired),
                      keyboardType: TextInputType.text,
                      textCapitalization: TextCapitalization.characters,
                    ),
                    gap,
                    AminTextField(
                      controller: _authority,
                      label: l10n.aminLicenseAuthority,
                      textInputAction: TextInputAction.done,
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: FilledButton(
                        onPressed: () => unawaited(_save()),
                        child: Text(l10n.commonSave),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
