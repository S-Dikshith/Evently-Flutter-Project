import 'dart:math';

import 'package:flutter/material.dart';

import '../models/booking.dart';
import '../models/venue.dart';
import '../services/app_storage.dart';
import '../theme/app_theme.dart';

class BookingScreen extends StatefulWidget {
  final Venue venue;
  final AppStorage storage;

  const BookingScreen({
    super.key,
    required this.venue,
    required this.storage,
  });

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final notesController = TextEditingController();

  DateTime? eventDate;
  int guests = 50;
  late String eventType;
  bool saving = false;

  @override
  void initState() {
    super.initState();
    eventType = widget.venue.category;
    guests = min(50, widget.venue.capacity);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    notesController.dispose();
    super.dispose();
  }

  Future<void> saveBooking() async {
    if (!formKey.currentState!.validate()) return;

    if (eventDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please choose an event date.')),
      );
      return;
    }

    setState(() => saving = true);

    final booking = Booking(
      id: 'EVT-${DateTime.now().millisecondsSinceEpoch}-${Random().nextInt(90) + 10}',
      venueId: widget.venue.id,
      venueName: widget.venue.name,
      date:
          '${eventDate!.day.toString().padLeft(2, '0')}/${eventDate!.month.toString().padLeft(2, '0')}/${eventDate!.year}',
      eventType: eventType,
      customerName: nameController.text.trim(),
      email: emailController.text.trim(),
      guests: guests,
      status: 'Confirmed',
    );

    await widget.storage.saveBooking(booking);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ConfirmationScreen(booking: booking),
      ),
    );
  }

  Future<void> pickDate() async {
    final today = DateTime.now();
    final selectedDate = await showDatePicker(
      context: context,
      firstDate: today,
      lastDate: today.add(const Duration(days: 730)),
      initialDate: today.add(const Duration(days: 7)),
    );

    if (selectedDate != null && mounted) {
      setState(() => eventDate = selectedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    final maxGuests = widget.venue.capacity.toDouble();
    final divisions = max(1, ((maxGuests - 10) / 10).round());

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Book your event',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 30),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.ink,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.venue.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    widget.venue.location,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'From ₹${widget.venue.price}',
                    style: const TextStyle(
                      color: AppTheme.accent,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Event details',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 13),
            DropdownButtonFormField<String>(
              initialValue: eventType,
              decoration: const InputDecoration(labelText: 'Event type'),
              items: [
                'Wedding',
                'Birthday',
                'Engagement',
                'Corporate',
                'Reception',
                'Outdoor',
              ]
                  .map(
                    (type) => DropdownMenuItem(
                      value: type,
                      child: Text(type),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => eventType = value);
              },
            ),
            const SizedBox(height: 13),
            InkWell(
              onTap: pickDate,
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Event date',
                  prefixIcon: Icon(Icons.calendar_month_outlined),
                ),
                child: Text(
                  eventDate == null
                      ? 'Choose a date'
                      : '${eventDate!.day}/${eventDate!.month}/${eventDate!.year}',
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Guests: $guests',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            Slider(
              value: guests.toDouble().clamp(10.0, maxGuests),
              min: 10,
              max: maxGuests < 10 ? 10 : maxGuests,
              divisions: divisions,
              label: '$guests',
              onChanged: (value) => setState(() => guests = value.round()),
            ),
            const SizedBox(height: 14),
            const Text(
              'Contact details',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 13),
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Full name'),
              validator: (value) => value == null || value.trim().length < 2
                  ? 'Enter your name'
                  : null,
            ),
            const SizedBox(height: 13),
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: (value) =>
                  value == null || !value.contains('@')
                      ? 'Enter a valid email'
                      : null,
            ),
            const SizedBox(height: 13),
            TextFormField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Phone number'),
              validator: (value) => value == null || value.trim().length < 10
                  ? 'Enter a valid phone number'
                  : null,
            ),
            const SizedBox(height: 13),
            TextFormField(
              controller: notesController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Special requirements (optional)',
              ),
            ),
            const SizedBox(height: 25),
            SizedBox(
              height: 54,
              child: FilledButton(
                onPressed: saving ? null : saveBooking,
                child: saving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        'Confirm booking',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ConfirmationScreen extends StatelessWidget {
  final Booking booking;

  const ConfirmationScreen({
    super.key,
    required this.booking,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 82,
                  height: 82,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDDF2E8),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    size: 48,
                    color: Color(0xFF23734D),
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Booking confirmed!',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.ink,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Your ${booking.eventType.toLowerCase()} at ${booking.venueName} is booked.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppTheme.muted, height: 1.4),
                ),
                const SizedBox(height: 25),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppTheme.ink,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'BOOKING ID',
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 11,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        booking.id,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 20,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        '${booking.date}  •  ${booking.guests} guests',
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    child: const Text(
                      'Back to Evently',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}