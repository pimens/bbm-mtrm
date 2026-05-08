class HistoryModel {
  final int? id;
  final String barcode;
  final String? kendaraan;
  final String? jenisbbm;
  final String? volume;
  final String? status;
  final String? timestamp;

  HistoryModel({
    this.id,
    required this.barcode,
    this.kendaraan,
    this.jenisbbm,
    this.volume,
    this.status,
    this.timestamp,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? ''),
      barcode: json['barcode']?.toString() ?? '',
      kendaraan: json['kendaraan']?.toString(),
      jenisbbm: json['jenis_bbm']?.toString(),
      volume: json['volume']?.toString(),
      status: json['status']?.toString(),
      timestamp: json['timestamp']?.toString(),
    );
  }
}
