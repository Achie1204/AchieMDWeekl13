import 'package:flutter/material.dart';

import '../models/location_model.dart';
import '../services/location_service.dart';
import '../widgets/info_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final LocationService _locationService =
      LocationService();

  LocationModel? locationData;

  bool isLoading = false;

  String errorMessage = "";

  Future<void> fetchLocation() async {

    setState(() {
      isLoading = true;
      errorMessage = "";
    });

    try {

      final result =
          await _locationService.getLocation();

      setState(() {
        locationData = result;
      });

    } catch (e) {

      setState(() {
        errorMessage = e.toString();
      });

    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFC1E3),
              Color(0xFFFF69B4),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: SafeArea(

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,

              children: [

                const Icon(
                  Icons.location_pin,
                  size: 100,
                  color: Colors.white,
                ),

                const SizedBox(height: 10),

                const Text(
                  "Pink Location App",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 30),

                if (locationData != null) ...[

                  InfoCard(
                    title: "Latitude",
                    value: locationData!.latitude
                        .toString(),
                    icon: Icons.my_location,
                  ),

                  InfoCard(
                    title: "Longitude",
                    value: locationData!.longitude
                        .toString(),
                    icon: Icons.explore,
                  ),

                  InfoCard(
                    title: "Place",
                    value: locationData!.address,
                    icon: Icons.home,
                  ),

                ],

                if (errorMessage.isNotEmpty)
                  Text(
                    errorMessage,
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),

                const SizedBox(height: 30),

                isLoading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : ElevatedButton(

                        onPressed: fetchLocation,

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              Colors.white,
                          foregroundColor:
                              Colors.pink,
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 40,
                            vertical: 15,
                          ),
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                                    30),
                          ),
                        ),

                        child: const Text(
                          "GET LOCATION",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}