import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  bool _mapReady = false;
  LatLng? _position;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _getLocation();
  }

  Future<void> _getLocation() async {
    try {
      final response = await http.get(Uri.parse("https://ipapi.co/json/"));
      if (!mounted) return;
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (!mounted) return;
        setState(() {
          _position = LatLng(
            (data["latitude"] as num).toDouble(),
            (data["longitude"] as num).toDouble(),
          );
          _loading = false;
        });
      }
    } catch (e) {
      if (!mounted) return; // وهذا
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.green),
      );
    }

    if (_position == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_off, size: 60, color: Colors.grey),
            const SizedBox(height: 16),
            const Text("Could not get location"),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() => _loading = true);
                _getLocation();
              },
              child: const Text("Retry"),
            ),
          ],
        ),
      );
    }

    return Stack(
      children: [
        if (!_mapReady)
          Container(
            color: const Color(0xFFF1F8E9),
            child: const Center(
              child: CircularProgressIndicator(color: Colors.green),
            ),
          ),
        AnimatedOpacity(
          opacity: _mapReady ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 400),
          child: FlutterMap(
            options: MapOptions(
              initialCenter: _position!,
              initialZoom: 16,
              onMapReady: () {
                if (mounted) setState(() => _mapReady = true);
              },
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.my_taxi',
                tileDisplay: const TileDisplay.fadeIn(
                  duration: Duration(milliseconds: 500),
                ),
                errorTileCallback: (tile, error, stackTrace) {
                  debugPrint('Tile error: $error');
                },
              ),
              MarkerLayer(
                markers: [
                  Marker(
                    point: _position!,
                    width: 50,
                    height: 50,
                    child: const Icon(
                      Icons.location_pin,
                      size: 45,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
