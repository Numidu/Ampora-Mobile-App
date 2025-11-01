import 'package:electric_app/provider/app_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import '../models/station.dart';

class TripPlannerScreen extends StatefulWidget {
  const TripPlannerScreen({Key? key}) : super(key: key);

  @override
  State<TripPlannerScreen> createState() => _TripPlannerScreenState();
}

class _TripPlannerScreenState extends State<TripPlannerScreen> {
  final TextEditingController _startController =
      TextEditingController(text: 'Colombo');
  final TextEditingController _endController =
      TextEditingController(text: 'Kandy');

  final MapController _mapController = MapController();
  final List<Marker> _markers = [];

  static const LatLng _initialCenter = LatLng(6.9271, 79.8612);

  void _showStationsOnMap(List<Station> stations) {
    final markers = stations.map((s) {
      return Marker(
        point: LatLng(s.lat, s.lng),
        width: 60,
        height: 60,
        child: const Icon(
          Icons.ev_station,
          color: Colors.green,
          size: 32,
        ),
      );
    }).toList();

    setState(() {
      _markers.clear();
      _markers.addAll(markers);
    });
  }

  void _planTrip() {
    final provider = Provider.of<AppProvider>(context, listen: false);
    _showStationsOnMap(provider.stations);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Recommended charging stops shown on map (mock)'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trip Planner')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _startController,
                        decoration: const InputDecoration(
                          labelText: 'Start',
                          prefixIcon: Icon(Icons.my_location),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _endController,
                        decoration: const InputDecoration(
                          labelText: 'Destination',
                          prefixIcon: Icon(Icons.location_on),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.route),
                        label: const Text('Plan Trip'),
                        onPressed: _planTrip,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: _initialCenter,
                initialZoom: 10,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.electric_app',
                ),
                MarkerLayer(markers: _markers),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
