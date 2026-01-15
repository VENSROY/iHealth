import 'package:flutter/material.dart';

class Pharmacy {
  final String name, address, distance;
  Pharmacy({required this.name, required this.address, required this.distance});
}

class PharmacyProvider with ChangeNotifier {
  final List<Pharmacy> pharmacies = [
    Pharmacy(name: 'Sita Pharmacy', address: 'd/9 address, kopal nagar\nKarachi', distance: '45 KM away'),
    Pharmacy(name: 'GoSita Pharmacy', address: 'd/9 address, kapal nagar\nKarachi', distance: '90 KM away'),
    Pharmacy(name: 'Laila Pharmacy', address: 'd/9 address, kapal nagar\nKarachi', distance: '45 KM away'),
    Pharmacy(name: 'Rmasta Pharmacy', address: 'd/9 address, kopal nagar\nKarachi', distance: '5 KM away'),
    Pharmacy(name: 'GoSita Pharmacy', address: 'd/9 address, kapal nagar\nKarachi', distance: '90 KM away'),
    Pharmacy(name: 'Laila Pharmacy', address: 'd/9 address, kapal nagar\nKarachi', distance: '45 KM away'),

  ];
}