class Venue {
  final String id, name, location, category, description;
  final int capacity, price;
  final double rating;
  final List<String> amenities;
  final int colorValue;

  const Venue({
    required this.id,
    required this.name,
    required this.location,
    required this.category,
    required this.description,
    required this.capacity,
    required this.price,
    required this.rating,
    required this.amenities,
    required this.colorValue,
  });
}

const venues = <Venue>[
  Venue(id:'v1', name:'The Courtyard House', location:'Banjara Hills, Hyderabad', category:'Wedding', description:'An elegant courtyard venue with warm lighting, open-air seating and a flexible reception layout.', capacity:250, price:65000, rating:4.9, amenities:['Parking','Catering','Stage','AC Hall'], colorValue:0xFF8C4A3A),
  Venue(id:'v2', name:'Orbit Conference Loft', location:'HITEC City, Hyderabad', category:'Corporate', description:'A modern event loft for conferences, product launches, workshops and team gatherings.', capacity:180, price:42000, rating:4.8, amenities:['Projector','Wi-Fi','Catering','Breakout Rooms'], colorValue:0xFF315A72),
  Venue(id:'v3', name:'Mango Garden Club', location:'Kondapur, Hyderabad', category:'Birthday', description:'A relaxed garden venue for birthdays, family dinners and intimate celebrations.', capacity:120, price:28000, rating:4.7, amenities:['Garden','Music','Parking','Catering'], colorValue:0xFF4D7C5A),
  Venue(id:'v4', name:'The Glass Atrium', location:'Whitefield, Bengaluru', category:'Engagement', description:'A bright glass atrium with a terrace setting for modern engagement celebrations.', capacity:160, price:52000, rating:4.9, amenities:['Terrace','Decor','AC','Parking'], colorValue:0xFF5966A6),
  Venue(id:'v5', name:'Indigo Social Hall', location:'Jubilee Hills, Hyderabad', category:'Reception', description:'A spacious contemporary hall with a large dance floor and configurable dining layouts.', capacity:350, price:78000, rating:4.8, amenities:['Dance Floor','Stage','Catering','Valet'], colorValue:0xFF6A4E7C),
  Venue(id:'v6', name:'Lakeview Pavilion', location:'Secunderabad', category:'Outdoor', description:'A breezy lakeside pavilion suited to brunches, engagements and sunset celebrations.', capacity:220, price:46000, rating:4.6, amenities:['Lake View','Parking','Decor','Music'], colorValue:0xFF3B7778),
];
