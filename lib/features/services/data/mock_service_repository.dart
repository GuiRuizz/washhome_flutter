import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../../core/domain/entities/order.dart' show TimeSlot;
import '../domain/repositories/service_repository.dart';
import 'service_catalog_dto.dart';

class MockServiceRepository implements ServiceRepository {
  ServiceCatalog? _cached;

  @override
  Future<ServiceCatalog> getCatalog() async {
    final cached = _cached;
    if (cached != null) return cached;
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final raw = await rootBundle.loadString('assets/mock/services.json');
    final catalog = ServiceCatalogDto.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    ).toDomain();
    _cached = catalog;
    return catalog;
  }

  @override
  Future<List<TimeSlot>> getTimeSlots(DateTime date) async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final now = DateTime.now();
    final slots = <TimeSlot>[];
    for (var hour = 8; hour <= 18; hour++) {
      final start = DateTime(date.year, date.month, date.day, hour);
      final isPast = start.isBefore(now.add(const Duration(hours: 2)));
      final closedOnSunday = date.weekday == DateTime.sunday;
      final randomBusy = (date.day + hour) % 7 == 0;
      slots.add(
        TimeSlot(
          start: start,
          available: !isPast && !closedOnSunday && !randomBusy,
        ),
      );
    }
    return slots;
  }
}
