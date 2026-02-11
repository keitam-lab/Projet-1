class Expense {
  final String id;
  final String title;
  final String description;
  final double amount;
  final String category;
  final DateTime date;
  final String status; // 'pending', 'approved', 'rejected'
  final String? receiptUrl;
  final String companyId;
  final String userId;
  final int? points; // Gamification points
  final DateTime createdAt;

  Expense({
    required this.id,
    required this.title,
    this.description = '',
    required this.amount,
    required this.category,
    required this.date,
    this.status = 'pending',
    this.receiptUrl,
    required this.companyId,
    required this.userId,
    this.points,
    required this.createdAt,
  });

  factory Expense.fromFirestore(Map<String, dynamic> data, String id) {
    return Expense(
      id: id,
      title: data['title'] as String? ?? '',
      description: data['description'] as String? ?? '',
      amount: (data['amount'] as num?)?.toDouble() ?? 0.0,
      category: data['category'] as String? ?? 'Autre',
      date: DateTime.parse(data['date'] as String? ?? DateTime.now().toIso8601String()),
      status: data['status'] as String? ?? 'pending',
      receiptUrl: data['receipt_url'] as String?,
      companyId: data['company_id'] as String? ?? '',
      userId: data['user_id'] as String? ?? '',
      points: data['points'] as int?,
      createdAt: DateTime.parse(data['created_at'] as String? ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
      'status': status,
      'receipt_url': receiptUrl,
      'company_id': companyId,
      'user_id': userId,
      'points': points,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
