import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:csv/csv.dart';
import 'dart:developer';

class RoutePage extends StatefulWidget {
  const RoutePage({super.key});

  @override
  State<RoutePage> createState() => RoutePagetState();
}

class RoutePagetState extends State<RoutePage> {
  TextEditingController controller = TextEditingController();

  List<List<dynamic>> routesCSV = [];
  Map<String, dynamic> routeMap = {};

  List<List<dynamic>> tripsCSV = [];
  Map<String, dynamic> tripsMap = {};

  List<List<dynamic>> stopTimesCSV = [];
  Map<dynamic, int> stopTimesMap = {};

  List<List<dynamic>> stopsCSV = [];
  List<List<dynamic>> stopsInfo = [];

  List<List<dynamic>> routeInfoCompleteList = [];
  List<LatLng> latLngpoints = [];
  

  dynamic loadRoutesCSV() async {
    final routesTXT = await rootBundle.loadString('assets/gtfs-master/routes.txt');
    routesCSV = CsvToListConverter().convert(routesTXT); 

    for (int i = 1; i < routesCSV.length; i++) {
      String routeLongName = routesCSV[i][8];
      String routeID = routesCSV[i][2];
      routeMap[routeLongName] = routeID;
    }   

    final tripsTXT = await rootBundle.loadString('assets/gtfs-master/trips.txt');
    tripsCSV = CsvToListConverter().convert(tripsTXT);  

    for (int i = 1; i < tripsCSV.length; i++) {
      dynamic tripID = tripsCSV[i][7];
      String routeID = tripsCSV[i][0];
      tripsMap[tripID.toString()] = routeID;
    }

    final stopTimesTXT = await rootBundle.loadString('assets/gtfs-master/stop_times.txt');
    stopTimesCSV = CsvToListConverter().convert(stopTimesTXT);
    stopTimesCSV.removeAt(0);

    final stopsTXT = await rootBundle.loadString('assets/gtfs-master/stops.txt');
    stopsCSV = CsvToListConverter().convert(stopsTXT); 

    setState(() {
      buildListView;
    });
  }  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              buildSearchBar(),
              SizedBox(height: 20,),
              Expanded(
                child: buildListView()
              )
            ],
          ),
        )
      ),
    );
  }

  SearchBar buildSearchBar() {
    return SearchBar(
      controller: controller,
      leading: Icon(Icons.search),
      hintText: 'Search For PUV Routes',
      onTap: loadRoutesCSV,
      onTapOutside: (event) =>
        FocusManager.instance.primaryFocus!.unfocus(),
      );
  }

  ListView buildListView() {
    return ListView.builder(
      itemCount: routeMap.length,
      itemBuilder: (context, index) {
        String key = routeMap.keys.elementAt(index);
        String value = routeMap.values.elementAt(index);
        return ListTile(
          leading: Text(key),          
          title: Text(value),
          onTap: () {
            Navigator.push(context, MaterialPageRoute(
              builder: (context) {
                String tripID = '';
                tripsMap.forEach((k, v) {
                  if (key == v) {
                    tripID = k;
                  }
                });

                for (int i = 0; i < stopTimesCSV.length; i++) {
                  if (tripID == stopTimesCSV[i][0].toString()) {
                    int stopSequence = stopTimesCSV[i][1];
                    String stopId = stopTimesCSV[i][2];
                    stopTimesMap[stopId] = stopSequence;
                  }
                }

                for (int i = 0; i < stopsCSV.length; i++) {
                  stopTimesMap.keys.forEach((k){
                    if (stopsCSV[i][0].toString() == k) {
                      stopsInfo.add([stopsCSV[i][0], stopsCSV[i][2], stopsCSV[i][4], stopsCSV[i][5]]);
                    }
                  });
                }

                routeInfoCompleteList.add([key, value, tripID, stopTimesMap, stopsInfo]);   
                print(routeInfoCompleteList);
                for (int i = 0; i < stopsInfo.length; i++) {
                  latLngpoints.add(LatLng(stopsInfo[i][2], stopsInfo[i][3]));
                }

                log('$latLngpoints');

                return MapTileRoutes(latLngpoints: latLngpoints,);
              }
            ));
          },
        ); 
      }
    );
  }
}

class MapTileRoutes extends StatelessWidget {
  List<LatLng> latLngpoints = [];
  MapTileRoutes({super.key, required this.latLngpoints});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
        FlutterMap(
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
            PolylineLayer(
              polylines: [
                Polyline(
                  points: latLngpoints,
                  color: Colors.blue,
                  strokeWidth: 4
                ),
              ]
            ),
            SimpleAttributionWidget(
              source: Text('OpenStreetMap Contributors'),
              alignment: Alignment.bottomRight,
            ),
          ],
        ),
        buildBackButton(context),        
        ]
      ),
    );
  }

  Padding buildBackButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40, left: 20),
      child: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
        },
        child: Icon(Icons.arrow_back),
      ),
    );
  }
}
