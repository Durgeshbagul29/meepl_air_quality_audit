import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/data/mock_data.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/models/dashboard_model.dart';
import 'package:meepl_air_quality_audit/models/user_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';

class DashboardController extends GetxController {
  final AuditController _audits = Get.find<AuditController>();

  UserModel get user => MockData.demoUser;

  DashboardModel get stats {
    final l = _audits.audits;
    return DashboardModel(
      total: l.length,
      completed: l.where((a) => a.status == AppConstants.stCompleted || a.status == AppConstants.stSubmitted).length,
      draft: l.where((a) => a.status == AppConstants.stDraft).length,
      pending: l.where((a) => a.status == AppConstants.stInProgress).length,
    );
  }

  List<AuditModel> get recent {
    final l = List<AuditModel>.from(_audits.audits)..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return l.take(4).toList();
  }
}
