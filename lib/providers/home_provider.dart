import 'package:flutter/material.dart';

// Models
class Doctor {
  final String name, specialization, qualification;
  final int rating, reviews;
  Doctor({required this.name, required this.specialization, required this.qualification, required this.rating, required this.reviews});
}

class User {
  final String name;
  final String phone;
  User({required this.name, required this.phone});
}

class HomeProvider with ChangeNotifier {
  // Data would come from a repository/API
  final User user = User(name: "Amber Hania", phone: "+1332 288 69 208");

  final List<Doctor> doctors = [
    Doctor(name: "Dr. VenuGopal Jangid", specialization: "Internal Application Dev, Flutter", qualification: "MCA, BCA", rating: 4, reviews: 19),
    Doctor(name: "Dr. Steave James", specialization: "Diabetologist, General Physician", qualification: "M.B.B.S, MRCP (UK)", rating: 5, reviews: 12),
  ];
}