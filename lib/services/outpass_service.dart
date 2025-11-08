import 'dart:async';
import '../models/outpass.dart';

/// Dummy outpass service to be replaced with real API.
class OutpassService {
  Future<List<Outpass>> fetchMyOutpasses(String studentId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return [
      Outpass(
        id: 'o1',
        studentId: studentId,
        reason: 'Family visit',
        fromDate: DateTime.now().subtract(const Duration(days: 2)),
        toDate: DateTime.now().add(const Duration(days: 1)),
        status: 'approved',
      ),
      Outpass(
        id: 'o2',
        studentId: studentId,
        reason: 'Medical appointment',
        fromDate: DateTime.now().add(const Duration(days: 3)),
        toDate: DateTime.now().add(const Duration(days: 4)),
        status: 'pending',
      ),
    ];
  }
}

