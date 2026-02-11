class VATDetail {
  final String id;
  final String invoiceId;
  final String supplier;
  final DateTime date;
  final double amountHT;
  final double vatAmount;
  final double vatRate;
  final String category;
  final bool isRecoverable;
  final String status; // 'recoverable', 'recovered', 'pending'

  VATDetail({
    required this.id,
    required this.invoiceId,
    required this.supplier,
    required this.date,
    required this.amountHT,
    required this.vatAmount,
    required this.vatRate,
    required this.category,
    this.isRecoverable = true,
    this.status = 'recoverable',
  });

  factory VATDetail.fromFirestore(Map<String, dynamic> data, String id) {
    return VATDetail(
      id: id,
      invoiceId: data['invoice_id'] as String? ?? '',
      supplier: data['supplier'] as String? ?? '',
      date: DateTime.parse(data['date'] as String? ?? DateTime.now().toIso8601String()),
      amountHT: (data['amount_ht'] as num?)?.toDouble() ?? 0.0,
      vatAmount: (data['vat_amount'] as num?)?.toDouble() ?? 0.0,
      vatRate: (data['vat_rate'] as num?)?.toDouble() ?? 20.0,
      category: data['category'] as String? ?? 'Autre',
      isRecoverable: data['is_recoverable'] as bool? ?? true,
      status: data['status'] as String? ?? 'recoverable',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'invoice_id': invoiceId,
      'supplier': supplier,
      'date': date.toIso8601String(),
      'amount_ht': amountHT,
      'vat_amount': vatAmount,
      'vat_rate': vatRate,
      'category': category,
      'is_recoverable': isRecoverable,
      'status': status,
    };
  }
}
