import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:meepl_air_quality_audit/controllers/audit_controller.dart';
import 'package:meepl_air_quality_audit/controllers/audit_sync_controller.dart';
import 'package:meepl_air_quality_audit/data/repositories/audit_repository.dart';
import 'package:meepl_air_quality_audit/data/services/image_compression_service.dart';
import 'package:meepl_air_quality_audit/data/services/image_geo_tag_service.dart';
import 'package:meepl_air_quality_audit/data/services/local_file_service.dart';
import 'package:meepl_air_quality_audit/data/services/validation_service.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/models/sf_observation_model.dart';
import 'package:meepl_air_quality_audit/utils/constants/app_constants.dart';
import 'package:meepl_air_quality_audit/utils/constants/audit_status.dart';
import 'package:meepl_air_quality_audit/utils/formatters/date_time_utils.dart';
import 'package:meepl_air_quality_audit/utils/helpers/app_helpers.dart';
import 'package:meepl_air_quality_audit/utils/helpers/image_picker_helper.dart';

/// State for the seven-section Daily Datasheet form (Format D-01).
///
/// GetBuilder ids: 'progress' (header chips / bars) and 'section' (section body).
class DailyDatasheetController extends GetxController {
  final AuditController _audits = Get.find<AuditController>();
  final AuditRepository _repo = Get.find<AuditRepository>();
  final ValidationService validation = Get.find<ValidationService>();
  final LocalFileService _files = Get.find<LocalFileService>();
  final ImageCompressionService _compressor = Get.find<ImageCompressionService>();
  final ImageGeoTagService _geoTagger = Get.find<ImageGeoTagService>();

  AuditModel? _audit;
  AuditModel get audit => _audit!;
  bool get hasAudit => _audit != null;

  final currentSection = 0.obs;
  final isSaving = false.obs;
  final syncStatus = SyncStatus.pending.key.obs;
  final sectionCompletion = <String, bool>{}.obs;
  final sectionSyncStatus = <String, String>{}.obs;

  static const int maxCompliancePhotos = 2;

  bool isProcessingSensorInletPhoto = false;
  bool isProcessingBamInletPhoto = false;
  bool isProcessingCompliancePhoto = false;
  String? replacingCompliancePhotoId;
  bool isCompressingObservationPhoto = false;
  String? replacingObservationAttachmentId;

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

  void _resetCompressionState() {
    isProcessingSensorInletPhoto = false;
    isProcessingBamInletPhoto = false;
    isProcessingCompliancePhoto = false;
    replacingCompliancePhotoId = null;
    isCompressingObservationPhoto = false;
    replacingObservationAttachmentId = null;
  }

  void startNew(AuditModel a) {
    _debounceTimer?.cancel();
    _pendingSectionIndex = null;
    _resetCompressionState();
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
    _resetCompressionState();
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
  void changed() => _changedForSection(currentSection.value);

  /// Marks [sectionIndex] as changed and flushes that specific section to SQLite
  /// even if the user has already switched to another tab.
  void _changedForSection(int sectionIndex) {
    dirty = true;
    _refreshReactiveSectionMaps();
    update(['progress', 'section']);
    if (_isPersisted) {
      _flushSectionSave(sectionIndex);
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
    if (_pendingSectionIndex == sectionIndex) {
      _debounceTimer?.cancel();
      _pendingSectionIndex = null;
    }

    isSaving.value = true;
    try {
      _updateDraftLifecycleStatus();
      await _repo.saveSection(audit, sectionIndex, enqueueSync: true);
      syncStatus.value = audit.syncStatus;
      if (_pendingSectionIndex == null) {
        dirty = false;
      }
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

  Future<void> pickSensorInletPhoto(BuildContext context) =>
      _pickGeoTaggedInletPhoto(context, isSensor: true);

  Future<void> pickBamInletPhoto(BuildContext context) =>
      _pickGeoTaggedInletPhoto(context, isSensor: false);

  Future<void> _pickGeoTaggedInletPhoto(
    BuildContext context, {
    required bool isSensor,
  }) async {
    if (!hasAudit) return;
    if (isSensor ? isProcessingSensorInletPhoto : isProcessingBamInletPhoto) {
      return;
    }
    final targetAudit = audit;
    final locationReady = await _geoTagger.ensureLocationReady(context);
    if (!locationReady ||
        !context.mounted ||
        !hasAudit ||
        !identical(_audit, targetAudit)) {
      return;
    }

    final rawPath = await ImagePickerHelper.pickImagePath(context);
    if (rawPath == null || !hasAudit || !identical(_audit, targetAudit)) return;

    if (isSensor) {
      isProcessingSensorInletPhoto = true;
    } else {
      isProcessingBamInletPhoto = true;
    }
    update(['section']);

    try {
      final result = await _geoTagger.geoTagCompressAndSaveFile(
        rawPath,
        prefix: isSensor ? 'sec_a_sensor' : 'sec_a_bam',
      );
      if (!hasAudit || !identical(_audit, targetAudit)) {
        await _files.deleteIfExists(result.savedPath);
        return;
      }

      if (result.locationWarning != null) {
        AppHelpers.warning(result.locationWarning!);
      }

      final old = isSensor
          ? targetAudit.site.sensorInletPhoto?.path
          : targetAudit.site.bamInletPhoto?.path;
      final attachment = AttachmentModel(
        id: '${isSensor ? 'sa-sensor' : 'sa-bam'}-${DateTime.now().microsecondsSinceEpoch}',
        label: isSensor
            ? 'Sensor-based Equipment Inlet Height Photo'
            : 'BAM Equipment Inlet Height Photo',
        path: result.savedPath,
        isPlaceholder: false,
      );
      if (isSensor) {
        targetAudit.site.sensorInletPhoto = attachment;
      } else {
        targetAudit.site.bamInletPhoto = attachment;
      }
      _changedForSection(0);
      if (old != null && old != result.savedPath) {
        await _files.deleteIfExists(old);
      }
    } catch (e) {
      Get.snackbar(
        'Image Error',
        'Could not process the selected image: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      if (identical(_audit, targetAudit)) {
        if (isSensor) {
          isProcessingSensorInletPhoto = false;
        } else {
          isProcessingBamInletPhoto = false;
        }
        update(['section']);
      }
    }
  }

  Future<void> removeSensorInletPhoto() => _removeInletPhoto(isSensor: true);

  Future<void> removeBamInletPhoto() => _removeInletPhoto(isSensor: false);

  Future<void> _removeInletPhoto({required bool isSensor}) async {
    if (!hasAudit) return;
    final old = isSensor
        ? audit.site.sensorInletPhoto?.path
        : audit.site.bamInletPhoto?.path;
    if (isSensor) {
      audit.site.sensorInletPhoto = null;
    } else {
      audit.site.bamInletPhoto = null;
    }
    _changedForSection(0);
    await _files.deleteIfExists(old);
  }

  // ---- Section C -----------------------------------------------------------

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

  /// Compresses [rawPath] in a background isolate and invokes [onSaved] only if
  /// [targetAudit] is still the active audit when compression completes.
  Future<void> _compressAndAttach({
    required AuditModel targetAudit,
    required String rawPath,
    required String prefix,
    required Future<void> Function(String savedPath) onSaved,
  }) async {
    try {
      final savedPath = await _compressor.compressAndSaveFile(
        rawPath,
        prefix: prefix,
      );
      if (!hasAudit || !identical(_audit, targetAudit)) {
        await _files.deleteIfExists(savedPath);
        return;
      }
      await onSaved(savedPath);
    } catch (e) {
      Get.snackbar(
        'Image Error',
        'Could not process the selected image: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // ---- Section B -----------------------------------------------------------

  Future<void> pickCompliancePhoto(
    BuildContext context, {
    String? replaceAttachmentId,
  }) async {
    if (isProcessingCompliancePhoto || !hasAudit) return;
    final targetAudit = audit;
    if (replaceAttachmentId == null &&
        targetAudit.compliancePhotos.length >= maxCompliancePhotos) {
      return;
    }
    final locationReady = await _geoTagger.ensureLocationReady(context);
    if (!locationReady ||
        !context.mounted ||
        !hasAudit ||
        !identical(_audit, targetAudit)) {
      return;
    }

    final rawPath = await ImagePickerHelper.pickImagePath(context);
    if (rawPath == null || !hasAudit || !identical(_audit, targetAudit)) return;

    isProcessingCompliancePhoto = true;
    replacingCompliancePhotoId = replaceAttachmentId;
    update(['section']);
    try {
      final result = await _geoTagger.geoTagCompressAndSaveFile(
        rawPath,
        prefix: 'sec_b',
      );
      if (!hasAudit || !identical(_audit, targetAudit)) {
        await _files.deleteIfExists(result.savedPath);
        return;
      }

      if (result.locationWarning != null) {
        AppHelpers.warning(result.locationWarning!);
      }

      final photos = targetAudit.compliancePhotos;
      if (replaceAttachmentId != null) {
        final idx = photos.indexWhere((a) => a.id == replaceAttachmentId);
        if (idx != -1) {
          final existing = photos[idx];
          final old = existing.isPlaceholder ? null : existing.path;
          photos[idx] = AttachmentModel(
            id: existing.id,
            label: existing.label,
            path: result.savedPath,
            isPlaceholder: false,
          );
          _changedForSection(1);
          if (old != null && old != result.savedPath) {
            await _files.deleteIfExists(old);
          }
          return;
        }
      }

      if (photos.length >= maxCompliancePhotos) {
        await _files.deleteIfExists(result.savedPath);
        return;
      }

      final n = photos.length + 1;
      photos.add(
        AttachmentModel(
          id: 'sb-att-${DateTime.now().microsecondsSinceEpoch}',
          label: 'Compliance Photo $n',
          path: result.savedPath,
          isPlaceholder: false,
        ),
      );
      _changedForSection(1);
    } catch (e) {
      Get.snackbar(
        'Image Error',
        'Could not process the selected image: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      if (identical(_audit, targetAudit)) {
        isProcessingCompliancePhoto = false;
        replacingCompliancePhotoId = null;
        update(['section']);
      }
    }
  }

  Future<void> removeCompliancePhoto(String id) async {
    if (!hasAudit) return;
    final idx = audit.compliancePhotos.indexWhere((a) => a.id == id);
    if (idx == -1) return;
    final removed = audit.compliancePhotos.removeAt(idx);
    for (var i = 0; i < audit.compliancePhotos.length; i++) {
      final item = audit.compliancePhotos[i];
      audit.compliancePhotos[i] = AttachmentModel(
        id: item.id,
        label: 'Compliance Photo ${i + 1}',
        path: item.path,
        isPlaceholder: item.isPlaceholder,
      );
    }
    _changedForSection(1);
    if (!removed.isPlaceholder) {
      await _files.deleteIfExists(removed.path);
    }
  }

  // ---- Section F -----------------------------------------------------------

  Future<void> pickObservationPhoto(
    BuildContext context, {
    String? replaceAttachmentId,
  }) async {
    if (isCompressingObservationPhoto || !hasAudit) return;
    final targetAudit = audit;
    final locationReady = await _geoTagger.ensureLocationReady(context);
    if (!locationReady ||
        !context.mounted ||
        !hasAudit ||
        !identical(_audit, targetAudit)) {
      return;
    }

    final rawPath = await ImagePickerHelper.pickImagePath(context);
    if (rawPath == null || !hasAudit || !identical(_audit, targetAudit)) return;

    isCompressingObservationPhoto = true;
    replacingObservationAttachmentId = replaceAttachmentId;
    update(['section']);
    try {
      await _compressAndAttach(
        targetAudit: targetAudit,
        rawPath: rawPath,
        prefix: 'sec_f',
        onSaved: (savedPath) async {
          final attachments = targetAudit.observation.attachments;
          if (replaceAttachmentId != null) {
            final idx = attachments.indexWhere((a) => a.id == replaceAttachmentId);
            if (idx != -1) {
              final existing = attachments[idx];
              final old = existing.isPlaceholder ? null : existing.path;
              attachments[idx] = AttachmentModel(
                id: existing.id,
                label: existing.label,
                path: savedPath,
                isPlaceholder: false,
              );
              _changedForSection(5);
              if (old != null && old != savedPath) {
                await _files.deleteIfExists(old);
              }
              return;
            }
          }
          final n = attachments.length + 1;
          attachments.add(
            AttachmentModel(
              id: 'att-${DateTime.now().microsecondsSinceEpoch}',
              label: 'Site Photo $n',
              path: savedPath,
              isPlaceholder: false,
            ),
          );
          _changedForSection(5);
        },
      );
    } finally {
      if (identical(_audit, targetAudit)) {
        isCompressingObservationPhoto = false;
        replacingObservationAttachmentId = null;
        update(['section']);
      }
    }
  }

  Future<void> removeAttachment(String id) async {
    final idx = audit.observation.attachments.indexWhere((a) => a.id == id);
    if (idx == -1) return;
    final removed = audit.observation.attachments.removeAt(idx);
    _changedForSection(5);
    if (!removed.isPlaceholder) {
      await _files.deleteIfExists(removed.path);
    }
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
    _resetCompressionState();
    await _files.deleteIfExists(old.site.sensorInletPhoto?.path);
    await _files.deleteIfExists(old.site.bamInletPhoto?.path);
    for (final att in old.compliancePhotos) {
      if (!att.isPlaceholder) {
        await _files.deleteIfExists(att.path);
      }
    }
    for (final att in old.observation.attachments) {
      if (!att.isPlaceholder) {
        await _files.deleteIfExists(att.path);
      }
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
    _resetCompressionState();
    final a = audit;
    if (_isPersisted) {
      await _audits.deleteDraft(a);
    } else {
      await _files.deleteIfExists(a.site.sensorInletPhoto?.path);
      await _files.deleteIfExists(a.site.bamInletPhoto?.path);
      for (final att in a.compliancePhotos) {
        if (!att.isPlaceholder) {
          await _files.deleteIfExists(att.path);
        }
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
