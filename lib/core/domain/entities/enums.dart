import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../theme/app_colors.dart';

@JsonEnum(valueField: 'value')
enum VehicleType {
  @JsonValue('hatch')
  hatch('hatch', 'Hatch', 1.0),
  @JsonValue('sedan')
  sedan('sedan', 'Sedan', 1.15),
  @JsonValue('suv')
  suv('suv', 'SUV', 1.3),
  @JsonValue('pickup')
  pickup('pickup', 'Pickup', 1.4),
  @JsonValue('van')
  van('van', 'Van', 1.5);

  const VehicleType(this.value, this.label, this.multiplier);

  final String value;
  final String label;
  final double multiplier;
}

@JsonEnum(valueField: 'value')
enum OrderStatus {
  @JsonValue('requested')
  requested('requested', 'Solicitado'),
  @JsonValue('accepted')
  accepted('accepted', 'Aceito'),
  @JsonValue('onTheWay')
  onTheWay('onTheWay', 'A caminho'),
  @JsonValue('arrived')
  arrived('arrived', 'Chegou'),
  @JsonValue('washing')
  washing('washing', 'Lavando'),
  @JsonValue('completed')
  completed('completed', 'Concluído'),
  @JsonValue('cancelled')
  cancelled('cancelled', 'Cancelado'),
  @JsonValue('expired')
  expired('expired', 'Expirado');

  const OrderStatus(this.value, this.label);

  final String value;
  final String label;

  static const progression = [
    requested,
    accepted,
    onTheWay,
    arrived,
    washing,
    completed,
  ];

  bool get isActive =>
      this == requested ||
      this == accepted ||
      this == onTheWay ||
      this == arrived ||
      this == washing;

  bool get isFinished => this == completed || this == cancelled || this == expired;

  OrderStatus? get next {
    final index = progression.indexOf(this);
    if (index < 0 || index == progression.length - 1) return null;
    return progression[index + 1];
  }

  int get progressIndex {
    final index = progression.indexOf(this);
    return index < 0 ? 0 : index;
  }

  Color get color => switch (this) {
        completed => AppColors.success,
        cancelled || expired => AppColors.error,
        requested => AppColors.warning,
        _ => AppColors.primary,
      };
}

@JsonEnum(valueField: 'value')
enum PaymentMethod {
  @JsonValue('pix')
  pix('pix', 'Pix'),
  @JsonValue('creditCard')
  creditCard('creditCard', 'Cartão de crédito'),
  // Old orders only: cash is no longer offered.
  @JsonValue('cash')
  cash('cash', 'Dinheiro');

  const PaymentMethod(this.value, this.label);
  final String value;
  final String label;
}

@JsonEnum(valueField: 'value')
enum AddressKind {
  @JsonValue('home')
  home('home', 'Casa'),
  @JsonValue('work')
  work('work', 'Trabalho'),
  @JsonValue('other')
  other('other', 'Outro');

  const AddressKind(this.value, this.label);
  final String value;
  final String label;
}

@JsonEnum(valueField: 'value')
enum ThemePreference {
  @JsonValue('system')
  system('system', 'Sistema'),
  @JsonValue('light')
  light('light', 'Claro'),
  @JsonValue('dark')
  dark('dark', 'Escuro');

  const ThemePreference(this.value, this.label);
  final String value;
  final String label;
}
