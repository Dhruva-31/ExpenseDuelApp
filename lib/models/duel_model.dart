import 'package:cloud_firestore/cloud_firestore.dart';

class DuelModel {
  String? id;
  final String title;
  final String participant1;
  final String? participant2;
  final String totalBudget;
  final DateTime startDate;
  final DateTime? endDate;
  final int duration;
  final String status;
  final String? winner;

  DuelModel({
    this.id,
    required this.title,
    this.participant1 = 'You',
    this.participant2,
    required this.totalBudget,
    required this.startDate,
    required this.duration,
    this.endDate,
    this.status = 'active',
    this.winner,
  });

  int get remainingDays {
    final diff = DateTime.now().difference(startDate).inDays;
    final remaining = duration - diff;
    return remaining < 0 ? 0 : remaining;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'participant1': participant1,
      'participant2': participant2,
      'totalBudget': totalBudget,
      'startDate': Timestamp.fromDate(startDate),
      'endDate': endDate != null ? Timestamp.fromDate(endDate!) : null,
      'status': status,
      'winner': winner,
      'duration': duration,
    };
  }

  factory DuelModel.fromMap(Map<String, dynamic> map, String id) {
    return DuelModel(
      id: id,
      title: map['title'] ?? '',
      participant1: map['participant1'] ?? '',
      participant2: map['participant2'],
      totalBudget: map['totalBudget'] ?? 0,
      startDate: (map['startDate'] as Timestamp).toDate(),
      endDate: map['endDate'] != null
          ? (map['endDate'] as Timestamp).toDate()
          : null,
      status: map['status'] ?? 'active',
      winner: map['winner'],
      duration: map['duration'] is num
          ? (map['duration'] as num).toInt()
          : int.tryParse(map['duration'].toString()) ?? 0,
    );
  }
}
