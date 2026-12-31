import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text.dart';
import '../../../../shared/widgets/custom_text_field.dart';
import '../../domain/entities/appointment.dart';
import '../../domain/entities/booking.dart';
import '../cubit/booking_cubit.dart';
import '../screens/catalog_picker_screen.dart';
import 'appointment_formatters.dart';
import 'appointment_section.dart';
import 'choice_tile.dart';

/// Bước 1: thông tin người khám và nơi khám.
class BookingInformationStep extends StatefulWidget {
  const BookingInformationStep({
    super.key,
    required this.catalog,
    required this.draft,
  });

  final BookingCatalog catalog;
  final BookingDraft draft;

  @override
  State<BookingInformationStep> createState() => _BookingInformationStepState();
}

class _BookingInformationStepState extends State<BookingInformationStep> {
  static const _maxSymptoms = 500;

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _symptoms = TextEditingController();
  final _nameFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _symptomsFocus = FocusNode();

  Gender? _gender;
  DateTime? _birthDate;
  CatalogItem? _clinic;
  bool? _hasInsurance;

  /// -1 là "Người khác".
  late int _profileIndex;

  /// Đã bấm tiếp tục một lần, từ lúc đó mới báo lỗi các ô chọn.
  bool _isSubmitted = false;

  @override
  void initState() {
    super.initState();
    final draft = widget.draft;
    _setPatient(draft.patient);
    _profileIndex = draft.patient == null
        ? -1
        : widget.catalog.profiles.indexOf(draft.patient!);
    _symptoms.text = draft.symptoms;
    _hasInsurance = draft.hasInsurance;
    _clinic = widget.catalog.clinics.contains(draft.clinic)
        ? draft.clinic
        : null;
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _symptoms.dispose();
    _nameFocus.dispose();
    _phoneFocus.dispose();
    _symptomsFocus.dispose();
    super.dispose();
  }

  void _setPatient(PatientInfo? patient) {
    _name.text = patient?.fullName ?? '';
    _phone.text = patient?.phone ?? '';
    _gender = patient?.gender;
    _birthDate = patient?.birthDate;
  }

  void _selectProfile(int index) => setState(() {
    _profileIndex = index;
    _setPatient(index < 0 ? null : widget.catalog.profiles[index]);
  });

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime(now.year - 30),
      firstDate: DateTime(1900),
      lastDate: now,
    );
    if (picked != null && mounted) setState(() => _birthDate = picked);
  }

  Future<void> _pickClinic() async {
    // Bỏ focus trước để quay lại không bật bàn phím.
    FocusScope.of(context).unfocus();
    final picked = await context.push<CatalogItem>(
      AppRoutes.bookingClinic,
      extra: CatalogPickerArgs(
        items: widget.catalog.clinics,
        selected: _clinic,
      ),
    );
    if (picked != null && mounted) setState(() => _clinic = picked);
  }

  void _submit() {
    setState(() => _isSubmitted = true);
    final isValid = _formKey.currentState!.validate();
    final gender = _gender;
    final birthDate = _birthDate;
    final clinic = _clinic;
    final hasInsurance = _hasInsurance;
    if (!isValid ||
        gender == null ||
        birthDate == null ||
        clinic == null ||
        hasInsurance == null) {
      return;
    }
    FocusScope.of(context).unfocus();
    context.read<BookingCubit>().submitInformation(
      patient: PatientInfo(
        fullName: _name.text.trim(),
        phone: _phone.text,
        gender: gender,
        birthDate: birthDate,
      ),
      hasInsurance: hasInsurance,
      symptoms: _symptoms.text.trim(),
      clinic: clinic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final profiles = widget.catalog.profiles;
    const gap = SizedBox(height: 16);
    return Column(
      children: [
        Expanded(
          child: Form(
            key: _formKey,
            // Không dùng ListView: ô ngoài màn hình vẫn phải được kiểm tra.
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FieldLabel(l10n.bookingFor),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final (index, profile) in profiles.indexed)
                        ChoiceButton(
                          label: index == 0
                              ? l10n.bookingForMe
                              : profile.fullName,
                          isSelected: _profileIndex == index,
                          onTap: () => _selectProfile(index),
                        ),
                      ChoiceButton(
                        label: l10n.bookingForOther,
                        isSelected: _profileIndex < 0,
                        onTap: () => _selectProfile(-1),
                      ),
                    ],
                  ),
                  gap,
                  CustomTextField(
                    label: l10n.bookingFullName,
                    hintText: l10n.bookingFullNameHint,
                    controller: _name,
                    focusNode: _nameFocus,
                    validator: (value) => (value ?? '').trim().isEmpty
                        ? l10n.bookingFullNameRequired
                        : null,
                  ),
                  gap,
                  CustomTextField(
                    label: l10n.phoneNumber,
                    hintText: l10n.phoneNumberHint,
                    controller: _phone,
                    focusNode: _phoneFocus,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if ((value ?? '').isEmpty) {
                        return l10n.phoneNumberRequired;
                      }
                      return RegExp(r'^0\d{9}$').hasMatch(value!)
                          ? null
                          : l10n.phoneNumberInvalid;
                    },
                  ),
                  gap,
                  FieldLabel(l10n.gender, isRequired: true),
                  _choices([
                    for (final gender in Gender.values)
                      ChoiceTile(
                        label: genderLabel(l10n, gender),
                        isSelected: _gender == gender,
                        onTap: () => setState(() => _gender = gender),
                      ),
                  ]),
                  if (_isSubmitted && _gender == null)
                    _ErrorText(l10n.bookingChoose),
                  gap,
                  FieldLabel(l10n.bookingBirthDate, isRequired: true),
                  const SizedBox(height: 4),
                  SelectField(
                    value: _birthDate == null ? null : formatDate(_birthDate!),
                    hintText: l10n.bookingBirthDateHint,
                    icon: Icons.calendar_month,
                    errorText: _isSubmitted && _birthDate == null
                        ? l10n.bookingBirthDateRequired
                        : null,
                    onTap: _pickBirthDate,
                  ),
                  gap,
                  FieldLabel(l10n.appointmentClinic, isRequired: true),
                  const SizedBox(height: 4),
                  SelectField(
                    value: _clinic?.name,
                    hintText: l10n.bookingChoose,
                    icon: Icons.chevron_right,
                    errorText: _isSubmitted && _clinic == null
                        ? l10n.bookingClinicRequired
                        : null,
                    onTap: _pickClinic,
                  ),
                  gap,
                  FieldLabel(l10n.appointmentInsurance, isRequired: true),
                  _choices([
                    ChoiceTile(
                      label: l10n.insuranceYes,
                      isSelected: _hasInsurance == true,
                      onTap: () => setState(() => _hasInsurance = true),
                    ),
                    ChoiceTile(
                      label: l10n.insuranceNo,
                      isSelected: _hasInsurance == false,
                      onTap: () => setState(() => _hasInsurance = false),
                    ),
                  ]),
                  if (_isSubmitted && _hasInsurance == null)
                    _ErrorText(l10n.bookingInsuranceRequired),
                  gap,
                  CustomTextField(
                    label: l10n.appointmentSymptoms,
                    hintText: l10n.bookingSymptomsHint,
                    controller: _symptoms,
                    focusNode: _symptomsFocus,
                    keyboardType: TextInputType.multiline,
                    maxLines: 3,
                    validator: (value) {
                      final text = (value ?? '').trim();
                      if (text.isEmpty) return l10n.bookingSymptomsRequired;
                      return text.length > _maxSymptoms
                          ? l10n.bookingSymptomsTooLong
                          : null;
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        AppointmentBottomBar(
          child: AppButton(
            label: l10n.bookingNextSchedule,
            width: double.infinity,
            onPressed: _submit,
          ),
        ),
      ],
    );
  }

  Widget _choices(List<Widget> tiles) =>
      Row(children: [for (final tile in tiles) Expanded(child: tile)]);
}

class _ErrorText extends StatelessWidget {
  const _ErrorText(this.message);

  final String message;

  @override
  Widget build(BuildContext context) => AppText(
    message,
    style: TextStyle(fontSize: 12, color: AppColors.redColor),
  );
}
