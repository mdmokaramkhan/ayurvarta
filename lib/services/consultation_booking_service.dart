import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/consultation_models.dart';

class ConsultationBookingService extends ChangeNotifier {
  static final ConsultationBookingService _instance = ConsultationBookingService._internal();
  factory ConsultationBookingService() => _instance;
  ConsultationBookingService._internal();

  List<ConsultationBooking> _bookings = [];
  List<Doctor> _availableDoctors = [];
  bool _isLoading = false;

  List<ConsultationBooking> get bookings => List.unmodifiable(_bookings);
  List<Doctor> get availableDoctors => List.unmodifiable(_availableDoctors);
  bool get isLoading => _isLoading;

  // Get upcoming bookings
  List<ConsultationBooking> get upcomingBookings => 
      _bookings.where((booking) => booking.isUpcoming).toList()
        ..sort((a, b) => a.scheduledDateTime.compareTo(b.scheduledDateTime));

  // Get today's bookings
  List<ConsultationBooking> get todaysBookings => 
      _bookings.where((booking) => booking.isToday).toList()
        ..sort((a, b) => a.scheduledDateTime.compareTo(b.scheduledDateTime));

  // Get bookings by status
  List<ConsultationBooking> getBookingsByStatus(ConsultationStatus status) =>
      _bookings.where((booking) => booking.status == status).toList();

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _loadBookings();
      await _loadAvailableDoctors();
    } catch (e) {
      if (kDebugMode) {
        print('Error initializing consultation service: $e');
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _loadBookings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final bookingsJson = prefs.getStringList('consultation_bookings') ?? [];
      
      _bookings = bookingsJson
          .map((jsonString) => ConsultationBooking.fromJson(json.decode(jsonString)))
          .toList();
    } catch (e) {
      if (kDebugMode) {
        print('Error loading bookings: $e');
      }
      _bookings = [];
    }
  }

  Future<void> _saveBookings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final bookingsJson = _bookings
          .map((booking) => json.encode(booking.toJson()))
          .toList();
      
      await prefs.setStringList('consultation_bookings', bookingsJson);
    } catch (e) {
      if (kDebugMode) {
        print('Error saving bookings: $e');
      }
    }
  }

  Future<void> _loadAvailableDoctors() async {
    // This would typically load from an API, but for demo purposes, we'll use mock data
    _availableDoctors = [
      Doctor(
        id: 'doc1',
        name: 'Dr. Priya Sharma',
        specialty: 'Panchakarma Specialist',
        image: '',
        rating: 4.8,
        experience: '15 years',
        languages: ['English', 'Hindi', 'Sanskrit'],
        availability: 'Mon-Sat 9:00 AM - 6:00 PM',
        consultationFee: 500,
        isAvailable: true,
        supportedTypes: [ConsultationType.videoCall, ConsultationType.chat, ConsultationType.voiceCall],
      ),
      Doctor(
        id: 'doc2',
        name: 'Dr. Rajesh Kumar',
        specialty: 'Ayurvedic Physician',
        image: '',
        rating: 4.6,
        experience: '12 years',
        languages: ['English', 'Hindi'],
        availability: 'Mon-Fri 10:00 AM - 5:00 PM',
        consultationFee: 400,
        isAvailable: true,
        supportedTypes: [ConsultationType.videoCall, ConsultationType.voiceCall],
      ),
      Doctor(
        id: 'doc3',
        name: 'Dr. Meera Nair',
        specialty: 'Rasayana Specialist',
        image: '',
        rating: 4.9,
        experience: '20 years',
        languages: ['English', 'Malayalam', 'Tamil'],
        availability: 'Tue-Sun 8:00 AM - 4:00 PM',
        consultationFee: 600,
        isAvailable: true,
        supportedTypes: [ConsultationType.videoCall, ConsultationType.chat],
      ),
      Doctor(
        id: 'doc4',
        name: 'Dr. Vikram Singh',
        specialty: 'Pulse Diagnosis Expert',
        image: '',
        rating: 4.7,
        experience: '18 years',
        languages: ['English', 'Hindi', 'Punjabi'],
        availability: 'Mon-Wed-Fri 11:00 AM - 7:00 PM',
        consultationFee: 550,
        isAvailable: true,
        supportedTypes: [ConsultationType.videoCall, ConsultationType.chat, ConsultationType.voiceCall],
      ),
    ];
  }

  Future<ConsultationBooking?> bookConsultation({
    required Doctor doctor,
    required ConsultationType type,
    required DateTime scheduledDateTime,
    int durationMinutes = 30,
    String? notes,
  }) async {
    try {
      final booking = ConsultationBooking(
        id: 'booking_${DateTime.now().millisecondsSinceEpoch}',
        doctorId: doctor.id,
        doctorName: doctor.name,
        doctorSpecialty: doctor.specialty,
        doctorImage: doctor.image,
        doctorRating: doctor.rating,
        doctorExperience: doctor.experience,
        doctorLanguages: doctor.languages,
        type: type,
        scheduledDateTime: scheduledDateTime,
        durationMinutes: durationMinutes,
        consultationFee: doctor.consultationFee,
        status: ConsultationStatus.scheduled,
        notes: notes,
        bookedAt: DateTime.now(),
        meetingLink: type == ConsultationType.videoCall 
            ? 'https://meet.ayurvarta.com/${DateTime.now().millisecondsSinceEpoch}' 
            : null,
      );

      _bookings.add(booking);
      await _saveBookings();
      notifyListeners();

      return booking;
    } catch (e) {
      if (kDebugMode) {
        print('Error booking consultation: $e');
      }
      return null;
    }
  }

  Future<bool> cancelBooking(String bookingId) async {
    try {
      final bookingIndex = _bookings.indexWhere((booking) => booking.id == bookingId);
      if (bookingIndex != -1) {
        _bookings[bookingIndex] = _bookings[bookingIndex].copyWith(
          status: ConsultationStatus.cancelled,
        );
        await _saveBookings();
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      if (kDebugMode) {
        print('Error cancelling booking: $e');
      }
      return false;
    }
  }

  Future<bool> updateBookingStatus(String bookingId, ConsultationStatus status) async {
    try {
      final bookingIndex = _bookings.indexWhere((booking) => booking.id == bookingId);
      if (bookingIndex != -1) {
        _bookings[bookingIndex] = _bookings[bookingIndex].copyWith(status: status);
        await _saveBookings();
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      if (kDebugMode) {
        print('Error updating booking status: $e');
      }
      return false;
    }
  }

  Future<bool> rescheduleBooking(String bookingId, DateTime newDateTime) async {
    try {
      final bookingIndex = _bookings.indexWhere((booking) => booking.id == bookingId);
      if (bookingIndex != -1) {
        _bookings[bookingIndex] = _bookings[bookingIndex].copyWith(
          scheduledDateTime: newDateTime,
        );
        await _saveBookings();
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      if (kDebugMode) {
        print('Error rescheduling booking: $e');
      }
      return false;
    }
  }

  ConsultationBooking? getBookingById(String bookingId) {
    try {
      return _bookings.firstWhere((booking) => booking.id == bookingId);
    } catch (e) {
      return null;
    }
  }

  Doctor? getDoctorById(String doctorId) {
    try {
      return _availableDoctors.firstWhere((doctor) => doctor.id == doctorId);
    } catch (e) {
      return null;
    }
  }

  // Get available time slots for a doctor on a specific date
  List<DateTime> getAvailableSlots(String doctorId, DateTime date) {
    // This would typically query the doctor's availability from an API
    // For demo purposes, we'll generate some sample slots
    final slots = <DateTime>[];
    final baseDate = DateTime(date.year, date.month, date.day);
    
    // Generate slots from 9 AM to 6 PM with 30-minute intervals
    for (int hour = 9; hour < 18; hour++) {
      for (int minute = 0; minute < 60; minute += 30) {
        final slot = baseDate.add(Duration(hours: hour, minutes: minute));
        
        // Check if slot is not already booked
        final isBooked = _bookings.any((booking) => 
          booking.doctorId == doctorId &&
          booking.scheduledDateTime.isAtSameMomentAs(slot) &&
          booking.status != ConsultationStatus.cancelled
        );
        
        if (!isBooked && slot.isAfter(DateTime.now())) {
          slots.add(slot);
        }
      }
    }
    
    return slots;
  }

  // Check if a specific time slot is available
  bool isTimeSlotAvailable(String doctorId, DateTime dateTime) {
    return !_bookings.any((booking) => 
      booking.doctorId == doctorId &&
      booking.scheduledDateTime.isAtSameMomentAs(dateTime) &&
      booking.status != ConsultationStatus.cancelled
    );
  }
}