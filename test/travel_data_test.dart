import 'package:flutter_test/flutter_test.dart';
import 'package:traveloka_app/travel_data.dart';

void main() {
  test('travel data covers every province and has example prices', () {
    expect(TravelData.provinces, hasLength(38));
    expect(TravelData.administrativeAreaCount, 514);
    expect(TravelData.destinations, isNotEmpty);
    expect(
      TravelData.destinations.every(
        (destination) =>
            destination.hotelPricePerNight > 0 &&
            destination.flightPriceFromJakarta >= 0 &&
            destination.resolvedAirportName.isNotEmpty &&
            destination.resolvedAirportCode.isNotEmpty &&
            destination.hotels.isNotEmpty &&
            destination.hotels.every((hotel) => hotel.pricePerNight > 0),
      ),
      isTrue,
    );
    expect(
      TravelData.airlines.map((airline) => airline.name),
      containsAll([
        'Lion Air',
        'Super Air Jet',
        'Citilink',
        'Batik Air',
        'Sriwijaya Air',
        'Garuda Indonesia',
      ]),
    );
    expect(TravelData.findDestination('Kabupaten Mamuju')?.airport.code, 'MJU');
    expect(TravelData.findDestination('Kota Makassar')?.airport.code, 'UPG');
    expect(TravelData.findDestination('Wamena')?.airport.code, 'WMX');
  });

  test('temporary order storage can add and clear bookings', () {
    TravelData.clearOrders();
    final order = TravelOrder(
      bookingCode: 'TVL-TEST',
      origin: 'Jakarta',
      destination: 'Medan',
      airline: 'Lion Air',
      passengerCount: 1,
      totalPrice: 1115000,
      bookedAt: DateTime(2026),
    );

    TravelData.addOrder(order);
    expect(TravelData.orders, [order]);

    TravelData.clearOrders();
    expect(TravelData.orders, isEmpty);
  });
}
