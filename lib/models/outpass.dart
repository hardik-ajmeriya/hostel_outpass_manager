/// Outpass request model.
class Outpass {
  final String id;
  final String studentId;
  final String reason;
  final DateTime fromDate;
  final DateTime toDate;
  final String status; // 'pending'|'approved'|'rejected'

  const Outpass({
    required this.id,
    required this.studentId,
    required this.reason,
    required this.fromDate,
    required this.toDate,
    required this.status,
  });
}

