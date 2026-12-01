// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:intl/intl.dart';

class DirectDisposalLogModel {
  final String id;
  final String customerName;
  final String phone;
  final String customerAddress;
  final String localBody;
  final String disposalType;
  final String wasteType;
  final String wasteDescription;
  final double weight;
  final double rate;
  final double gstRatePercent;
  final double gstAmount;
  final double totalAmount;
  final String paymentMethod;
  final String paymentStatus;
  final String formattedDate;
  final String? recordedBy;
  final DateTime? createdAt;
  final int bagCount;

  const DirectDisposalLogModel({
    required this.id,
    required this.customerName,
    required this.phone,
    required this.customerAddress,
    required this.localBody,
    required this.disposalType,
    required this.wasteType,
    required this.wasteDescription,
    required this.weight,
    required this.rate,
    required this.gstRatePercent,
    required this.gstAmount,
    required this.totalAmount,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.formattedDate,
    this.recordedBy,
    this.createdAt,
    this.bagCount = 0,
  });

  bool get isPaid => paymentStatus.toUpperCase() == 'PAID';

  DateTime? get dateValue {
    if (createdAt != null) return createdAt;
    try {
      return DateFormat('dd MMM yyyy, hh:mm a').parse(formattedDate);
    } catch (_) {
      try {
        return DateFormat('dd MMM yyyy').parse(formattedDate);
      } catch (_) {
        return null;
      }
    }
  }

  factory DirectDisposalLogModel.fromJson(Map<String, dynamic> json) {
    final parsedWeight =
        double.tryParse(json['weight']?.toString() ?? '') ?? 0.0;
    final parsedRate = double.tryParse(
            (json['disposal_rate'] ?? json['rate'])?.toString() ?? '') ??
        0.0;
    final parsedSubtotal =
        double.tryParse(json['subtotal']?.toString() ?? '') ??
            (parsedWeight * parsedRate);
    final parsedGstAmount =
        double.tryParse(json['gst_amount']?.toString() ?? '') ?? 0.0;
    final parsedTotalAmount =
        double.tryParse(json['total_amount']?.toString() ?? '') ??
            (parsedSubtotal + parsedGstAmount);
    final parsedGstPercent = parsedSubtotal > 0
        ? ((parsedGstAmount / parsedSubtotal) * 100).roundToDouble()
        : 5.0;

    final dateStr = json['disposal_date']?.toString() ??
        json['created_at']?.toString() ??
        '';
    final timeStr = json['disposal_time']?.toString() ?? '';

    DateTime? parsedCreatedAt;
    if (json['created_at'] != null) {
      try {
        parsedCreatedAt =
            DateTime.parse(json['created_at'].toString()).toLocal();
      } catch (_) {}
    }
    if (parsedCreatedAt == null && dateStr.isNotEmpty) {
      try {
        parsedCreatedAt = DateTime.parse(
            '$dateStr ${timeStr.isNotEmpty ? timeStr : "00:00:00"}');
      } catch (_) {}
    }

    String formattedDate = '';
    if (parsedCreatedAt != null) {
      formattedDate =
          DateFormat('dd MMM yyyy, hh:mm a').format(parsedCreatedAt);
    } else if (dateStr.isNotEmpty) {
      formattedDate = dateStr;
    } else {
      parsedCreatedAt = DateTime.now();
      formattedDate =
          DateFormat('dd MMM yyyy, hh:mm a').format(parsedCreatedAt);
    }

    final parsedBagCount = int.tryParse(json['bag_count']?.toString() ?? '') ??
        int.tryParse(json['bags_count']?.toString() ?? '') ??
        int.tryParse(json['bags_used']?.toString() ?? '') ??
        int.tryParse(json['bag_quantity']?.toString() ?? '') ??
        (json['bag_count'] as num?)?.toInt() ??
        (json['bags_count'] as num?)?.toInt() ??
        (json['bags_used'] as num?)?.toInt() ??
        0;

    return DirectDisposalLogModel(
      id: json['id']?.toString() ?? '',
      customerName: json['customer_name']?.toString() ?? '',
      phone: (json['customer_phone'] ?? json['phone'])?.toString() ?? '',
      customerAddress:
          (json['customer_address'] ?? json['address'])?.toString() ?? '',
      localBody: json['local_body']?.toString() ?? '',
      disposalType:
          (json['disposal_type'] ?? 'direct').toString().toUpperCase(),
      wasteType: json['waste_type']?.toString() ?? '',
      wasteDescription: json['waste_description']?.toString() ?? '',
      weight: parsedWeight,
      rate: parsedRate,
      gstRatePercent: parsedGstPercent,
      gstAmount: parsedGstAmount,
      totalAmount: parsedTotalAmount,
      paymentMethod:
          (json['payment_method'] ?? 'CASH').toString().toUpperCase(),
      paymentStatus:
          (json['payment_status'] ?? 'Paid').toString().toUpperCase(),
      formattedDate: formattedDate,
      recordedBy: json['recorded_by']?.toString(),
      createdAt: parsedCreatedAt,
      bagCount: parsedBagCount,
    );
  }
}

class MunicipalityModel {
  final int id;
  final String name;
  final String localbodyType;
  final int? district;
  final double rate;

  const MunicipalityModel({
    required this.id,
    required this.name,
    required this.localbodyType,
    this.district,
    this.rate = 0.0,
  });

  factory MunicipalityModel.fromJson(Map<String, dynamic> json) {
    return MunicipalityModel(
      id: int.tryParse(json['id']?.toString() ?? '') ?? 0,
      name: json['name']?.toString().trim() ?? '',
      localbodyType: json['localbody_type']?.toString().trim() ?? '',
      district: int.tryParse(json['district']?.toString() ?? ''),
      rate: double.tryParse(json['rate']?.toString() ?? '') ?? 0.0,
    );
  }
}
