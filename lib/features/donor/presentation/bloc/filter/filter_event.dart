abstract class FilterEvent {}

class ApplyFilter extends FilterEvent {
  final String bloodGroup;
  final int minAge;
  final int maxAge;
  final String gender;
  final int distance;
  final String latitude;
  final String longitude;

  ApplyFilter({
    required this.bloodGroup,
    required this.minAge,
    required this.maxAge,
    required this.gender,
    required this.distance,
    required this.latitude,
    required this.longitude,
  });
}