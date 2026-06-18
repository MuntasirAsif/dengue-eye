part of '../feed_screen.dart';

final _locations = [
  LocationData(
    name: 'Dhaka North',
    zone: 'Zone 3',
    riskLevel: RiskLevel.high,
    imageUrl: 'https://picsum.photos/seed/dhaka/200/200',
    cases: 24,
    status: 'Critical - Take immediate action',
    time: '2 hours ago',
  ),
  LocationData(
    name: 'Chittagong',
    zone: 'Zone 5',
    riskLevel: RiskLevel.moderate,
    imageUrl: 'https://picsum.photos/seed/chittagong/200/200',
    cases: 12,
    status: 'Moderate - Stay cautious',
    time: '5 hours ago',
  ),
  LocationData(
    name: 'Sylhet',
    zone: 'Zone 2',
    riskLevel: RiskLevel.low,
    imageUrl: 'https://picsum.photos/seed/sylhet/200/200',
    cases: 3,
    status: 'Low risk - Keep monitoring',
    time: '1 day ago',
  ),
  LocationData(
    name: 'Rajshahi',
    zone: 'Zone 4',
    riskLevel: RiskLevel.high,
    imageUrl: 'https://picsum.photos/seed/rajshahi/200/200',
    cases: 18,
    status: 'High alert - Preventive measures needed',
    time: '3 hours ago',
  ),
  LocationData(
    name: 'Khulna',
    zone: 'Zone 1',
    riskLevel: RiskLevel.moderate,
    imageUrl: 'https://picsum.photos/seed/khulna/200/200',
    cases: 8,
    status: 'Moderate - Spraying in progress',
    time: '6 hours ago',
  ),
];

enum RiskLevel { low, moderate, high }

class LocationData {
  final String name;
  final String zone;
  final RiskLevel riskLevel;
  final String imageUrl;
  final int cases;
  final String status;
  final String time;

  const LocationData({
    required this.name,
    required this.zone,
    required this.riskLevel,
    required this.imageUrl,
    required this.cases,
    required this.status,
    required this.time,
  });
}
