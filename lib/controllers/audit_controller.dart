import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/routes/route_names.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/data/services/mock_data_service.dart';
import 'package:meepl_air_quality_audit/data/services/validation_service.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/helpers/app_helpers.dart';
import 'package:meepl_air_quality_audit/controllers/daily_datasheet_controller.dart';
import 'package:meepl_air_quality_audit/controllers/navigation_controller.dart';

/// Audit list state: in-memory records, search, filters and CRUD actions.
class AuditController extends GetxController {
  final MockDataService _service = Get.find<MockDataService>();
  final ValidationService _validation = Get.find<ValidationService>();

  final audits = <AuditModel>[].obs;
  final query = ''.obs;
  final filterStatus = ''.obs;
  final filterWard = ''.obs;
  final filterType = ''.obs;
  final filterDate = Rxn<DateTime>();
  final version = 0.obs; // bump to refresh dependants

  @override
  void onInit() {
    super.onInit();
    reload();
  }

  void reload() {
    audits.assignAll(_service.loadAll());
    version.value++;
  }

  int progressOf(AuditModel a) => _validation.percent(a);

  List<AuditModel> get filtered {
    final q = query.value.trim().toLowerCase();
    final list = audits.where((a) {
      if (q.isNotEmpty &&
          !(a.site.siteId.toLowerCase().contains(q) || a.site.projectName.toLowerCase().contains(q))) {
        return false;
      }
      if (filterStatus.value.isNotEmpty && a.status != filterStatus.value) return false;
      if (filterWard.value.isNotEmpty && a.site.ward != filterWard.value) return false;
      if (filterType.value.isNotEmpty && a.site.auditType != filterType.value) return false;
      final d = filterDate.value;
      final md = a.site.monitoringDate;
      if (d != null && (md == null || md.year != d.year || md.month != d.month || md.day != d.day)) {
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

  AuditModel? byId(String id) => _service.byId(id);

  void save(AuditModel a) {
    a.updatedAt = DateTime.now();
    _service.upsert(a);
    reload();
  }

  void createNewAudit({bool fromMainMenu = false}) {
    final ds = Get.find<DailyDatasheetController>();
    ds.startNew(AuditModel(id: _service.nextId()));
    Get.toNamed(
      RouteNames.datasheet,
      arguments: fromMainMenu
          ? const <String, dynamic>{'fromMainMenu': true}
          : null,
    );
  }

  void openForEdit(AuditModel a) {
    Get.find<DailyDatasheetController>().open(a);
    Get.toNamed(RouteNames.datasheet);
  }

  void openDetails(AuditModel a) {
    Get.toNamed(RouteNames.auditDetails, arguments: a.id);
  }

  void openReport(AuditModel a) {
    Get.toNamed(RouteNames.reportPreview, arguments: a.id);
  }

  /// Opens the most recently updated draft / in-progress audit.
  void continueLatestDraft() {
    final drafts = audits.where((a) => a.isDraftLike).toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    if (drafts.isEmpty) {
      AppHelpers.info('There are no drafts to continue.');
      return;
    }
    openForEdit(drafts.first);
  }

  void showCompleted() {
    clearFilters();
    filterStatus.value = AppConstants.stCompleted;
    Get.find<NavigationController>().goToAudits();
  }

  void deleteDraft(AuditModel a) {
    _service.delete(a.id);
    reload();
    AppHelpers.success('Draft deleted.');
  }

  /// Mock submission – no network call.
  bool mockSubmit(AuditModel a) {
    final done = _validation.completedSections(a);
    if (done < AppConstants.sections.length) {
      AppHelpers.warning('Complete all sections before submitting ($done of ${AppConstants.sections.length} done).');
      return false;
    }
    a.status = AppConstants.stSubmitted;
    save(a);
    AppHelpers.success('Marked as Submitted (mock only – nothing was sent).');
    return true;
  }
}
