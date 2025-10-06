import 'package:flutter/material.dart';

enum ConsultationType {
  videoCall,
  chat,
  voiceCall,
}

enum ConsultationStatus {
  scheduled,
  inProgress,
  completed,
  cancelled,
}

class ConsultationBooking {
  final String id;
  final String doctorId;
  final String doctorName;
  final String doctorSpecialty;
  final String doctorImage;
  final double doctorRating;
  final String doctorExperience;
  final List<String> doctorLanguages;
  final ConsultationType type;
  final DateTime scheduledDateTime;
  final int durationMinutes;
  final double consultationFee;
  final ConsultationStatus status;
  final String? notes;
  final DateTime bookedAt;
  final String? meetingLink;
  final String? prescriptionId;

  ConsultationBooking({
    required this.id,
    required this.doctorId,
    required this.doctorName,
    required this.doctorSpecialty,
    required this.doctorImage,
    required this.doctorRating,
    required this.doctorExperience,
    required this.doctorLanguages,
    required this.type,
    required this.scheduledDateTime,
    required this.durationMinutes,
    required this.consultationFee,
    required this.status,
    this.notes,
    required this.bookedAt,
    this.meetingLink,
    this.prescriptionId,
  });

  factory ConsultationBooking.fromJson(Map<String, dynamic> json) {
    return ConsultationBooking(
      id: json['id'],
      doctorId: json['doctorId'],
      doctorName: json['doctorName'],
      doctorSpecialty: json['doctorSpecialty'],
      doctorImage: json['doctorImage'],
      doctorRating: json['doctorRating'].toDouble(),
      doctorExperience: json['doctorExperience'],
      doctorLanguages: List<String>.from(json['doctorLanguages']),
      type: ConsultationType.values[json['type']],
      scheduledDateTime: DateTime.parse(json['scheduledDateTime']),
      durationMinutes: json['durationMinutes'],
      consultationFee: json['consultationFee'].toDouble(),
      status: ConsultationStatus.values[json['status']],
      notes: json['notes'],
      bookedAt: DateTime.parse(json['bookedAt']),
      meetingLink: json['meetingLink'],
      prescriptionId: json['prescriptionId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'doctorId': doctorId,
      'doctorName': doctorName,
      'doctorSpecialty': doctorSpecialty,
      'doctorImage': doctorImage,
      'doctorRating': doctorRating,
      'doctorExperience': doctorExperience,
      'doctorLanguages': doctorLanguages,
      'type': type.index,
      'scheduledDateTime': scheduledDateTime.toIso8601String(),
      'durationMinutes': durationMinutes,
      'consultationFee': consultationFee,
      'status': status.index,
      'notes': notes,
      'bookedAt': bookedAt.toIso8601String(),
      'meetingLink': meetingLink,
      'prescriptionId': prescriptionId,
    };
  }

  ConsultationBooking copyWith({
    String? id,
    String? doctorId,
    String? doctorName,
    String? doctorSpecialty,
    String? doctorImage,
    double? doctorRating,
    String? doctorExperience,
    List<String>? doctorLanguages,
    ConsultationType? type,
    DateTime? scheduledDateTime,
    int? durationMinutes,
    double? consultationFee,
    ConsultationStatus? status,
    String? notes,
    DateTime? bookedAt,
    String? meetingLink,
    String? prescriptionId,
  }) {
    return ConsultationBooking(
      id: id ?? this.id,
      doctorId: doctorId ?? this.doctorId,
      doctorName: doctorName ?? this.doctorName,
      doctorSpecialty: doctorSpecialty ?? this.doctorSpecialty,
      doctorImage: doctorImage ?? this.doctorImage,
      doctorRating: doctorRating ?? this.doctorRating,
      doctorExperience: doctorExperience ?? this.doctorExperience,
      doctorLanguages: doctorLanguages ?? this.doctorLanguages,
      type: type ?? this.type,
      scheduledDateTime: scheduledDateTime ?? this.scheduledDateTime,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      consultationFee: consultationFee ?? this.consultationFee,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      bookedAt: bookedAt ?? this.bookedAt,
      meetingLink: meetingLink ?? this.meetingLink,
      prescriptionId: prescriptionId ?? this.prescriptionId,
    );
  }

  bool get isUpcoming => status == ConsultationStatus.scheduled && 
                         scheduledDateTime.isAfter(DateTime.now());
  
  bool get isToday {
    final now = DateTime.now();
    return scheduledDateTime.year == now.year &&
           scheduledDateTime.month == now.month &&
           scheduledDateTime.day == now.day;
  }

  bool get canStartCall => status == ConsultationStatus.scheduled && 
                          DateTime.now().isAfter(scheduledDateTime.subtract(const Duration(minutes: 5)));

  String get typeDisplayName {
    switch (type) {
      case ConsultationType.videoCall:
        return 'Video Call';
      case ConsultationType.chat:
        return 'Chat';
      case ConsultationType.voiceCall:
        return 'Voice Call';
    }
  }

  IconData get typeIcon {
    switch (type) {
      case ConsultationType.videoCall:
        return Icons.video_call;
      case ConsultationType.chat:
        return Icons.chat;
      case ConsultationType.voiceCall:
        return Icons.phone;
    }
  }

  String get statusDisplayName {
    switch (status) {
      case ConsultationStatus.scheduled:
        return 'Scheduled';
      case ConsultationStatus.inProgress:
        return 'In Progress';
      case ConsultationStatus.completed:
        return 'Completed';
      case ConsultationStatus.cancelled:
        return 'Cancelled';
    }
  }

  Color get statusColor {
    switch (status) {
      case ConsultationStatus.scheduled:
        return Colors.blue;
      case ConsultationStatus.inProgress:
        return Colors.green;
      case ConsultationStatus.completed:
        return Colors.grey;
      case ConsultationStatus.cancelled:
        return Colors.red;
    }
  }
}

class Doctor {
  final String id;
  final String name;
  final String specialty;
  final String image;
  final double rating;
  final String experience;
  final List<String> languages;
  final String availability;
  final double consultationFee;
  final bool isAvailable;
  final List<ConsultationType> supportedTypes;

  Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.image,
    required this.rating,
    required this.experience,
    required this.languages,
    required this.availability,
    required this.consultationFee,
    required this.isAvailable,
    required this.supportedTypes,
  });

  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'],
      name: json['name'],
      specialty: json['specialty'],
      image: json['image'],
      rating: json['rating'].toDouble(),
      experience: json['experience'],
      languages: List<String>.from(json['languages']),
      availability: json['availability'],
      consultationFee: json['consultationFee'].toDouble(),
      isAvailable: json['isAvailable'],
      supportedTypes: (json['supportedTypes'] as List<dynamic>)
          .map((type) => ConsultationType.values[type])
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'specialty': specialty,
      'image': image,
      'rating': rating,
      'experience': experience,
      'languages': languages,
      'availability': availability,
      'consultationFee': consultationFee,
      'isAvailable': isAvailable,
      'supportedTypes': supportedTypes.map((type) => type.index).toList(),
    };
  }
}