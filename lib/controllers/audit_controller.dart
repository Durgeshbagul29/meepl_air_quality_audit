import 'dart:async';

import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';
import 'package:meepl_air_quality_audit/data/repositories/audit_repository.dart';
import 'package:meepl_air_quality_audit/data/services/validation_service.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/helpers/app_helpers.dart';
import 'package:meepl_air_quality_audit/utils/helpers/network_manager.dart';

/// Audit list state: SQLite-backed records, search, filters, draft CRUD, and submission.
class AuditController extends GetxController {
  final AuditRepository _repo = Get.find<AuditRepository>();
  final ValidationService _validation = Get.find<ValidationService>();
  final NetworkManager _network = Get.find<NetworkManager>();

  final audits = <AuditModel>[].obs;
  final query = ''.obs;
  final filterStatus = ''.obs;
  final filterWard = ''.obs;
  final filterType = ''.obs;
  final filterDate = Rxn<DateTime>();
  final version = 0.obs; // bump to refresh dependants
  final isLoading = false.obs;
  final isSubmitting = false.obs;

  @override
  void onInit() {
    super.onInit();
    reload();
  }

  Future<void> reload() async {
    isLoading.value = true;
    try {
      final loaded = await _repo.loadAllAudits();
      audits.assignAll(loaded);
      version.value++;
    } catch (_) {
      // Keep existing list if DB is not ready during isolated teardown.
    } finally {
      isLoading.value = false;
    }
  }

  int progressOf(AuditModel a) => _validation.percent(a);

  List<AuditModel> get drafts =>
      audits.where((a) => a.status != AppConstants.stSubmitted).toList()
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

  List<AuditModel> get filtered {
    final q = query.value.trim().toLowerCase();
    final list = audits.where((a) {
      if (q.isNotEmpty &&
          !(a.id.toLowerCase().contains(q) ||
              a.site.siteId.toLowerCase().contains(q) ||
              a.site.projectName.toLowerCase().contains(q))) {
        return false;
      }
      if (filterStatus.value.isNotEmpty && a.status != filterStatus.value) {
        return false;
      }
      if (filterWard.value.isNotEmpty && a.site.ward != filterWard.value) {
        return false;
      }
      if (filterType.value.isNotEmpty &&
          a.site.auditType != filterType.value) {
        return false;
      }
      final d = filterDate.value;
      final md = a.site.monitoringDate;
      if (d != null &&
          (md == null ||
              md.year != d.year ||
              md.month != d.month ||
              md.day != d.day)) {
        return false;
      }
      return true;
    }).toList();
    list.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return list;
  }

  bool get hasActiveFilters =>
      filterStatus.value.isNotEmpty ||
      filterWard.value.isNotEmpty ||
      filterType.value.isNotEmpty ||
      filterDate.value != null;

  void clearFilters() {
    filterStatus.value = '';
    filterWard.value = '';
    filterType.value = '';
    filterDate.value = null;
  }

  AuditModel? byId(String id) {
    for (final a in audits) {
      if (a.id == id) return a;
    }
    return null;
  }

  Future<void> save(AuditModel a) async {
    await _repo.saveAllSections(a);
    await reload();
  }

  /// Creates a new local-first draft audit in SQLite and opens the form.
  void createNewAudit({bool fromMainMenu = false}) {
    final draft = _repo.buildNewDraft();
    audits.insert(0, draft);
    version.value++;
    final ds = Get.find<DailyDatasheetController>();
    ds.startNew(draft);
    unawaited(_repo.persistNewDraft(draft).then((_) => reload()));
    Get.toNamed(
      RouteNames.datasheet,
      arguments: fromMainMenu
          ? const <String, dynamic>{'fromMainMenu': true}
          : null,
    );
  }

  /// Restores the latest audit from SQLite and opens it for editing.
  Future<void> openForEdit(AuditModel a) async {
    final restored = await _repo.loadAuditById(a.id) ?? a;
    Get.find<DailyDatasheetController>().open(restored);
    Get.toNamed(RouteNames.datasheet);
  }

  void openDetails(AuditModel a) {
    Get.toNamed(RouteNames.auditDetails, arguments: a.id);
  }

  void openReport(AuditModel a) {
    Get.toNamed(RouteNames.reportPreview, arguments: a.id);
  }

  /// Opens the most recently updated draft / in-progress audit.
  Future<void> continueLatestDraft() async {
    final list = drafts;
    if (list.isEmpty) {
      AppHelpers.info('There are no drafts to continue.');
      return;
    }
    await openForEdit(list.first);
  }

  void showCompleted() {
    clearFilters();
    filterStatus.value = AppConstants.stCompleted;
    Get.find<NavigationController>().goToAudits();
  }

  Future<void> deleteDraft(AuditModel a) async {
    await _repo.deleteDraft(a);
    await reload();
    AppHelpers.success('Draft deleted.');
  }

  /// Final submission workflow: validates, syncs pending sections & PNG signatures,
  /// and submits to backend only when online and confirmed.
  Future<bool> submitAudit(AuditModel a) async {
    if (isSubmitting.value) return false;
    isSubmitting.value = true;
    try {
      final result = await _repo.submitAudit(
        a,
        isOnline: _network.isOnline.value,
      );
      await reload();

      if (result.success) {
        AppHelpers.success(result.message);
        return true;
      }
      if (result.isOffline) {
        AppHelpers.warning(result.message);
      } else {
        AppHelpers.error(result.message);
      }
      return false;
    } finally {
      isSubmitting.value = false;
    }
  }
}
