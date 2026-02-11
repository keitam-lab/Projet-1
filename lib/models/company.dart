class Company {
  final String id;
  final String name;
  final String siret;
  final String? address;
  final String? email;
  final String? phone;
  final String subscriptionPlan; // 'starter', 'pro', 'cabinet'
  final DateTime createdAt;
  final List<String> userIds;

  Company({
    required this.id,
    required this.name,
    required this.siret,
    this.address,
    this.email,
    this.phone,
    this.subscriptionPlan = 'starter',
    required this.createdAt,
    this.userIds = const [],
  });

  factory Company.fromFirestore(Map<String, dynamic> data, String id) {
    return Company(
      id: id,
      name: data['name'] as String? ?? '',
      siret: data['siret'] as String? ?? '',
      address: data['address'] as String?,
      email: data['email'] as String?,
      phone: data['phone'] as String?,
      subscriptionPlan: data['subscription_plan'] as String? ?? 'starter',
      createdAt: DateTime.parse(data['created_at'] as String? ?? DateTime.now().toIso8601String()),
      userIds: (data['user_ids'] as List<dynamic>?)?.cast<String>() ?? [],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'siret': siret,
      'address': address,
      'email': email,
      'phone': phone,
      'subscription_plan': subscriptionPlan,
      'created_at': createdAt.toIso8601String(),
      'user_ids': userIds,
    };
  }
}
