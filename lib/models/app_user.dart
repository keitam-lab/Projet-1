class AppUser {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String role; // 'admin', 'employee'
  final String companyId;
  final int totalPoints; // Gamification
  final List<String> badges; // Achievement badges
  final DateTime createdAt;

  AppUser({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.role = 'employee',
    required this.companyId,
    this.totalPoints = 0,
    this.badges = const [],
    required this.createdAt,
  });

  String get fullName => '$firstName $lastName';

  factory AppUser.fromFirestore(Map<String, dynamic> data, String id) {
    return AppUser(
      id: id,
      email: data['email'] as String? ?? '',
      firstName: data['first_name'] as String? ?? '',
      lastName: data['last_name'] as String? ?? '',
      role: data['role'] as String? ?? 'employee',
      companyId: data['company_id'] as String? ?? '',
      totalPoints: data['total_points'] as int? ?? 0,
      badges: (data['badges'] as List<dynamic>?)?.cast<String>() ?? [],
      createdAt: DateTime.parse(data['created_at'] as String? ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'email': email,
      'first_name': firstName,
      'last_name': lastName,
      'role': role,
      'company_id': companyId,
      'total_points': totalPoints,
      'badges': badges,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
