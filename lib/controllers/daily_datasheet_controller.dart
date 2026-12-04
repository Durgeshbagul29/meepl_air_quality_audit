import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/audit_sync_controller.dart';
import 'package:meepl_air_quality_audit/data/repositories/audit_repository.dart';
import 'package:meepl_air_quality_audit/data/services/local_file_service.dart';
import 'package:meepl_air_quality_audit/data/services/validation_service.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/models/sh_observation_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/audit_status.dart';
import 'package:meepl_air_quality_audit/utils/formatters/date_time_utils.dart';
import 'package:meepl_air_quality_audit/utils/helpers/app_helpers.dart';

/// State for the ten-section Daily Datasheet form (Format D-01).
///
/// GetBuilder ids: 'progress' (header chips / bars) and 'section' (section body).
class DailyDatasheetController extends GetxController {
  final AuditController _audits = Get.find<AuditController>();
  final AuditRepository _repo = Get.find<AuditRepository>();
  final ValidationService validation = Get.find<ValidationService>();
  final LocalFileService _files = Get.find<LocalFileService>();

  AuditModel? _audit;
  AuditModel get audit => _audit!;
  bool get hasAudit => _audit != null;

  final currentSection = 0.obs;
  final isSaving = false.obs;
  final syncStatus = SyncStatus.pending.key.obs;
  final sectionCompletion = <String, bool>{}.obs;
  final sectionSyncStatus = <String, String>{}.obs;

  final ScrollController scroll = ScrollController();
  final ScrollController tabScroll = ScrollController();
  bool dirty = false;
  bool _isPersisted = false;
  int formVersion = 0;

  Timer? _debounceTimer;
  int? _pendingSectionIndex;

  int get sectionCount => AppConstants.sections.length;

  void _resetScrollPositions() {
    if (scroll.hasClients) scroll.jumpTo(0);
    if (tabScroll.hasClients) tabScroll.jumpTo(0);
  }

  /// Resets the active section to Tab A (index 0) and scrolls to the start.
  void resetToFirstSection({bool notify = false}) {
    currentSection.value = 0;
    _resetScrollPositions();
    if (notify) {
      update(['progress', 'section']);
    }
  }

  void startNew(AuditModel a) {
    _debounceTimer?.cancel();
    _pendingSectionIndex = null;
    _audit = a;
    _isPersisted = false;
    dirty = false;
    resetToFirstSection();
    syncStatus.value = a.syncStatus;
    _refreshReactiveSectionMaps();
    formVersion++;
    update();
  }

  void open(AuditModel a) {
    _debounceTimer?.cancel();
    _pendingSectionIndex = null;
    _audit = a;
    _isPersisted = true;
    dirty = false;
    resetToFirstSection();
    syncStatus.value = a.syncStatus;
    _refreshReactiveSectionMaps();
    formVersion++;
    update();
  }

  void _refreshReactiveSectionMaps() {
    if (!hasAudit) return;
    final completion = <String, bool>{};
    for (var i = 0; i < sectionCount; i++) {
      completion[AuditSectionKeys.fromIndex(i)] = validation.isComplete(audit, i);
    }
    sectionCompletion.assignAll(completion);
  }

  // ---- change notifications & auto-save ------------------------------------

  /// Lightweight change: marks dirty, refreshes progress indicators, and
  /// schedules a debounced SQLite section save without blocking the UI.
  void touch() {
    dirty = true;
    _refreshReactiveSectionMaps();
    update(['progress']);
    _scheduleSectionAutoSave(currentSection.value);
  }

  /// Structural / computed change: refreshes progress + section body, and
  /// persists the current section immediately to SQLite for saved drafts.
  void changed() {
    dirty = true;
    _refreshReactiveSectionMaps();
    update(['progress', 'section']);
    if (_isPersisted) {
      _flushSectionSave(currentSection.value);
    }
  }

  void _scheduleSectionAutoSave(int sectionIndex) {
    if (!hasAudit || !_isPersisted) return;
    _pendingSectionIndex = sectionIndex;
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      final idx = _pendingSectionIndex;
      _pendingSectionIndex = null;
      if (idx != null) {
        _flushSectionSave(idx);
      }
    });
  }

  Future<void> _flushSectionSave(int sectionIndex) async {
    if (!hasAudit || !_isPersisted) return;
    _debounceTimer?.cancel();
    _pendingSectionIndex = null;

    isSaving.value = true;
    try {
      _updateDraftLifecycleStatus();
      await _repo.saveSection(audit, sectionIndex, enqueueSync: true);
      syncStatus.value = audit.syncStatus;
      dirty = false;
      _refreshReactiveSectionMaps();
      await _audits.reload();
      if (Get.isRegistered<AuditSyncController>()) {
        unawaited(Get.find<AuditSyncController>().syncAudit(audit.id));
      }
    } finally {
      isSaving.value = false;
    }
  }

  void _updateDraftLifecycleStatus() {
    if (!hasAudit) return;
    final a = audit;
    if (a.status == AppConstants.stSubmitted) return;
    if (validation.percent(a) >= 100) {
      a.status = AppConstants.stCompleted;
    } else if (a.saveCount > 0 || dirty) {
      a.status = AppConstants.stInProgress;
    } else {
      a.status = AppConstants.stDraft;
    }
  }

  // ---- navigation ----------------------------------------------------------

  /// Saves the outgoing section locally before switching to section [i].
  void goTo(int i) {
    if (i < 0 || i >= sectionCount) return;
    final previous = currentSection.value;
    if (hasAudit &&
        _isPersisted &&
        (dirty || _debounceTimer?.isActive == true)) {
      unawaited(_flushSectionSave(previous));
    }
    currentSection.value = i;
    if (scroll.hasClients) scroll.jumpTo(0);
    update(['progress', 'section']);
  }

  void next() => goTo(currentSection.value + 1);
  void previous() => goTo(currentSection.value - 1);

  // ---- completion ----------------------------------------------------------

  bool isComplete(int i) => hasAudit && validation.isComplete(audit, i);
  List<String> missing(int i) =>
      hasAudit ? validation.missing(audit, i) : <String>[];
  int get completedCount => hasAudit ? validation.completedSections(audit) : 0;
  int get percent => hasAudit ? validation.percent(audit) : 0;

  // ---- Section A -----------------------------------------------------------

  void setAuditType(String type) {
    // Values of hidden sections are preserved; only visibility changes.
    audit.site.auditType = type;
    changed();
  }

  // ---- Section D -----------------------------------------------------------

  void fillTimeSlots() {
    final from = audit.site.windowFrom;
    if (from.isEmpty) {
      AppHelpers.warning(
          'Set the monitoring window "From" time in Section A first.');
      return;
    }
    for (var i = 0; i < audit.site.hourCount; i++) {
      audit.hourly[i].timeSlot = DateTimeUtils.slot(from, i);
    }
    formVersion++;
    changed();
  }

  // ---- Section C -----------------------------------------------------------

  Future<void> setCompliancePhoto(String filePath) async {
    final old = audit.compliancePhoto?.path;
    audit.compliancePhoto = AttachmentModel(
      id: 'sc-att-${DateTime.now().microsecondsSinceEpoch}',
      label: 'Compliance Supporting Photo',
      path: filePath,
      isPlaceholder: false,
    );
    changed();
    if (old != null && old != filePath) {
      await _files.deleteIfExists(old);
    }
  }

  Future<void> removeCompliancePhoto() async {
    final old = audit.compliancePhoto?.path;
    audit.compliancePhoto = null;
    changed();
    await _files.deleteIfExists(old);
  }

  // ---- Section H -----------------------------------------------------------

  void addPlaceholderPhoto() {
    final n = audit.observation.attachments.length + 1;
    audit.observation.attachments.add(
      AttachmentModel(
        id: 'att-${DateTime.now().microsecondsSinceEpoch}',
        label: 'Photo $n (placeholder)',
      ),
    );
    changed();
  }

  void removeAttachment(String id) {
    audit.observation.attachments.removeWhere((a) => a.id == id);
    changed();
  }

  // ---- Section J (signatures) ----------------------------------------------

  Future<void> setSignature(int index, String newPath) async {
    final s = audit.signoffs[index];
    final old = s.signatureImagePath;
    s.signatureImagePath = newPath;
    s.isSigned = true;
    s.signedDate ??= DateTime.now();
    if (s.signedTime.isEmpty) {
      s.signedTime = DateTimeUtils.formatTimeOfDay(TimeOfDay.now());
    }
    if (old != null && old != newPath) {
      await _files.deleteIfExists(old); // replaced signature file
    }
    changed();
  }

  Future<void> clearSignature(int index) async {
    final s = audit.signoffs[index];
    final old = s.signatureImagePath;
    s.signatureImagePath = null;
    s.isSigned = false;
    await _files.deleteIfExists(old);
    changed();
  }

  // ---- saving --------------------------------------------------------------

  Future<void> saveDraft({bool silent = false}) async {
    if (!hasAudit) return;
    _debounceTimer?.cancel();
    _pendingSectionIndex = null;

    isSaving.value = true;
    try {
      final a = audit;
      final isFirstSave = !_isPersisted;
      a.saveCount++;
      _updateDraftLifecycleStatus();
      if (isFirstSave) {
        await _repo.persistNewDraft(a);
        _isPersisted = true;
      }
      await _repo.saveAllSections(a, enqueueSync: true);
      syncStatus.value = a.syncStatus;
      dirty = false;
      _refreshReactiveSectionMaps();
      await _audits.reload();
      update(['progress']);

      if (Get.isRegistered<AuditSyncController>()) {
        unawaited(Get.find<AuditSyncController>().syncAudit(a.id));
      }

      if (!silent) {
        final online = Get.isRegistered<AuditSyncController>() &&
            Get.find<AuditSyncController>().isOnline.value;
        AppHelpers.success(
          online
              ? 'Draft saved locally. Syncing in background.'
              : 'Draft saved locally (offline). Will sync when online.',
        );
      }
    } finally {
      isSaving.value = false;
    }
  }

  /// Called when the form screen closes; flushes any pending section edits to SQLite
  /// for drafts that have already been saved.
  void persistOnExit() {
    if (!hasAudit || !_isPersisted) return;
    if (dirty || _debounceTimer?.isActive == true) {
      unawaited(_flushSectionSave(currentSection.value));
    }
  }

  Future<void> resetForm() async {
    final old = audit;
    for (final s in old.signoffs) {
      await _files.deleteIfExists(s.signatureImagePath);
    }
    _audit = AuditModel(id: old.id, isSample: old.isSample);
    formVersion++;
    resetToFirstSection();
    if (_isPersisted) {
      dirty = true;
      await _repo.saveAllSections(audit, enqueueSync: true);
      await _audits.reload();
    } else {
      dirty = false;
    }
    _refreshReactiveSectionMaps();
    update(['progress', 'section']);
    AppHelpers.info(
      _isPersisted ? 'Form reset and saved locally.' : 'Form reset.',
    );
  }

  Future<void> discard() async {
    if (!hasAudit) return;
    _debounceTimer?.cancel();
    _pendingSectionIndex = null;
    final a = audit;
    if (_isPersisted) {
      await _audits.deleteDraft(a);
    } else {
      for (final s in a.signoffs) {
        await _files.deleteIfExists(s.signatureImagePath);
      }
      for (final att in a.observation.attachments) {
        if (!att.isPlaceholder) {
          await _files.deleteIfExists(att.path);
        }
      }
    }
    dirty = false;
    _isPersisted = false;
    _audit = null;
  }

  @override
  void onClose() {
    _debounceTimer?.cancel();
    scroll.dispose();
    tabScroll.dispose();
    super.onClose();
  }
}
