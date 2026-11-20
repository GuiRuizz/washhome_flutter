import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_button.dart';

/// Map with a fixed center pin. Moving the map chooses the central point.
class MapPicker extends StatefulWidget {
  const MapPicker({super.key, required this.initial, required this.onChanged});

  final LatLng initial;
  final ValueChanged<LatLng> onChanged;

  @override
  State<MapPicker> createState() => _MapPickerState();
}

class _MapPickerState extends State<MapPicker> {
  late final MapController _controller;
  late LatLng _center;

  @override
  void initState() {
    super.initState();
    _controller = MapController();
    _center = widget.initial;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: FlutterMap(
              mapController: _controller,
              options: MapOptions(
                initialCenter: widget.initial,
                initialZoom: 16,
                onMapReady: () {
                  // Keep the pin centered when the map moves.
                  _controller.mapEventStream.listen((event) {
                    final center = _controller.camera.center;
                    if (center != _center && mounted) {
                      setState(() => _center = center);
                    }
                  });
                },
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.washhome.app',
                ),
              ],
            ),
          ),
          const Center(
            child: Padding(
              padding: EdgeInsets.only(bottom: 32),
              child: Icon(Icons.location_pin, size: 44, color: AppColors.primary),
            ),
          ),
          Positioned(
            left: 12,
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${_center.latitude.toStringAsFixed(5)}, ${_center.longitude.toStringAsFixed(5)}',
                style: const TextStyle(fontSize: 11, color: AppColors.black),
              ),
            ),
          ),
          Positioned(
            right: 12,
            bottom: 12,
            child: WHButton(
              label: 'Usar ponto',
              expanded: false,
              height: 40,
              icon: Icon(PhosphorIcons.check, size: 16, color: AppColors.white),
              onPressed: () {
                widget.onChanged(_center);
                Navigator.of(context).maybePop();
              },
            ),
          ),
        ],
      ),
    );
  }
}
