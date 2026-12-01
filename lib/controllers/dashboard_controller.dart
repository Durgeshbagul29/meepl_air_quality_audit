import 'package:get/get.dart';

import '../data/mock_data.dart';
import '../models/audit_model.dart';
import '../models/dashboard_model.dart';
import '../models/user_model.dart';
import '../utils/app_constants.dart';
import 'audit_controller.dart';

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
