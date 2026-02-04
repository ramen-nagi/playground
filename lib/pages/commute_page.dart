import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:sliding_up_panel/sliding_up_panel.dart';

class CommutePage extends StatelessWidget {
  const CommutePage({super.key});

  @override
  Widget build(BuildContext context) {
    final panelMaxHeight = MediaQuery.of(context).size.height * 0.8;

    return Scaffold(
      body: SlidingUpPanel(
        // Slidng Up Panel
        maxHeight: panelMaxHeight,
        minHeight: 140,
        panelSnapping: false,
        panelBuilder: (controller) => SlidingUpPanelWidget(
          controller: controller,
        ),

        // Map Tile Implementation
        body: MapTileWidget(),
      )
    );
  }
}

class MapTileWidget extends StatelessWidget {
  const MapTileWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: const LatLng(14.602204, 121.033367),
        initialZoom: 12,
        maxZoom: 19,
        minZoom: 12
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'Rafael Amparo contact:rafaelamparo18@gmail.com // for acedemic purposes',
        ),
        SimpleAttributionWidget(
          source: Text('OpenStreetMap Contributors'),
          alignment: Alignment.topLeft,
        ),
      ],
    );
  }
}

class SlidingUpPanelWidget extends StatelessWidget {
  final ScrollController controller;
  const SlidingUpPanelWidget({
    super.key, required this.controller
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(8),
      controller: controller,
      children: [
        inputLocation(),
        savedAddress(),
      ],
    );
  }

  Column inputLocation() {
    return Column(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Colors.grey,
            ),
            height: 4,
            width: 100,
          ),
          SizedBox(height: 8,),
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hint: Text('Enter Origin Location')
            ),
          ),
          SizedBox(height: 4),
          TextField(
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hint: Text('Enter Destination')
            ),
          ),
          SizedBox(height: 4,),
          
          //Use current location button
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: const Color.fromARGB(255, 219, 219, 219)
            ),
            height: 60,
            width: 200,
            child: Center(child: Text('Use Current Location')),
          ),
          SizedBox(height: 10,)
        ],
      );
  }
  
  Widget savedAddress() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Placeholder address # 1')
      ],
    );
  }


}