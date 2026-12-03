import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:red_donor_info_flutter/core/util/location_permission_util.dart';
import 'package:red_donor_info_flutter/core/util/user_cubit.dart';
import 'package:red_donor_info_flutter/features/donor/domain/repositories/donor_repository.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/bloc/home/home_bloc.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/bloc/home/home_event.dart';
import 'package:red_donor_info_flutter/features/donor/presentation/screens/map_screen.dart';
import 'package:red_donor_info_flutter/features/chat/presentation/screens/message_screen.dart';
import 'package:red_donor_info_flutter/features/profile/presentation/screens/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  bool isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    final userCubit = context.read<UserCubit>().state;
    setState(() {
      isLoggedIn = userCubit != null;
    });
  }
  Future<void> _checkAndLoadLocation() async {
    final hasPermission = await requestLocationPermission();
    if (hasPermission) {
      context.read<HomeBloc>().add(const LoadCurrentLocation());
    } else {
      // Handle permission denial gracefully
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Location permission is required.')),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: _getBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.red,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/ic_action_home.png',
              width: 24,
              height: 24,
              color: _currentIndex == 0 ? Colors.red : Colors.grey,
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/ic_action_message.png',
              width: 24,
              height: 24,
              color: _currentIndex == 1 ? Colors.red : Colors.grey,
            ),
            label: 'Message',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/images/ic_action_settings.png',
              width: 24,
              height: 24,
              color: _currentIndex == 2 ? Colors.red : Colors.grey,
            ),
            label: 'Settings',
          ),
        ],
      ),
    );

  }

  Widget _getBody() {
    switch (_currentIndex) {
      case 0:
        return const MapScreen();
      case 1:
        return const MessageScreen();
      case 2:
        return SettingsScreen();
      default:
        return const Center(child: Text("Page not implemented"));
    }
  }
}
