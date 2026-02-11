import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../charging/presentation/screens/scan_qr_screen.dart';
import '../widgets/station_details_sheet.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  // Mock EV Points (UK Locations)
  final List<EvPoint> _points = [
    EvPoint(id: '1', lat: 51.5074, lng: -0.1278, name: 'London Central Hub', address: '123 Oxford Street, London', status: EvPointStatus.available),
    EvPoint(id: '2', lat: 53.4808, lng: -2.2426, name: 'Manchester Piccadilly', address: 'Piccadilly Gardens, Manchester', status: EvPointStatus.busy),
    EvPoint(id: '3', lat: 52.4862, lng: -1.8904, name: 'Birmingham Bullring', address: 'Bullring Shopping Centre, Birmingham', status: EvPointStatus.available),
    EvPoint(id: '4', lat: 51.4545, lng: -2.5879, name: 'Bristol Cabot', address: 'Cabot Circus, Bristol', status: EvPointStatus.available),
    EvPoint(id: '5', lat: 55.8642, lng: -4.2518, name: 'Glasgow City', address: 'Buchanan Street, Glasgow', status: EvPointStatus.offline),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            options: const MapOptions(
              initialCenter: LatLng(52.5, -1.9), // Center of UK roughly
              initialZoom: 6.5,
              interactionOptions: InteractionOptions(
                 flags: InteractiveFlag.all & ~InteractiveFlag.rotate, 
              ),
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.evpoint.app',
                // Using a dark filter for map to match app theme
                tileBuilder: (context, widget, tile) {
                  return ColorFiltered(
                    colorFilter: const ColorFilter.mode(
                      Colors.black54, 
                      BlendMode.dstATop, // Dim the light map
                    ), 
                    child: ColorFiltered(
                        colorFilter: const ColorFilter.mode(
                            Color(0xFF1E293B), BlendMode.saturation), // Desaturate
                        child: widget),
                  );
                },
              ),
              MarkerLayer(
                markers: _points.map((point) {
                  return Marker(
                    point: LatLng(point.lat, point.lng),
                    width: 40,
                    height: 40,
                    child: GestureDetector(
                      onTap: () => _showPointDetails(context, point),
                      child: Container(
                        decoration: BoxDecoration(
                          color: _getStatusColor(point.status),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: _getStatusColor(point.status).withValues(alpha: 0.5),
                              blurRadius: 10,
                            )
                          ],
                        ),
                        child: Icon(
                          Icons.charging_station_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
          
          // Search overlay
          Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.search, color: AppColors.textSecondary),
                title: const Text('Find a charge point...', style: TextStyle(color: AppColors.textSecondary)),
                trailing: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: AppColors.surfaceHighlight,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.filter_list),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(EvPointStatus status) {
    switch (status) {
      case EvPointStatus.available:
        return AppColors.success;
      case EvPointStatus.busy:
        return AppColors.warning;
      case EvPointStatus.offline:
        return AppColors.error;
    }
  }

  void _showPointDetails(BuildContext context, EvPoint point) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => StationDetailsSheet(
        stationName: point.name,
        address: point.address,
      ),
    );
  }

  Widget _buildInfoBadge(String text, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.surfaceHighlight),
      ),
      child: Column(
        children: [
          Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

enum EvPointStatus { available, busy, offline }

class EvPoint {
  final String id;
  final double lat;
  final double lng;
  final String name;
  final String address;
  final EvPointStatus status;

  EvPoint({
    required this.id,
    required this.lat,
    required this.lng,
    required this.name,
    required this.address,
    required this.status,
  });
}
