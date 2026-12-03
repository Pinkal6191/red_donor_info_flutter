import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Import shared_preferences
import 'package:red_donor_info_flutter/core/util/user_cubit.dart';
import 'package:red_donor_info_flutter/features/donor/data/models/donor_model.dart';
import 'package:red_donor_info_flutter/features/donor/domain/repositories/donor_repository.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/bloc/home/home_bloc.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/bloc/home/home_event.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/bloc/home/home_state.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/screens/ReviewScreen.dart';

import 'package:red_donor_info_flutter/features/chat/presentation/screens/chat_detail_screen.dart';
import 'package:red_donor_info_flutter/features/auth/data/models/login_response_model.dart';

import 'package:red_donor_info_flutter/features/donor/presentation/screens/complain_screen.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeBloc(DonorRepository())..add(LoadCurrentLocation()),
      child: const MapScaffold(),
    );
  }
}

class MapScaffold extends StatefulWidget {
  const MapScaffold({super.key});

  @override
  State<MapScaffold> createState() => _MapScaffoldState();
}

class _MapScaffoldState extends State<MapScaffold> {
  bool isDataFetched = false;
  LatLng? selectedDonorLocation;
  String? selectedDonorName;
  Donor? selectedDonor;
  bool showCustomCard = false;
  late BitmapDescriptor customIcon;
  bool isLoggedIn = false;
  GoogleMapController? _mapController;

  @override
  void initState() {
    super.initState();
    _checkDataLoaded();
    _loadCustomMarker();
    final userCubit = context.read<UserCubit>().state;
    setState(() {
      isLoggedIn = userCubit != null;
    });
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  void _animateToLocation(LatLng location) {
    _mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: location, zoom: 15),
      ),
    );
  }
  Future<void> _loadCustomMarker() async {
    final icon = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(size: Size(48, 48)),
      'assets/images/ic_marker.png',
    );
    setState(() {
      customIcon = icon;
    });
  }
  Future<void> _checkDataLoaded() async {
    final prefs = await SharedPreferences.getInstance();
    final lastLoaded = prefs.getString('lastLoaded');
    if (lastLoaded != null) {
      // If the data is loaded recently, avoid API call
      setState(() {
        isDataFetched = true;
      });
    } else {
      // If no data is saved, call the API
      setState(() {
        isDataFetched = false;
      });
    }
  }

  Future<void> _setDataLoaded() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('lastLoaded', DateTime.now().toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home', style: TextStyle( color: Colors.white, // 👈 title text color
          fontWeight: FontWeight.bold,
          fontSize: 20,)),
        backgroundColor: Colors.red,
        actions: [
          BlocBuilder<UserCubit, Userdatum?>(
            builder: (context, user) {
              final isLoggedIn = user != null;
              return IconButton(
                icon: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  padding: const EdgeInsets.all(8.0),
                  child: const Icon(Icons.person_outline, color: Colors.white),
                ),
                onPressed: () {
                  if (!isLoggedIn) {
                    Navigator.pushNamed(context, '/login');
                  } else {
                    Navigator.pushNamed(context, '/edit_profile');
                  }
                },
              );
            },
          ),
        ],
      ),
      body: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is LocationLoaded) {
            final latLng = LatLng(state.latitude, state.longitude);
            _animateToLocation(latLng);
            context.read<HomeBloc>().add(
              FetchNearbyDonors(
                latitude: state.latitude.toString(),
                longitude: state.longitude.toString(),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is HomeLoading) {
            return const Center(
              child: SpinKitPumpingHeart(
                color: Colors.red,
                size: 50.0,
              ),
            );
          } else if (state is HomeLoaded) {
            _setDataLoaded(); // Save data loaded time
            final currentLocation = LatLng(
              double.parse(state.donors.first.donorLatitude ?? '0'),
              double.parse(state.donors.first.donorLongitude ?? '0'),
            );

            final Set<Marker> markers = {
              Marker(
                markerId: const MarkerId('currentLocation'),
                icon: customIcon,
                position: currentLocation,
                infoWindow: const InfoWindow(title: 'You are here'),
              ),
            };

            for (final donor in state.donors) {
              if (donor.donorLatitude != null && donor.donorLongitude != null) {
                markers.add(
                  Marker(
                    markerId: MarkerId(donor.donorId ?? 'donor_${donor.hashCode}'),
                    icon: customIcon,
                    position: LatLng(
                      double.parse(donor.donorLatitude!),
                      double.parse(donor.donorLongitude!),
                    ),
                    infoWindow: InfoWindow(title: donor.donorName ?? 'Donor'),
                  ),
                );
              }
            }


            return Stack(
              children: [
                GoogleMap(
                  onMapCreated: _onMapCreated,
                  initialCameraPosition: CameraPosition(
                    target: currentLocation,
                    zoom: 14,
                  ),
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                  markers: state.donors.map((donor) {
                    if (donor.donorLatitude != null && donor.donorLongitude != null) {
                      return Marker(
                        markerId: MarkerId(donor.donorId ?? 'donor_${donor.hashCode}'),
                        position: LatLng(
                          double.parse(donor.donorLatitude!),
                          double.parse(donor.donorLongitude!),
                        ),
                        onTap: () {
                          setState(() {
                            selectedDonorLocation = LatLng(
                              double.parse(donor.donorLatitude!),
                              double.parse(donor.donorLongitude!),
                            );
                            selectedDonor = donor;
                            showCustomCard = true;
                          });
                        },
                        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
                      );
                    } else {
                      return Marker(markerId: MarkerId('invalid'));
                    }
                  }).toSet()
                    ..add(
                      Marker(
                        markerId: const MarkerId('currentLocation'),
                        position: currentLocation,
                        infoWindow: const InfoWindow(title: 'You are here'),
                      ),
                    ),
                ),
                //searchbar
                Positioned(
                  top: 10,
                  left: 10,
                  right: 10,
                  child: GestureDetector(
                    onTap: () {
                      // Navigate to search screen or open search overlay
                      Navigator.pushNamed(context, '/filter');
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.search, color: Colors.grey),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: Text(
                              "Search",
                              style: TextStyle(color: Colors.grey, fontSize: 16),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                            child: const Icon(Icons.filter_list, color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (showCustomCard && selectedDonor != null)
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: _CustomInfoCard(
                      donor: selectedDonor!,
                      onClose: () => setState(() => showCustomCard = false),
                    ),
                  ),
              ],
            );

          } else if (state is HomeError) {
            return Center(child: Text(state.message));
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }
}

class _CustomInfoCard extends StatelessWidget {
  final VoidCallback onClose;
  final Donor donor;
  const _CustomInfoCard({required this.donor, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.95,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 6,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundImage: donor.donorProfilePic != null && donor.donorProfilePic!.isNotEmpty
                        ? NetworkImage(donor.donorProfilePic!) as ImageProvider
                        : null,
                    child: donor.donorProfilePic == null || donor.donorProfilePic!.isEmpty
                        ? Icon(Icons.person, size: 28, color: Colors.grey)
                        : null,
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(donor.donorName ?? '', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text("Age ${donor.donorAge ?? '-'}"),
                        Text(donor.donorAddress ?? '', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ),
                  IconButton(icon: Icon(Icons.close), onPressed: onClose),
                ],
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(4)),
                    child: Row(
                      children: [
                        Icon(Icons.star, color: Colors.white, size: 14),
                        SizedBox(width: 4),
                        Text("${donor.avgRating ?? '4.5'}", style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                  SizedBox(width: 8),
                  Text("${donor.totRating ?? '133'} ratings and ${donor.totReview ?? '16'} reviews", style: TextStyle(fontSize: 12)),
                ],
              ),
              SizedBox(height: 8),
              // Text(
              //   donor.description ?? "All the Lorem Ipsum generators on the Internet tend to repeat predefined chunks as necessary.",
              //   style: TextStyle(fontSize: 12),
              // ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ActionButton(text: "CHAT",Selecteddonor: donor),
                  _ActionButton(text: "RATE",Selecteddonor: donor),
                  _ActionButton(text: "REPORT",Selecteddonor: donor, color: Colors.red),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String text;
  final Color color;
  final Donor Selecteddonor;

  const _ActionButton({required this.text,required this.Selecteddonor , this.color = Colors.black});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {
        // Handle button press
        // ScaffoldMessenger.of(context).showSnackBar(
        //   SnackBar(content: Text('$text button pressed')),
        // );
        final currentUser = context.read<UserCubit>().state;
        switch (text) {
          case "CHAT":
            if (currentUser == null) {
              Navigator.pushNamed(context, '/login');
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatDetailScreen(
                    receiverId: Selecteddonor.donorId.toString(),
                    receiverName: Selecteddonor.donorName.toString(),
                    receiverProfilePic: Selecteddonor.donorProfilePic,
                  ),
                ),
              );
            }
            break;
          case "RATE":
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ReviewScreen(user: Selecteddonor),
              ),
            );
            break;
          case "REPORT":
            if (currentUser == null) {
              Navigator.pushNamed(context, '/login');
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ComplaintScreen(targetUser: Selecteddonor),
                ),
              );
            }
            break;
          default:
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('$text button pressed')),
            );
        }

      },
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color),
      ),
      child: Text(text),
    );
  }
}
