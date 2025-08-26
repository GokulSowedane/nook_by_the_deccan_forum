import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:nook_by_the_deccan_forum/core/constants/style.dart';

class SelectMeetingLocationMapPage extends StatefulWidget {
  final LatLng? initialLocation;
  const SelectMeetingLocationMapPage({super.key, this.initialLocation});

  @override
  State<SelectMeetingLocationMapPage> createState() =>
      _SelectMeetingLocationMapPageState();
}

class _SelectMeetingLocationMapPageState
    extends State<SelectMeetingLocationMapPage> {
  LatLng? _pickedLocation;
  String? _address;
  bool _loadingAddress = false;

  @override
  void initState() {
    super.initState();
    _pickedLocation =
        widget.initialLocation ??
        const LatLng(51.509865, -0.118092); // Default: India
    _getAddress(_pickedLocation!);
  }

  Future<void> _getAddress(LatLng latLng) async {
    setState(() => _loadingAddress = true);
    try {
      final placemarks = await placemarkFromCoordinates(
        latLng.latitude,
        latLng.longitude,
      );
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        setState(() {
          _address = [
            place.name,
            place.locality,
            place.administrativeArea,
            place.country,
          ].where((e) => e != null && e.toString().isNotEmpty).join(', ');
        });
      } else {
        setState(() => _address = null);
      }
    } catch (e) {
      setState(() => _address = null);
    }
    setState(() => _loadingAddress = false);
  }

  void _onMapTap(LatLng latLng) {
    setState(() {
      _pickedLocation = latLng;
      _address = null;
    });
    _getAddress(latLng);
  }

  void _onConfirm() {
    Navigator.pop(context, {
      'latLng': _pickedLocation,
      'address':
          _address ??
          '${_pickedLocation!.latitude}, ${_pickedLocation!.longitude}',
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Location')),
      body: Column(
        children: [
          Expanded(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(
                target: _pickedLocation!,
                zoom: 12,
              ),
              markers: {
                Marker(
                  markerId: const MarkerId('picked-location'),
                  position: _pickedLocation!,
                ),
              },
              onTap: _onMapTap,
              myLocationButtonEnabled: true,
              zoomControlsEnabled: true,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              bottom: 100.0,
              left: 15,
              right: 15,
              top: 15,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  "Selected Location",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                _loadingAddress
                    ? const Center(child: CircularProgressIndicator())
                    : Text(
                      _address ?? 'No address found',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                const SizedBox(height: 50),
                ElevatedButton.icon(
                  icon: const Icon(Icons.check),
                  style: elevatedButtonstyle,
                  label: const Text('Confirm Location'),
                  onPressed: _pickedLocation != null ? _onConfirm : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
