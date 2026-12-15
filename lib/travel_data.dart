import 'indonesia_admin_data.dart';

class AirportInfo {
  const AirportInfo({required this.name, required this.code});

  final String name;
  final String code;

  String get label => '$name ($code)';
}

class HotelOption {
  const HotelOption({required this.name, required this.pricePerNight});

  final String name;
  final int pricePerNight;
}

class RegionalTravelDefaults {
  const RegionalTravelDefaults({
    required this.airport,
    required this.ticketPrice,
    required this.hotelPrice,
  });

  final AirportInfo airport;
  final int ticketPrice;
  final int hotelPrice;
}

class TravelDestination {
  const TravelDestination({
    required this.name,
    required this.province,
    required this.hotelPricePerNight,
    required this.flightPriceFromJakarta,
    this.airportCode,
    this.airportName,
    this.hotelOptions = const [],
  });

  final String name;
  final String province;
  final int hotelPricePerNight;
  final int flightPriceFromJakarta;
  final String? airportCode;
  final String? airportName;
  final List<HotelOption> hotelOptions;

  String get resolvedAirportCode =>
      airportCode ?? TravelData.airportFor(province).code;

  String get resolvedAirportName =>
      airportName ??
      TravelData.airportNameForCode(resolvedAirportCode, province);

  AirportInfo get airport =>
      AirportInfo(name: resolvedAirportName, code: resolvedAirportCode);

  String get searchLabel => '$name, $province ($resolvedAirportCode)';

  int get baseTicketPrice => flightPriceFromJakarta;

  List<HotelOption> get hotels => hotelOptions.isNotEmpty
      ? hotelOptions
      : TravelData.sampleHotels(name, hotelPricePerNight);
}

class ProvinceTravelData {
  const ProvinceTravelData({required this.name, required this.destinations});

  final String name;
  final List<TravelDestination> destinations;
}

class AirlineOption {
  const AirlineOption({
    required this.name,
    required this.flightNumber,
    required this.departure,
    required this.arrival,
    required this.price,
    required this.colorValue,
  });

  final String name;
  final String flightNumber;
  final String departure;
  final String arrival;
  final int price;
  final int colorValue;
}

class TravelOrder {
  const TravelOrder({
    required this.bookingCode,
    required this.origin,
    required this.destination,
    required this.airline,
    required this.passengerCount,
    required this.totalPrice,
    required this.bookedAt,
    this.passengerNames = const [],
    this.email = '',
    this.phone = '',
    this.paymentMethod = '',
    this.originAirport,
    this.destinationAirport,
  });

  final String bookingCode;
  final String origin;
  final String destination;
  final String airline;
  final int passengerCount;
  final List<String> passengerNames;
  final String email;
  final String phone;
  final String paymentMethod;
  final int totalPrice;
  final DateTime bookedAt;
  final AirportInfo? originAirport;
  final AirportInfo? destinationAirport;
}

class TravelData {
  TravelData._();

  // Prices are illustrative starting prices in Indonesian rupiah, not live rates.
  static const _featuredProvinces = <ProvinceTravelData>[
    ProvinceTravelData(
      name: 'Aceh',
      destinations: [
        TravelDestination(
          name: 'Banda Aceh',
          province: 'Aceh',
          airportCode: 'BTJ',
          hotelPricePerNight: 450000,
          flightPriceFromJakarta: 1500000,
        ),
        TravelDestination(
          name: 'Sabang',
          province: 'Aceh',
          hotelPricePerNight: 650000,
          flightPriceFromJakarta: 1750000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Sumatera Utara',
      destinations: [
        TravelDestination(
          name: 'Medan',
          province: 'Sumatera Utara',
          airportCode: 'KNO',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1200000,
        ),
        TravelDestination(
          name: 'Berastagi',
          province: 'Sumatera Utara',
          hotelPricePerNight: 550000,
          flightPriceFromJakarta: 1350000,
        ),
        TravelDestination(
          name: 'Parapat',
          province: 'Sumatera Utara',
          hotelPricePerNight: 600000,
          flightPriceFromJakarta: 1400000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Sumatera Barat',
      destinations: [
        TravelDestination(
          name: 'Padang',
          province: 'Sumatera Barat',
          airportCode: 'PDG',
          hotelPricePerNight: 475000,
          flightPriceFromJakarta: 1250000,
        ),
        TravelDestination(
          name: 'Bukittinggi',
          province: 'Sumatera Barat',
          hotelPricePerNight: 525000,
          flightPriceFromJakarta: 1350000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Riau',
      destinations: [
        TravelDestination(
          name: 'Pekanbaru',
          province: 'Riau',
          airportCode: 'PKU',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1150000,
        ),
        TravelDestination(
          name: 'Dumai',
          province: 'Riau',
          hotelPricePerNight: 425000,
          flightPriceFromJakarta: 1300000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Kepulauan Riau',
      destinations: [
        TravelDestination(
          name: 'Batam',
          province: 'Kepulauan Riau',
          airportCode: 'BTH',
          hotelPricePerNight: 650000,
          flightPriceFromJakarta: 1350000,
        ),
        TravelDestination(
          name: 'Tanjung Pinang',
          province: 'Kepulauan Riau',
          airportCode: 'TNJ',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1550000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Jambi',
      destinations: [
        TravelDestination(
          name: 'Kota Jambi',
          province: 'Jambi',
          airportCode: 'DJB',
          hotelPricePerNight: 450000,
          flightPriceFromJakarta: 1200000,
        ),
        TravelDestination(
          name: 'Kerinci',
          province: 'Jambi',
          hotelPricePerNight: 400000,
          flightPriceFromJakarta: 1650000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Sumatera Selatan',
      destinations: [
        TravelDestination(
          name: 'Palembang',
          province: 'Sumatera Selatan',
          airportCode: 'PLM',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1100000,
        ),
        TravelDestination(
          name: 'Pagar Alam',
          province: 'Sumatera Selatan',
          hotelPricePerNight: 425000,
          flightPriceFromJakarta: 1500000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Kepulauan Bangka Belitung',
      destinations: [
        TravelDestination(
          name: 'Pangkal Pinang',
          province: 'Kepulauan Bangka Belitung',
          airportCode: 'PGK',
          hotelPricePerNight: 475000,
          flightPriceFromJakarta: 1200000,
        ),
        TravelDestination(
          name: 'Belitung',
          province: 'Kepulauan Bangka Belitung',
          airportCode: 'TJQ',
          hotelPricePerNight: 700000,
          flightPriceFromJakarta: 1450000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Bengkulu',
      destinations: [
        TravelDestination(
          name: 'Kota Bengkulu',
          province: 'Bengkulu',
          airportCode: 'BKS',
          hotelPricePerNight: 425000,
          flightPriceFromJakarta: 1400000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Lampung',
      destinations: [
        TravelDestination(
          name: 'Bandar Lampung',
          province: 'Lampung',
          airportCode: 'TKG',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1000000,
        ),
        TravelDestination(
          name: 'Krui',
          province: 'Lampung',
          hotelPricePerNight: 650000,
          flightPriceFromJakarta: 1400000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'DKI Jakarta',
      destinations: [
        TravelDestination(
          name: 'Jakarta',
          province: 'DKI Jakarta',
          airportCode: 'CGK',
          hotelPricePerNight: 850000,
          flightPriceFromJakarta: 0,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Banten',
      destinations: [
        TravelDestination(
          name: 'Tangerang',
          province: 'Banten',
          hotelPricePerNight: 700000,
          flightPriceFromJakarta: 250000,
        ),
        TravelDestination(
          name: 'Serang',
          province: 'Banten',
          hotelPricePerNight: 450000,
          flightPriceFromJakarta: 500000,
        ),
        TravelDestination(
          name: 'Anyer',
          province: 'Banten',
          hotelPricePerNight: 800000,
          flightPriceFromJakarta: 600000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Jawa Barat',
      destinations: [
        TravelDestination(
          name: 'Bandung',
          province: 'Jawa Barat',
          airportCode: 'BDO',
          hotelPricePerNight: 650000,
          flightPriceFromJakarta: 650000,
        ),
        TravelDestination(
          name: 'Bogor',
          province: 'Jawa Barat',
          hotelPricePerNight: 600000,
          flightPriceFromJakarta: 450000,
        ),
        TravelDestination(
          name: 'Cirebon',
          province: 'Jawa Barat',
          airportCode: 'CBN',
          hotelPricePerNight: 475000,
          flightPriceFromJakarta: 750000,
        ),
        TravelDestination(
          name: 'Pangandaran',
          province: 'Jawa Barat',
          hotelPricePerNight: 700000,
          flightPriceFromJakarta: 1000000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Jawa Tengah',
      destinations: [
        TravelDestination(
          name: 'Semarang',
          province: 'Jawa Tengah',
          airportCode: 'SRG',
          hotelPricePerNight: 550000,
          flightPriceFromJakarta: 850000,
        ),
        TravelDestination(
          name: 'Surakarta (Solo)',
          province: 'Jawa Tengah',
          airportCode: 'SOC',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 900000,
        ),
        TravelDestination(
          name: 'Magelang',
          province: 'Jawa Tengah',
          hotelPricePerNight: 650000,
          flightPriceFromJakarta: 1000000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'DI Yogyakarta',
      destinations: [
        TravelDestination(
          name: 'Yogyakarta',
          province: 'DI Yogyakarta',
          airportCode: 'YIA',
          hotelPricePerNight: 550000,
          flightPriceFromJakarta: 900000,
        ),
        TravelDestination(
          name: 'Sleman',
          province: 'DI Yogyakarta',
          hotelPricePerNight: 600000,
          flightPriceFromJakarta: 950000,
        ),
        TravelDestination(
          name: 'Gunungkidul',
          province: 'DI Yogyakarta',
          hotelPricePerNight: 650000,
          flightPriceFromJakarta: 1100000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Jawa Timur',
      destinations: [
        TravelDestination(
          name: 'Surabaya',
          province: 'Jawa Timur',
          airportCode: 'SUB',
          hotelPricePerNight: 600000,
          flightPriceFromJakarta: 1000000,
        ),
        TravelDestination(
          name: 'Malang',
          province: 'Jawa Timur',
          airportCode: 'MLG',
          hotelPricePerNight: 550000,
          flightPriceFromJakarta: 1150000,
        ),
        TravelDestination(
          name: 'Banyuwangi',
          province: 'Jawa Timur',
          airportCode: 'BWX',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1400000,
        ),
        TravelDestination(
          name: 'Batu',
          province: 'Jawa Timur',
          hotelPricePerNight: 750000,
          flightPriceFromJakarta: 1200000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Bali',
      destinations: [
        TravelDestination(
          name: 'Denpasar',
          province: 'Bali',
          airportCode: 'DPS',
          hotelPricePerNight: 800000,
          flightPriceFromJakarta: 1100000,
        ),
        TravelDestination(
          name: 'Ubud',
          province: 'Bali',
          hotelPricePerNight: 950000,
          flightPriceFromJakarta: 1200000,
        ),
        TravelDestination(
          name: 'Singaraja',
          province: 'Bali',
          hotelPricePerNight: 600000,
          flightPriceFromJakarta: 1350000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Nusa Tenggara Barat',
      destinations: [
        TravelDestination(
          name: 'Mataram',
          province: 'Nusa Tenggara Barat',
          airportCode: 'LOP',
          hotelPricePerNight: 550000,
          flightPriceFromJakarta: 1350000,
        ),
        TravelDestination(
          name: 'Bima',
          province: 'Nusa Tenggara Barat',
          airportCode: 'BMU',
          hotelPricePerNight: 450000,
          flightPriceFromJakarta: 1750000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Nusa Tenggara Timur',
      destinations: [
        TravelDestination(
          name: 'Kupang',
          province: 'Nusa Tenggara Timur',
          airportCode: 'KOE',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1900000,
        ),
        TravelDestination(
          name: 'Labuan Bajo',
          province: 'Nusa Tenggara Timur',
          airportCode: 'LBJ',
          hotelPricePerNight: 1200000,
          flightPriceFromJakarta: 2200000,
        ),
        TravelDestination(
          name: 'Ende',
          province: 'Nusa Tenggara Timur',
          airportCode: 'ENE',
          hotelPricePerNight: 450000,
          flightPriceFromJakarta: 2300000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Kalimantan Barat',
      destinations: [
        TravelDestination(
          name: 'Pontianak',
          province: 'Kalimantan Barat',
          airportCode: 'PNK',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1300000,
        ),
        TravelDestination(
          name: 'Singkawang',
          province: 'Kalimantan Barat',
          hotelPricePerNight: 475000,
          flightPriceFromJakarta: 1500000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Kalimantan Tengah',
      destinations: [
        TravelDestination(
          name: 'Palangka Raya',
          province: 'Kalimantan Tengah',
          airportCode: 'PKY',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1450000,
        ),
        TravelDestination(
          name: 'Pangkalan Bun',
          province: 'Kalimantan Tengah',
          airportCode: 'PKN',
          hotelPricePerNight: 525000,
          flightPriceFromJakarta: 1550000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Kalimantan Selatan',
      destinations: [
        TravelDestination(
          name: 'Banjarmasin',
          province: 'Kalimantan Selatan',
          airportCode: 'BDJ',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1250000,
        ),
        TravelDestination(
          name: 'Banjarbaru',
          province: 'Kalimantan Selatan',
          airportCode: 'BDJ',
          hotelPricePerNight: 475000,
          flightPriceFromJakarta: 1250000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Kalimantan Timur',
      destinations: [
        TravelDestination(
          name: 'Balikpapan',
          province: 'Kalimantan Timur',
          airportCode: 'BPN',
          hotelPricePerNight: 700000,
          flightPriceFromJakarta: 1500000,
        ),
        TravelDestination(
          name: 'Samarinda',
          province: 'Kalimantan Timur',
          airportCode: 'AAP',
          hotelPricePerNight: 575000,
          flightPriceFromJakarta: 1550000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Kalimantan Utara',
      destinations: [
        TravelDestination(
          name: 'Tarakan',
          province: 'Kalimantan Utara',
          airportCode: 'TRK',
          hotelPricePerNight: 550000,
          flightPriceFromJakarta: 1900000,
        ),
        TravelDestination(
          name: 'Tanjung Selor',
          province: 'Kalimantan Utara',
          hotelPricePerNight: 475000,
          flightPriceFromJakarta: 2100000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Sulawesi Utara',
      destinations: [
        TravelDestination(
          name: 'Manado',
          province: 'Sulawesi Utara',
          airportCode: 'MDC',
          hotelPricePerNight: 650000,
          flightPriceFromJakarta: 1700000,
        ),
        TravelDestination(
          name: 'Bitung',
          province: 'Sulawesi Utara',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1800000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Gorontalo',
      destinations: [
        TravelDestination(
          name: 'Kota Gorontalo',
          province: 'Gorontalo',
          airportCode: 'GTO',
          hotelPricePerNight: 450000,
          flightPriceFromJakarta: 1850000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Sulawesi Tengah',
      destinations: [
        TravelDestination(
          name: 'Palu',
          province: 'Sulawesi Tengah',
          airportCode: 'PLW',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1600000,
        ),
        TravelDestination(
          name: 'Luwuk',
          province: 'Sulawesi Tengah',
          airportCode: 'LUW',
          hotelPricePerNight: 475000,
          flightPriceFromJakarta: 1950000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Sulawesi Barat',
      destinations: [
        TravelDestination(
          name: 'Mamuju',
          province: 'Sulawesi Barat',
          airportCode: 'MJU',
          hotelPricePerNight: 450000,
          flightPriceFromJakarta: 1900000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Sulawesi Selatan',
      destinations: [
        TravelDestination(
          name: 'Makassar',
          province: 'Sulawesi Selatan',
          airportCode: 'UPG',
          hotelPricePerNight: 600000,
          flightPriceFromJakarta: 1300000,
        ),
        TravelDestination(
          name: 'Tana Toraja',
          province: 'Sulawesi Selatan',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1750000,
        ),
        TravelDestination(
          name: 'Parepare',
          province: 'Sulawesi Selatan',
          hotelPricePerNight: 450000,
          flightPriceFromJakarta: 1500000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Sulawesi Tenggara',
      destinations: [
        TravelDestination(
          name: 'Kendari',
          province: 'Sulawesi Tenggara',
          airportCode: 'KDI',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 1750000,
        ),
        TravelDestination(
          name: 'Baubau',
          province: 'Sulawesi Tenggara',
          airportCode: 'BUW',
          hotelPricePerNight: 450000,
          flightPriceFromJakarta: 1950000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Maluku',
      destinations: [
        TravelDestination(
          name: 'Ambon',
          province: 'Maluku',
          airportCode: 'AMQ',
          hotelPricePerNight: 600000,
          flightPriceFromJakarta: 2100000,
        ),
        TravelDestination(
          name: 'Tual',
          province: 'Maluku',
          airportCode: 'LUV',
          hotelPricePerNight: 550000,
          flightPriceFromJakarta: 2500000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Maluku Utara',
      destinations: [
        TravelDestination(
          name: 'Ternate',
          province: 'Maluku Utara',
          airportCode: 'TTE',
          hotelPricePerNight: 600000,
          flightPriceFromJakarta: 2200000,
        ),
        TravelDestination(
          name: 'Sofifi',
          province: 'Maluku Utara',
          hotelPricePerNight: 450000,
          flightPriceFromJakarta: 2350000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Papua Barat',
      destinations: [
        TravelDestination(
          name: 'Manokwari',
          province: 'Papua Barat',
          airportCode: 'MKW',
          hotelPricePerNight: 600000,
          flightPriceFromJakarta: 2700000,
        ),
        TravelDestination(
          name: 'Fakfak',
          province: 'Papua Barat',
          airportCode: 'FKQ',
          hotelPricePerNight: 500000,
          flightPriceFromJakarta: 2900000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Papua Barat Daya',
      destinations: [
        TravelDestination(
          name: 'Sorong',
          province: 'Papua Barat Daya',
          airportCode: 'SOQ',
          hotelPricePerNight: 750000,
          flightPriceFromJakarta: 2500000,
        ),
        TravelDestination(
          name: 'Raja Ampat',
          province: 'Papua Barat Daya',
          hotelPricePerNight: 1500000,
          flightPriceFromJakarta: 2800000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Papua',
      destinations: [
        TravelDestination(
          name: 'Jayapura',
          province: 'Papua',
          airportCode: 'DJJ',
          hotelPricePerNight: 750000,
          flightPriceFromJakarta: 3200000,
        ),
        TravelDestination(
          name: 'Biak',
          province: 'Papua',
          airportCode: 'BIK',
          hotelPricePerNight: 650000,
          flightPriceFromJakarta: 3300000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Papua Selatan',
      destinations: [
        TravelDestination(
          name: 'Merauke',
          province: 'Papua Selatan',
          airportCode: 'MKQ',
          hotelPricePerNight: 700000,
          flightPriceFromJakarta: 3500000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Papua Tengah',
      destinations: [
        TravelDestination(
          name: 'Nabire',
          province: 'Papua Tengah',
          airportCode: 'NBX',
          hotelPricePerNight: 650000,
          flightPriceFromJakarta: 3400000,
        ),
        TravelDestination(
          name: 'Timika',
          province: 'Papua Tengah',
          airportCode: 'TIM',
          hotelPricePerNight: 1000000,
          flightPriceFromJakarta: 3300000,
        ),
      ],
    ),
    ProvinceTravelData(
      name: 'Papua Pegunungan',
      destinations: [
        TravelDestination(
          name: 'Wamena',
          province: 'Papua Pegunungan',
          airportCode: 'WMX',
          hotelPricePerNight: 800000,
          flightPriceFromJakarta: 4000000,
        ),
      ],
    ),
  ];

  static const _regionalDefaults = <String, RegionalTravelDefaults>{
    'Aceh': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Sultan Iskandar Muda', code: 'BTJ'),
      ticketPrice: 1500000,
      hotelPrice: 450000,
    ),
    'Sumatera Utara': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Kualanamu', code: 'KNO'),
      ticketPrice: 1200000,
      hotelPrice: 500000,
    ),
    'Sumatera Barat': RegionalTravelDefaults(
      airport: AirportInfo(
        name: 'Bandara Internasional Minangkabau',
        code: 'PDG',
      ),
      ticketPrice: 1250000,
      hotelPrice: 475000,
    ),
    'Riau': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Sultan Syarif Kasim II', code: 'PKU'),
      ticketPrice: 1150000,
      hotelPrice: 500000,
    ),
    'Jambi': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Sultan Thaha', code: 'DJB'),
      ticketPrice: 1200000,
      hotelPrice: 450000,
    ),
    'Sumatera Selatan': RegionalTravelDefaults(
      airport: AirportInfo(
        name: 'Bandara Sultan Mahmud Badaruddin II',
        code: 'PLM',
      ),
      ticketPrice: 1100000,
      hotelPrice: 500000,
    ),
    'Bengkulu': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Fatmawati Soekarno', code: 'BKS'),
      ticketPrice: 1400000,
      hotelPrice: 425000,
    ),
    'Lampung': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Radin Inten II', code: 'TKG'),
      ticketPrice: 1000000,
      hotelPrice: 500000,
    ),
    'Kepulauan Bangka Belitung': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Depati Amir', code: 'PGK'),
      ticketPrice: 1200000,
      hotelPrice: 475000,
    ),
    'Kepulauan Riau': RegionalTravelDefaults(
      airport: AirportInfo(
        name: 'Bandara Internasional Hang Nadim',
        code: 'BTH',
      ),
      ticketPrice: 1350000,
      hotelPrice: 650000,
    ),
    'DKI Jakarta': RegionalTravelDefaults(
      airport: AirportInfo(
        name: 'Bandara Internasional Soekarno-Hatta',
        code: 'CGK',
      ),
      ticketPrice: 0,
      hotelPrice: 850000,
    ),
    'Jawa Barat': RegionalTravelDefaults(
      airport: AirportInfo(
        name: 'Bandara Internasional Kertajati',
        code: 'KJT',
      ),
      ticketPrice: 700000,
      hotelPrice: 650000,
    ),
    'Jawa Tengah': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Jenderal Ahmad Yani', code: 'SRG'),
      ticketPrice: 850000,
      hotelPrice: 550000,
    ),
    'DI Yogyakarta': RegionalTravelDefaults(
      airport: AirportInfo(
        name: 'Bandara Internasional Yogyakarta',
        code: 'YIA',
      ),
      ticketPrice: 900000,
      hotelPrice: 550000,
    ),
    'Jawa Timur': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Internasional Juanda', code: 'SUB'),
      ticketPrice: 1000000,
      hotelPrice: 600000,
    ),
    'Banten': RegionalTravelDefaults(
      airport: AirportInfo(
        name: 'Bandara Internasional Soekarno-Hatta',
        code: 'CGK',
      ),
      ticketPrice: 500000,
      hotelPrice: 500000,
    ),
    'Bali': RegionalTravelDefaults(
      airport: AirportInfo(
        name: 'Bandara Internasional I Gusti Ngurah Rai',
        code: 'DPS',
      ),
      ticketPrice: 1100000,
      hotelPrice: 800000,
    ),
    'Nusa Tenggara Barat': RegionalTravelDefaults(
      airport: AirportInfo(
        name: 'Bandara Internasional Zainuddin Abdul Madjid',
        code: 'LOP',
      ),
      ticketPrice: 1350000,
      hotelPrice: 550000,
    ),
    'Nusa Tenggara Timur': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara El Tari', code: 'KOE'),
      ticketPrice: 1900000,
      hotelPrice: 500000,
    ),
    'Kalimantan Barat': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Supadio', code: 'PNK'),
      ticketPrice: 1300000,
      hotelPrice: 500000,
    ),
    'Kalimantan Tengah': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Tjilik Riwut', code: 'PKY'),
      ticketPrice: 1450000,
      hotelPrice: 500000,
    ),
    'Kalimantan Selatan': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Syamsudin Noor', code: 'BDJ'),
      ticketPrice: 1250000,
      hotelPrice: 500000,
    ),
    'Kalimantan Timur': RegionalTravelDefaults(
      airport: AirportInfo(
        name: 'Bandara Sultan Aji Muhammad Sulaiman Sepinggan',
        code: 'BPN',
      ),
      ticketPrice: 1500000,
      hotelPrice: 700000,
    ),
    'Kalimantan Utara': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Juwata', code: 'TRK'),
      ticketPrice: 1900000,
      hotelPrice: 550000,
    ),
    'Sulawesi Utara': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Sam Ratulangi', code: 'MDC'),
      ticketPrice: 1700000,
      hotelPrice: 650000,
    ),
    'Sulawesi Tengah': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Mutiara SIS Al-Jufri', code: 'PLW'),
      ticketPrice: 1600000,
      hotelPrice: 500000,
    ),
    'Sulawesi Selatan': RegionalTravelDefaults(
      airport: AirportInfo(
        name: 'Bandara Internasional Sultan Hasanuddin',
        code: 'UPG',
      ),
      ticketPrice: 1300000,
      hotelPrice: 600000,
    ),
    'Sulawesi Tenggara': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Haluoleo', code: 'KDI'),
      ticketPrice: 1750000,
      hotelPrice: 500000,
    ),
    'Gorontalo': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Djalaluddin', code: 'GTO'),
      ticketPrice: 1850000,
      hotelPrice: 450000,
    ),
    'Sulawesi Barat': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Tampa Padang', code: 'MJU'),
      ticketPrice: 1900000,
      hotelPrice: 450000,
    ),
    'Maluku': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Pattimura', code: 'AMQ'),
      ticketPrice: 2100000,
      hotelPrice: 600000,
    ),
    'Maluku Utara': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Sultan Babullah', code: 'TTE'),
      ticketPrice: 2200000,
      hotelPrice: 600000,
    ),
    'Papua': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Dortheys Hiyo Eluay', code: 'DJJ'),
      ticketPrice: 3200000,
      hotelPrice: 750000,
    ),
    'Papua Barat': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Rendani', code: 'MKW'),
      ticketPrice: 2700000,
      hotelPrice: 600000,
    ),
    'Papua Selatan': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Mopah', code: 'MKQ'),
      ticketPrice: 3500000,
      hotelPrice: 700000,
    ),
    'Papua Tengah': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Douw Aturure', code: 'NBX'),
      ticketPrice: 3400000,
      hotelPrice: 650000,
    ),
    'Papua Pegunungan': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Wamena', code: 'WMX'),
      ticketPrice: 4000000,
      hotelPrice: 800000,
    ),
    'Papua Barat Daya': RegionalTravelDefaults(
      airport: AirportInfo(name: 'Bandara Domine Eduard Osok', code: 'SOQ'),
      ticketPrice: 2500000,
      hotelPrice: 750000,
    ),
  };

  static const _airportNamesByCode = <String, String>{
    'AAP': 'Bandara Aji Pangeran Tumenggung Pranoto',
    'BDO': 'Bandara Husein Sastranegara',
    'BMU': 'Bandara Sultan Muhammad Salahuddin',
    'BWX': 'Bandara Banyuwangi',
    'BUW': 'Bandara Betoambari',
    'CBN': 'Bandara Cakrabhuwana',
    'DPS': 'Bandara Internasional I Gusti Ngurah Rai',
    'ENE': 'Bandara H. Hasan Aroeboesman',
    'FKQ': 'Bandara Fakfak',
    'KJT': 'Bandara Internasional Kertajati',
    'LBJ': 'Bandara Komodo',
    'LUV': 'Bandara Karel Sadsuitubun',
    'MLG': 'Bandara Abdul Rachman Saleh',
    'PKN': 'Bandara Iskandar',
    'SOC': 'Bandara Adi Soemarmo',
    'TJQ': 'Bandara H.A.S. Hanandjoeddin',
    'TNJ': 'Bandara Raja Haji Abdullah',
    'YIA': 'Bandara Internasional Yogyakarta',
    'WMX': 'Bandara Wamena',
  };

  static final List<ProvinceTravelData> provinces =
      List<ProvinceTravelData>.unmodifiable(
        indonesiaAdministrativeAreas.entries.map((entry) {
          final defaults = _regionalDefaults[entry.key];
          if (defaults == null) {
            throw StateError('Data bandara belum tersedia untuk ${entry.key}');
          }
          final featured = _featuredProvinces.firstWhere(
            (province) => province.name == entry.key,
            orElse: () =>
                ProvinceTravelData(name: entry.key, destinations: const []),
          );
          final administrativeDestinations = entry.value.map(
            (name) => TravelDestination(
              name: name,
              province: entry.key,
              airportName: defaults.airport.name,
              airportCode: defaults.airport.code,
              hotelPricePerNight: defaults.hotelPrice,
              flightPriceFromJakarta: defaults.ticketPrice,
              hotelOptions: sampleHotels(name, defaults.hotelPrice),
            ),
          );
          return ProvinceTravelData(
            name: entry.key,
            destinations: List.unmodifiable([
              ...featured.destinations,
              ...administrativeDestinations,
            ]),
          );
        }),
      );

  static const airlines = <AirlineOption>[
    AirlineOption(
      name: 'Garuda Indonesia',
      flightNumber: 'GA 402',
      departure: '07:00',
      arrival: '09:50',
      price: 1850000,
      colorValue: 0xFF1687E8,
    ),
    AirlineOption(
      name: 'Batik Air',
      flightNumber: 'ID 6504',
      departure: '10:25',
      arrival: '13:15',
      price: 1425000,
      colorValue: 0xFFCA3434,
    ),
    AirlineOption(
      name: 'AirAsia',
      flightNumber: 'QZ 7520',
      departure: '15:40',
      arrival: '18:30',
      price: 985000,
      colorValue: 0xFFDB3547,
    ),
    AirlineOption(
      name: 'Lion Air',
      flightNumber: 'JT 610',
      departure: '08:30',
      arrival: '11:20',
      price: 1100000,
      colorValue: 0xFFE53935,
    ),
    AirlineOption(
      name: 'Citilink',
      flightNumber: 'QG 802',
      departure: '12:15',
      arrival: '15:05',
      price: 1250000,
      colorValue: 0xFF62A744,
    ),
    AirlineOption(
      name: 'Super Air Jet',
      flightNumber: 'IU 740',
      departure: '17:20',
      arrival: '20:10',
      price: 1050000,
      colorValue: 0xFF392A7B,
    ),
    AirlineOption(
      name: 'Sriwijaya Air',
      flightNumber: 'SJ 182',
      departure: '19:10',
      arrival: '22:00',
      price: 1350000,
      colorValue: 0xFF174A8B,
    ),
  ];

  static final List<TravelOrder> _orders = [];

  static final List<TravelDestination> destinations =
      List<TravelDestination>.unmodifiable(
        provinces.expand((province) => province.destinations),
      );

  static int get administrativeAreaCount => indonesiaAdministrativeAreas.values
      .fold<int>(0, (total, areas) => total + areas.length);

  static AirportInfo airportFor(String province) {
    final defaults = _regionalDefaults[province];
    if (defaults == null) {
      throw ArgumentError.value(province, 'province', 'Unknown province');
    }
    return defaults.airport;
  }

  static String airportNameForCode(String code, String province) =>
      _airportNamesByCode[code] ?? airportFor(province).name;

  static List<HotelOption> sampleHotels(String destination, int basePrice) =>
      List<HotelOption>.unmodifiable([
        HotelOption(
          name: 'Hotel budget (contoh) - $destination',
          pricePerNight: (basePrice * 0.75).round(),
        ),
        HotelOption(
          name: 'Hotel standar (contoh) - $destination',
          pricePerNight: basePrice,
        ),
        HotelOption(
          name: 'Hotel premium (contoh) - $destination',
          pricePerNight: (basePrice * 1.5).round(),
        ),
      ]);

  static TravelDestination? findDestination(String input) {
    final normalizedInput = input.trim().toLowerCase();
    if (normalizedInput.isEmpty) return null;

    for (final destination in destinations) {
      final labels = [
        destination.searchLabel,
        '${destination.name} (${destination.resolvedAirportCode})',
        '${destination.name}, ${destination.province}',
        destination.name,
      ];
      if (labels.any((label) => label.toLowerCase() == normalizedInput)) {
        return destination;
      }
    }
    return null;
  }

  static List<TravelOrder> get orders => List.unmodifiable(_orders);

  static void addOrder(TravelOrder order) => _orders.add(order);

  static void clearOrders() => _orders.clear();
}
