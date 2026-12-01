import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/common/widgets/cards/common_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings & About')),
      body: SafeArea(
        top: false,
        child: ListView(padding: const EdgeInsets.all(16), children: [
        CommonCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(AppConstants.appName, style: AppTextStyles.h2),
            const SizedBox(height: 4),
            Text('Version 1.0.0 (UI-only phase)', style: AppTextStyles.caption),
            const SizedBox(height: 12),
            Text(AppConstants.company, style: AppTextStyles.bodyBold),
            const SizedBox(height: 6),
            Text(AppConstants.projectTitle, style: AppTextStyles.body),
          ]),
        ),
        const SizedBox(height: 12),
        CommonCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Current limitations', style: AppTextStyles.h3),
            const SizedBox(height: 8),
            const _Bullet('Audits are held in memory; closing the app clears them.'),
            const _Bullet('Signature PNG files are saved on the device (app documents folder).'),
            const _Bullet('Submit is a mock action; no server, login or cloud storage.'),
            const _Bullet('Report preview is on-screen only; no PDF is generated.'),
            const _Bullet('Light theme only.'),
          ]),
        ),
      ]),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Padding(padding: EdgeInsets.only(top: 6, right: 8), child: Icon(Icons.circle, size: 6, color: AppColors.primary)),
          Expanded(child: Text(text, style: AppTextStyles.body)),
        ]),
      );
}
