import 'package:flutter/material.dart';

class InboxMessage {
  final String name, message, time;
  final bool isOnline;
  InboxMessage({required this.name, required this.message, required this.time, required this.isOnline});
}

class InboxProvider with ChangeNotifier {
  final List<InboxMessage> messages = [
    InboxMessage(name: 'Dr. ruth merry', message: 'Check the prescription...', time: '5:00', isOnline: true),
    InboxMessage(name: 'Sita pharmacy', message: 'Neque porro quisquam est', time: '5:00', isOnline: false),
    InboxMessage(name: 'Amenis pharmacy', message: 'est qui dolorem ipsum', time: '6:00', isOnline: false),
    InboxMessage(name: 'Red lab', message: 'quia dolor sit amet', time: '8:00', isOnline: true),
  ];
}