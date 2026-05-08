class ScanResultModel {
  final bool success;
  final String message;
  final String? barcode;
  final String? kendaraan;
  final String? jenisbbm;
  final String? volume;
  final String? timestamp;

  ScanResultModel({
    required this.success,
    required this.message,
    this.barcode,
    this.kendaraan,
    this.jenisbbm,
    this.volume,
    this.timestamp,
  });

  factory ScanResultModel.fromJson(Map<String, dynamic> json) {
    return ScanResultModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      barcode: json['barcode']?.toString(),
      kendaraan: json['kendaraan']?.toString(),
      jenisbbm: json['jenis_bbm']?.toString(),
      volume: json['volume']?.toString(),
      timestamp: json['timestamp']?.toString(),
    );
  }
}
