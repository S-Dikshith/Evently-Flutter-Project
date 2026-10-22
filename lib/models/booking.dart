class Booking {
  final String id, venueId, venueName, date, eventType, customerName, email;
  final int guests;
  final String status;

  const Booking({required this.id, required this.venueId, required this.venueName, required this.date, required this.eventType, required this.customerName, required this.email, required this.guests, required this.status});

  Map<String,dynamic> toJson()=>{'id':id,'venueId':venueId,'venueName':venueName,'date':date,'eventType':eventType,'customerName':customerName,'email':email,'guests':guests,'status':status};
  factory Booking.fromJson(Map<String,dynamic> j)=>Booking(id:j['id'],venueId:j['venueId'],venueName:j['venueName'],date:j['date'],eventType:j['eventType'],customerName:j['customerName'],email:j['email'],guests:j['guests'],status:j['status']);
}
