import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

const _outSize = 512; // saved photo, px
const _maxZoom = 4.0;

/// Square of the image seen through a crop area of [area] px, in image pixels.
/// [offset] is the image centre minus the area centre, in screen px.
/// Same maths in washhome_react (avatar-crop.tsx).
Rect cropRect(Size image, double area, double zoom, Offset offset) {
  final scale = area / math.min(image.width, image.height) * zoom;
  final size = area / scale;
  return Rect.fromLTWH(
    image.width / 2 - offset.dx / scale - size / 2,
    image.height / 2 - offset.dy / scale - size / 2,
    size,
    size,
  );
}

/// Keeps the image covering the whole crop area.
Offset clampOffset(Size image, double area, double zoom, Offset offset) {
  final scale = area / math.min(image.width, image.height) * zoom;
  final maxX = (image.width * scale - area) / 2;
  final maxY = (image.height * scale - area) / 2;
  return Offset(offset.dx.clamp(-maxX, maxX), offset.dy.clamp(-maxY, maxY));
}

/// Opens the crop screen; returns the cropped PNG, or null when cancelled.
Future<Uint8List?> cropAvatar(BuildContext context, Uint8List bytes) async {
  final image = await decodeImageFromList(bytes);
  if (!context.mounted) return null;
  return Navigator.of(context).push<Uint8List>(
    MaterialPageRoute(fullscreenDialog: true, builder: (_) => _AvatarCropPage(image)),
  );
}

class _AvatarCropPage extends StatefulWidget {
  const _AvatarCropPage(this.image);

  final ui.Image image;

  @override
  State<_AvatarCropPage> createState() => _AvatarCropPageState();
}

class _AvatarCropPageState extends State<_AvatarCropPage> {
  double _zoom = 1;
  double _startZoom = 1;
  Offset _offset = Offset.zero;
  double _area = 300;
  bool _saving = false;

  Size get _size => Size(widget.image.width.toDouble(), widget.image.height.toDouble());

  void _set({double? zoom, Offset? offset}) => setState(() {
        _zoom = (zoom ?? _zoom).clamp(1.0, _maxZoom);
        _offset = clampOffset(_size, _area, _zoom, offset ?? _offset);
      });

  Future<void> _done() async {
    setState(() => _saving = true);
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawImageRect(
      widget.image,
      cropRect(_size, _area, _zoom, _offset),
      const Rect.fromLTWH(0, 0, _outSize + 0.0, _outSize + 0.0),
      Paint()..filterQuality = FilterQuality.high,
    );
    final out = await recorder.endRecording().toImage(_outSize, _outSize);
    final png = await out.toByteData(format: ui.ImageByteFormat.png);
    if (mounted) Navigator.pop(context, png!.buffer.asUint8List());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: const Text('Ajustar foto'),
        actions: [
          TextButton(
            onPressed: _saving ? null : _done,
            child: const Text('Usar foto', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: LayoutBuilder(builder: (context, constraints) {
                _area = math.min(constraints.maxWidth, constraints.maxHeight) - 32;
                return Center(
                  child: Listener(
                    // mouse wheel (web, desktop)
                    onPointerSignal: (e) {
                      if (e is PointerScrollEvent) _set(zoom: _zoom * (e.scrollDelta.dy < 0 ? 1.1 : 1 / 1.1));
                    },
                    child: GestureDetector(
                      onScaleStart: (_) => _startZoom = _zoom,
                      onScaleUpdate: (d) => _set(zoom: _startZoom * d.scale, offset: _offset + d.focalPointDelta),
                      child: CustomPaint(
                        size: Size.square(_area),
                        painter: _CropPainter(widget.image, cropRect(_size, _area, _zoom, _offset)),
                      ),
                    ),
                  ),
                );
              }),
            ),
            const Text(
              'Arraste para posicionar e use o zoom.\nO círculo mostra como a foto vai ficar.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Row(
                children: [
                  const Icon(Icons.zoom_out, color: Colors.white70),
                  Expanded(
                    child: Slider(
                      value: _zoom,
                      min: 1,
                      max: _maxZoom,
                      label: 'Zoom',
                      semanticFormatterCallback: (v) => 'Zoom ${v.toStringAsFixed(1)}x',
                      onChanged: (v) => _set(zoom: v),
                    ),
                  ),
                  const Icon(Icons.zoom_in, color: Colors.white70),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CropPainter extends CustomPainter {
  _CropPainter(this.image, this.src);

  final ui.Image image;
  final Rect src;

  @override
  void paint(Canvas canvas, Size size) {
    final area = Offset.zero & size;
    canvas.drawImageRect(image, src, area, Paint()..filterQuality = FilterQuality.medium);
    // Dims what falls outside the round avatar.
    canvas.drawPath(
      Path()
        ..fillType = PathFillType.evenOdd
        ..addRect(area)
        ..addOval(area),
      Paint()..color = Colors.black54,
    );
    canvas.drawOval(
      area.deflate(1),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..color = Colors.white70,
    );
  }

  @override
  bool shouldRepaint(_CropPainter old) => old.src != src || old.image != image;
}
