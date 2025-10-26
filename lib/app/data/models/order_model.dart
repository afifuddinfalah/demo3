class OrderModel {
  final String id;
  final String name;
  final String email;
  final String typeOrder;
  final DateTime tanggalOrder;
  final DateTime tanggalSelesai;

  OrderModel({
    required this.id,
    required this.name,
    required this.email,
    required this.typeOrder,
    required this.tanggalOrder,
    required this.tanggalSelesai,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      typeOrder: json['typeOrder'] ?? '',
      tanggalOrder: DateTime.parse(json['tanggalOrder']),
      tanggalSelesai: DateTime.parse(json['tanggalSelesai']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'typeOrder': typeOrder,
      'tanggalOrder': tanggalOrder.toIso8601String(),
      'tanggalSelesai': tanggalSelesai.toIso8601String(),
    };
  }
}
