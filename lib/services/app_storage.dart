import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/booking.dart';

class AppStorage {
  final SharedPreferences prefs;
  AppStorage(this.prefs);
  static const _key='evently_bookings';
  List<Booking> get bookings {
    final raw=prefs.getString(_key); if(raw==null) return [];
    try { return (jsonDecode(raw) as List).map((e)=>Booking.fromJson(Map<String,dynamic>.from(e))).toList(); } catch (_) { return []; }
  }
  Future<void> saveBooking(Booking b) async { final list=bookings..insert(0,b); await prefs.setString(_key,jsonEncode(list.map((e)=>e.toJson()).toList())); }
  Future<void> cancel(String id) async { final list=bookings.map((b)=>b.id==id?Booking(id:b.id,venueId:b.venueId,venueName:b.venueName,date:b.date,eventType:b.eventType,customerName:b.customerName,email:b.email,guests:b.guests,status:'Cancelled'):b).toList(); await prefs.setString(_key,jsonEncode(list.map((e)=>e.toJson()).toList())); }
}
