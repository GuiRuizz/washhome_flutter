import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/features/profile/presentation/widgets/avatar_crop.dart';

void main() {
  const image = Size(2000, 1000);

  test('no zoom, centred: the middle square of the image', () {
    expect(cropRect(image, 300, 1, Offset.zero), const Rect.fromLTWH(500, 0, 1000, 1000));
  });

  test('zoom 2 halves the square; dragging right shows the left side', () {
    expect(cropRect(image, 300, 2, Offset.zero), const Rect.fromLTWH(750, 250, 500, 500));
    // 150 screen px at scale 0.6 = 250 image px
    expect(cropRect(image, 300, 2, const Offset(150, 0)).left, 500);
  });

  test('offset is clamped so the image always covers the area', () {
    final clamped = clampOffset(image, 300, 1, const Offset(9999, 9999));
    expect(clamped, const Offset(150, 0));
    expect(cropRect(image, 300, 1, clamped).left, 0);
  });
}
