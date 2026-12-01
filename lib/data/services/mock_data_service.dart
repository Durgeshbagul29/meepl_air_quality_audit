import 'package:meepl_air_quality_audit/data/mock_data.dart';
import 'package:meepl_air_quality_audit/models/audit_model.dart';
import 'package:meepl_air_quality_audit/models/user_model.dart';

/// In-memory mock persistence. Nothing is stored permanently; replace the
/// body of these methods with API / database calls in a later phase.
class MockDataService {
  final List<AuditModel> _store = MockData.sampleAudits();

  UserModel get currentUser => MockData.demoUser;

  List<AuditModel> loadAll() => List<AuditModel>.from(_store);

  AuditModel? byId(String id) {
    for (final a in _store) {
      if (a.id == id) return a;
    }
    return null;
  }

  void upsert(AuditModel a) {
    final i = _store.indexWhere((e) => e.id == a.id);
    if (i >= 0) {
      _store[i] = a;
    } else {
      _store.insert(0, a);
    }
  }

  void delete(String id) => _store.removeWhere((e) => e.id == id);

  String nextId() => 'AUD-${DateTime.now().microsecondsSinceEpoch}';
}
