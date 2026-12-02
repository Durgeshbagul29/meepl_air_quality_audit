import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:meepl_air_quality_audit/models/sh_observation_model.dart';

import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/data/services/local_file_service.dart';
import 'package:meepl_air_quality_audit/data/services/validation_service.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/helpers/app_helpers.dart';
import 'package:meepl_air_quality_audit/utils/formatters/date_time_utils.dart';
import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';

/// State for the ten-section Daily Datasheet form (Format D-01).
///
/// GetBuilder ids: 'progress' (header chips / bars) and 'section' (section body).
class DailyDatasheetController extends GetxController {
  final AuditController _audits = Get.find<AuditController>();
  final ValidationService validation = Get.find<ValidationService>();
  final LocalFileService _files = Get.find<LocalFileService>();

  AuditModel? _audit;
  AuditModel get audit => _audit!;
  bool get hasAudit => _audit != null;

  final currentSection = 0.obs;
  final ScrollController scroll = ScrollController();
  bool dirty = false;
  int formVersion = 0;

  int get sectionCount => AppConstants.sections.length;

  void startNew(AuditModel a) {
    _audit = a;
    dirty = false;
    currentSection.value = 0;
    formVersion++;
    update();
  }

  void open(AuditModel a) {
    _audit = a;
    dirty = false;
    currentSection.value = 0;
    formVersion++;
    update();
  }

  // ---- change notifications ------------------------------------------------

  /// Lightweight change: marks dirty and refreshes progress indicators only.
  void touch() {
    dirty = true;
    update(['progress']);
  }

  /// Structural / computed change: refreshes progress and the section body.
  void changed() {
    dirty = true;
    update(['progress', 'section']);
  }

  // ---- navigation ---------------------------------------------------------------

  void goTo(int i) {
    if (i < 0 || i >= sectionCount) return;
    currentSection.value = i;
    if (scroll.hasClients) scroll.jumpTo(0);
    update(['progress', 'section']);
  }

  void next() => goTo(currentSection.value + 1);
  void previous() => goTo(currentSection.value - 1);

  // ---- completion ---------------------------------------------------------------

  bool isComplete(int i) => hasAudit && validation.isComplete(audit, i);
  List<String> missing(int i) => hasAudit ? validation.missing(audit, i) : <String>[];
  int get completedCount => hasAudit ? validation.completedSections(audit) : 0;
  int get percent => hasAudit ? validation.percent(audit) : 0;

  // ---- Section A -----------------------------------------------------------------

  void setAuditType(String type) {
    // Values of hidden sections are preserved; only visibility changes.
    audit.site.auditType = type;
    changed();
  }

  // ---- Section D -----------------------------------------------------------------

  void fillTimeSlots() {
    final from = audit.site.windowFrom;
    if (from.isEmpty) {
      AppHelpers.warning('Set the monitoring window "From" time in Section A first.');
      return;
    }
    for (var i = 0; i < audit.site.hourCount; i++) {
      audit.hourly[i].timeSlot = DateTimeUtils.slot(from, i);
    }
    formVersion++;
    changed();
  }

  // ---- Section H -----------------------------------------------------------------

  void addPlaceholderPhoto() {
    final n = audit.observation.attachments.length + 1;
    audit.observation.attachments.add(
      AttachmentModel(id: 'att-${DateTime.now().microsecondsSinceEpoch}', label: 'Photo $n (placeholder)'),
    );
    changed();
  }

  void removeAttachment(String id) {
    audit.observation.attachments.removeWhere((a) => a.id == id);
    changed();
  }

  // ---- Section I -----------------------------------------------------------------

  void selectConclusion(String option) {
    final c = audit.conclusion;
    c.selected = option;
    // Convenience prefill from Section A (never from invented data).
    if (AppConstants.conclusionTemplates[option]?.labels.containsKey('site') ?? false) {
      if (c.valueOf(option, 'site').isEmpty && audit.site.siteId.isNotEmpty) {
        c.setValue(option, 'site', audit.site.siteId);
      }
    }
    changed();
  }

  // ---- Section J (signatures) -----------------------------------------------------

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

  // ---- saving ----------------------------------------------------------------------

  void saveDraft({bool silent = false}) {
    if (!hasAudit) return;
    final a = audit;
    a.saveCount++;
    if (a.status != AppConstants.stSubmitted) {
      if (validation.percent(a) >= 100) {
        a.status = AppConstants.stCompleted;
      } else if (a.saveCount > 1) {
        a.status = AppConstants.stInProgress;
      } else {
        a.status = AppConstants.stDraft;
      }
    }
    _audits.save(a);
    dirty = false;
    update(['progress']);
    if (!silent) {
      AppHelpers.success('Saved in memory for this session (${a.status}). Not stored permanently.');
    }
  }

  /// Called when the form screen closes; keeps edits as an in-memory draft.
  void persistOnExit() {
    if (hasAudit && dirty) {
      saveDraft();
    }
  }

  void resetForm() {
    final old = audit;
    for (final s in old.signoffs) {
      _files.deleteIfExists(s.signatureImagePath);
    }
    _audit = AuditModel(id: old.id, isSample: old.isSample);
    dirty = true;
    formVersion++;
    currentSection.value = 0;
    update(['progress', 'section']);
    AppHelpers.info('Form reset. Press Save Draft to keep the cleared form.');
  }

  void discard() {
    if (!hasAudit) return;
    final a = audit;
    for (final s in a.signoffs) {
      _files.deleteIfExists(s.signatureImagePath);
    }
    if (_audits.byId(a.id) != null) {
      _audits.deleteDraft(a);
    }
    dirty = false;
    _audit = null;
  }

  @override
  void onClose() {
    scroll.dispose();
    super.onClose();
  }
}
