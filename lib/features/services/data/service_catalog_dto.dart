import '../../../../core/domain/entities/wash_service.dart';
import '../domain/repositories/service_repository.dart';

/// DTO for assets/mock/services.json.
class ServiceCatalogDto {
  const ServiceCatalogDto(this.json);

  final Map<String, dynamic> json;

  factory ServiceCatalogDto.fromJson(Map<String, dynamic> json) =>
      ServiceCatalogDto(json);

  ServiceCatalog toDomain() {
    final services = (json['services'] as List<dynamic>)
        .map((e) => WashService.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
    final addOns = (json['addOns'] as List<dynamic>)
        .map((e) => AddOn.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
    final multipliers = (json['vehicleMultipliers'] as Map<String, dynamic>).map(
      (key, value) => MapEntry(key, (value as num).toDouble()),
    );
    final coupons = (json['coupons'] as Map<String, dynamic>).map(
      (key, value) => MapEntry(key, (value as num).toDouble()),
    );
    return ServiceCatalog(
      services: services,
      addOns: addOns,
      multipliers: multipliers,
      coupons: coupons,
    );
  }
}
