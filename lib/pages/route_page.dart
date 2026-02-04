import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class RoutePage extends StatelessWidget {
  const RoutePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          MapTileWidget(),
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: SearchBar(
              leading: Icon(Icons.search),
              hintText: 'Search for PUV routes',
              onTap: () {
                Navigator.push(
                  context, MaterialPageRoute(
                    builder: (context) => SearchRoutes()
                  )                  
                );
              },
            ),
          )
        ],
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
          source: Text('OpenStreetMap Contributors')
        ),
      ],
    );
  }
}

class SearchRoutes extends StatelessWidget {
  const SearchRoutes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Search PUV routes'),
      ),
    );
  }
}