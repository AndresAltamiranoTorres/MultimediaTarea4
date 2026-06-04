import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:qr_scan/models/scan_model.dart';

class MapaScreen extends StatefulWidget {
  const MapaScreen({Key? key}) : super(key: key);

  @override
  State<MapaScreen> createState() => _MapaScreenState();
}

class _MapaScreenState extends State<MapaScreen> {
  final Completer<GoogleMapController> _controller = Completer();

  MapType _mapType = MapType.normal;

  final Set<Marker> _markers = {};

  bool _markerInicialCreado = false;

  void _resetMarkers(double lat, double lng) {
    setState(() {
      _markers.clear();

      _markers.add(
        Marker(
          markerId: const MarkerId('geo-location'),
          position: LatLng(lat, lng),
          infoWindow: InfoWindow(
            title: 'Ubicación escaneada',
            snippet: '$lat, $lng',
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final ScanModel scan =
        ModalRoute.of(context)!.settings.arguments as ScanModel;

    final coords = scan.valor.substring(4).split(',');

    final double lat = double.parse(coords[0]);
    final double lng = double.parse(coords[1]);

    final CameraPosition puntoInicial = CameraPosition(
      target: LatLng(lat, lng),
      zoom: 17.5,
      tilt: 50,
    );

    // Crear marcador principal solo una vez
    if (!_markerInicialCreado) {
      _markers.add(
        Marker(
          markerId: const MarkerId('geo-location'),
          position: LatLng(lat, lng),
          infoWindow: InfoWindow(
            title: 'Ubicación escaneada',
            snippet: '$lat, $lng',
          ),
        ),
      );

      _markerInicialCreado = true;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mapa'),
        actions: [
          // Borrar marcadores añadidos
          IconButton(
            icon: const Icon(Icons.delete),
            tooltip: 'Eliminar marcadores',
            onPressed: () {
              _resetMarkers(lat, lng);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Marcadores eliminados'),
                ),
              );
            },
          ),

          // Cambiar tipo de mapa
          PopupMenuButton<MapType>(
            icon: const Icon(Icons.layers),
            onSelected: (tipo) {
              setState(() {
                _mapType = tipo;
              });
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: MapType.normal,
                child: Text('Normal'),
              ),
              PopupMenuItem(
                value: MapType.satellite,
                child: Text('Satélite'),
              ),
              PopupMenuItem(
                value: MapType.hybrid,
                child: Text('Híbrido'),
              ),
              PopupMenuItem(
                value: MapType.terrain,
                child: Text('Terreno'),
              ),
            ],
          ),
        ],
      ),

      body: GoogleMap(
        mapType: _mapType,
        myLocationButtonEnabled: false,
        markers: _markers,
        initialCameraPosition: puntoInicial,

        onMapCreated: (GoogleMapController controller) {
          if (!_controller.isCompleted) {
            _controller.complete(controller);
          }
        },

        // Añadir marcador al tocar el mapa
        onTap: (LatLng posicion) {
          setState(() {
            _markers.add(
              Marker(
                markerId: MarkerId(
                  '${posicion.latitude}_${posicion.longitude}',
                ),
                position: posicion,
                infoWindow: const InfoWindow(
                  title: 'Marcador añadido',
                ),
              ),
            );
          });

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Lat: ${posicion.latitude.toStringAsFixed(6)} | '
                'Lng: ${posicion.longitude.toStringAsFixed(6)}',
              ),
              duration: const Duration(seconds: 2),
            ),
          );
        },
      ),

      // Recentrar mapa
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.location_searching),
        onPressed: () async {
          final controller = await _controller.future;

          controller.animateCamera(
            CameraUpdate.newCameraPosition(
              puntoInicial,
            ),
          );
        },
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }
}
