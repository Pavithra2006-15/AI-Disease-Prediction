import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';


class GeoLocPage extends StatefulWidget {
  const GeoLocPage({super.key});

  @override
  State<GeoLocPage> createState() =>
      _GeoLocPageState();
}

class _GeoLocPageState
    extends State<GeoLocPage> {

  GoogleMapController? mapController;

  LatLng currentPosition =
  const LatLng(11.3410, 77.8940);

  @override
  void initState() {
    super.initState();
    getCurrentLocation();
  }

  Future<void> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled =
    await Geolocator
        .isLocationServiceEnabled();

    if (!serviceEnabled) {
      return;
    }

    permission =
    await Geolocator
        .checkPermission();

    if (permission ==
        LocationPermission.denied) {
      permission =
      await Geolocator
          .requestPermission();
    }

    if (permission ==
        LocationPermission
            .deniedForever) {
      return;
    }

    Position position =
    await Geolocator
        .getCurrentPosition(
      desiredAccuracy:
      LocationAccuracy.high,
    );

    setState(() {
      currentPosition = LatLng(
        position.latitude,
        position.longitude,
      );
    });

    mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(
        currentPosition,
        16,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        const Text("Current Location"),
      ),
      body: GoogleMap(
        initialCameraPosition:
        CameraPosition(
          target: currentPosition,
          zoom: 14,
        ),
        myLocationEnabled: true,
        myLocationButtonEnabled:
        true,
        onMapCreated:
            (controller) {
          mapController =
              controller;
        },
        markers: {
          Marker(
            markerId:
            const MarkerId(
                "current"),
            position:
            currentPosition,
            infoWindow:
            const InfoWindow(
              title: "You are here",
            ),
          ),
        },
      ),
    );
  }
}