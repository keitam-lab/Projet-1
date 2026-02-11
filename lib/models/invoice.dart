class Invoice {
  final String id;
  final String supplier;
  final String invoiceNumber;
  final DateTime date;
  final double amountHT;
  final double amountTTC;
  final double vat;
  final String category;
  final String status; // 'pending', 'validated', 'exported'
  final String? imageUrl;
  final String companyId;
  final String userId;
  final DateTime createdAt;

  Invoice({
    required this.id,
    required this.supplier,
    required this.invoiceNumber,
    required this.date,
    required this.amountHT,
    required this.amountTTC,
    required this.vat,
    required this.category,
    this.status = 'pending',
    this.imageUrl,
    required this.companyId,
    required this.userId,
    required this.createdAt,
  });

  factory Invoice.fromFirestore(Map<String, dynamic> data, String id) {
    return Invoice(
      id: id,
      supplier: data['supplier'] as String? ?? '',
      invoiceNumber: data['invoice_number'] as String? ?? '',
      date: DateTime.parse(data['date'] as String? ?? DateTime.now().toIso8601String()),
      amountHT: (data['amount_ht'] as num?)?.toDouble() ?? 0.0,
      amountTTC: (data['amount_ttc'] as num?)?.toDouble() ?? 0.0,
      vat: (data['vat'] as num?)?.toDouble() ?? 0.0,
      category: data['category'] as String? ?? 'Autre',
      status: data['status'] as String? ?? 'pending',
      imageUrl: data['image_url'] as String?,
      companyId: data['company_id'] as String? ?? '',
      userId: data['user_id'] as String? ?? '',
      createdAt: DateTime.parse(data['created_at'] as String? ?? DateTime.now().toIso8601String()),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'supplier': supplier,
      'invoice_number': invoiceNumber,
      'date': date.toIso8601String(),
      'amount_ht': amountHT,
      'amount_ttc': amountTTC,
      'vat': vat,
      'category': category,
      'status': status,
      'image_url': imageUrl,
      'company_id': companyId,
      'user_id': userId,
      'created_at': createdAt.toIso8601String(),
    };
  }

  double get vatRate => amountHT > 0 ? (vat / amountHT) * 100 : 0;
}
