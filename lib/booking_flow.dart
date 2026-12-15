import 'package:flutter/material.dart';
import 'travel_data.dart';

const _blue = Color(0xFF0194F3);
const _ink = Color(0xFF1F2D3D);
const _muted = Color(0xFF687C93);
const _pageBackground = Color(0xFFF5F8FC);

Future<FlightBooking?> startFlightBooking(BuildContext context) async {
  final query = await Navigator.of(context).push<FlightSearchQuery>(
    MaterialPageRoute(builder: (context) => const FlightSearchPage()),
  );
  if (query == null || !context.mounted) return null;

  final offer = await Navigator.of(context).push<FlightOffer>(
    MaterialPageRoute(builder: (context) => FlightResultsPage(query: query)),
  );
  if (offer == null || !context.mounted) return null;

  return Navigator.of(context).push<FlightBooking>(
    MaterialPageRoute(
      builder: (context) => FlightCheckoutPage(query: query, offer: offer),
    ),
  );
}

class FlightSearchQuery {
  const FlightSearchQuery({
    required this.origin,
    required this.destination,
    required this.date,
    required this.passengers,
    this.originLocation,
    this.destinationLocation,
  });

  final String origin;
  final String destination;
  final DateTime date;
  final int passengers;
  final TravelDestination? originLocation;
  final TravelDestination? destinationLocation;
}

class FlightOffer {
  const FlightOffer({
    required this.airline,
    required this.flightNumber,
    required this.departure,
    required this.arrival,
    required this.duration,
    required this.price,
    required this.color,
  });

  final String airline;
  final String flightNumber;
  final String departure;
  final String arrival;
  final String duration;
  final int price;
  final Color color;
}

class FlightBooking {
  const FlightBooking({
    required this.origin,
    required this.destination,
    required this.date,
    required this.offer,
    required this.bookingCode,
    required this.passengerNames,
    required this.email,
    required this.phone,
    required this.totalPrice,
    required this.paymentMethod,
    this.originAirport,
    this.destinationAirport,
  });

  final String origin;
  final String destination;
  final DateTime date;
  final FlightOffer offer;
  final String bookingCode;
  final List<String> passengerNames;
  final String email;
  final String phone;
  final int totalPrice;
  final String paymentMethod;
  final AirportInfo? originAirport;
  final AirportInfo? destinationAirport;

  String get routeName => '$origin → $destination';
  String get dateLabel => _formatDate(date);
}

class FlightSearchPage extends StatefulWidget {
  const FlightSearchPage({super.key});

  @override
  State<FlightSearchPage> createState() => _FlightSearchPageState();
}

class _FlightSearchPageState extends State<FlightSearchPage> {
  final _originController = TextEditingController(text: 'Jakarta (CGK)');
  final _destinationController = TextEditingController(
    text: 'Denpasar, Bali (DPS)',
  );
  TravelDestination? _originLocation;
  TravelDestination? _destinationLocation;
  DateTime _date = DateTime.now().add(const Duration(days: 14));
  int _passengers = 1;

  @override
  void initState() {
    super.initState();
    _originLocation = TravelData.findDestination(_originController.text);
    _destinationLocation = TravelData.findDestination(
      _destinationController.text,
    );
  }

  @override
  void dispose() {
    _originController.dispose();
    _destinationController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _date.isBefore(DateTime.now()) ? DateTime.now() : _date,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      helpText: 'Pilih tanggal keberangkatan',
    );
    if (selected != null) setState(() => _date = selected);
  }

  void _searchFlights() {
    final origin = _originController.text.trim();
    final destination = _destinationController.text.trim();
    if (origin.isEmpty || destination.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Isi kota asal dan tujuan terlebih dahulu'),
        ),
      );
      return;
    }
    if (origin == destination) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kota asal dan tujuan harus berbeda')),
      );
      return;
    }
    Navigator.pop(
      context,
      FlightSearchQuery(
        origin: origin,
        destination: destination,
        date: _date,
        passengers: _passengers,
        originLocation: _originLocation ?? TravelData.findDestination(origin),
        destinationLocation:
            _destinationLocation ?? TravelData.findDestination(destination),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBackground,
      appBar: AppBar(
        title: const Text('Cari Tiket Pesawat'),
        backgroundColor: Colors.white,
        foregroundColor: _ink,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: _surface(),
            child: Column(
              children: [
                _AirportField(
                  controller: _originController,
                  label: 'Kota asal',
                  icon: Icons.flight_takeoff_rounded,
                  onDestinationChanged: (destination) {
                    setState(() => _originLocation = destination);
                  },
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton.filledTonal(
                    key: const ValueKey('swap-airports'),
                    tooltip: 'Tukar kota',
                    onPressed: () {
                      final origin = _originController.text;
                      final originLocation = _originLocation;
                      _originController.text = _destinationController.text;
                      _destinationController.text = origin;
                      setState(() {
                        _originLocation = _destinationLocation;
                        _destinationLocation = originLocation;
                      });
                    },
                    icon: const Icon(Icons.swap_vert_rounded),
                  ),
                ),
                _AirportField(
                  controller: _destinationController,
                  label: 'Kota tujuan',
                  icon: Icons.location_on_rounded,
                  onDestinationChanged: (destination) {
                    setState(() => _destinationLocation = destination);
                  },
                ),
                const SizedBox(height: 18),
                _ChoiceTile(
                  icon: Icons.calendar_month_rounded,
                  title: 'Tanggal keberangkatan',
                  subtitle: _formatDate(_date),
                  onTap: _selectDate,
                ),
                const SizedBox(height: 10),
                _PassengerStepper(
                  count: _passengers,
                  onChanged: (value) => setState(() => _passengers = value),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 50,
            child: FilledButton.icon(
              key: const ValueKey('search-flights'),
              onPressed: _searchFlights,
              icon: const Icon(Icons.search_rounded),
              label: const Text('Cari Penerbangan'),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Harga tiket dan hotel merupakan estimasi demo. Bandara tiap kabupaten/kota memakai bandara acuan provinsi.',
            textAlign: TextAlign.center,
            style: TextStyle(color: _muted, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _AirportField extends StatefulWidget {
  const _AirportField({
    required this.controller,
    required this.label,
    required this.icon,
    required this.onDestinationChanged,
  });

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final ValueChanged<TravelDestination?> onDestinationChanged;

  @override
  State<_AirportField> createState() => _AirportFieldState();
}

class _AirportFieldState extends State<_AirportField> {
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RawAutocomplete<TravelDestination>(
      textEditingController: widget.controller,
      focusNode: _focusNode,
      displayStringForOption: (destination) => destination.searchLabel,
      optionsBuilder: (value) {
        final query = value.text.trim().toLowerCase();
        if (query.length < 2 ||
            (value.text.contains('(') &&
                TravelData.findDestination(value.text) != null)) {
          return const <TravelDestination>[];
        }

        return TravelData.destinations
            .where((destination) {
              return destination.name.toLowerCase().contains(query) ||
                  destination.province.toLowerCase().contains(query) ||
                  destination.resolvedAirportCode.toLowerCase() == query;
            })
            .take(8);
      },
      fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
        return TextField(
          controller: controller,
          focusNode: focusNode,
          textCapitalization: TextCapitalization.words,
          onChanged: (_) => widget.onDestinationChanged(null),
          onSubmitted: (_) => onFieldSubmitted(),
          decoration: InputDecoration(
            labelText: widget.label,
            prefixIcon: Icon(widget.icon, color: _blue),
            suffixIcon: const Icon(Icons.search_rounded, color: _muted),
            filled: true,
            fillColor: _pageBackground,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        );
      },
      optionsViewBuilder: (context, onSelected, options) {
        final destinations = options.toList(growable: false);
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(14),
            clipBehavior: Clip.antiAlias,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 320),
              child: ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: destinations.length,
                itemBuilder: (context, index) {
                  final destination = destinations[index];
                  final cheapestHotel = destination.hotels.first;
                  return ListTile(
                    dense: true,
                    title: Text(
                      destination.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      '${destination.province} · ${destination.resolvedAirportName} (${destination.resolvedAirportCode})\n'
                      'Tiket dasar ${_formatRupiah(destination.baseTicketPrice)} · '
                      'Hotel mulai ${_formatRupiah(cheapestHotel.pricePerNight)}/malam',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    isThreeLine: true,
                    onTap: () {
                      onSelected(destination);
                      widget.controller.value = TextEditingValue(
                        text: destination.searchLabel,
                        selection: TextSelection.collapsed(
                          offset: destination.searchLabel.length,
                        ),
                      );
                      widget.onDestinationChanged(destination);
                    },
                  );
                },
              ),
            ),
          ),
        );
      },
      onSelected: widget.onDestinationChanged,
    );
  }
}

class FlightResultsPage extends StatelessWidget {
  const FlightResultsPage({required this.query, super.key});

  final FlightSearchQuery query;

  List<FlightOffer> get _offers => TravelData.airlines
      .map((airline) {
        final destinationFare =
            query.destinationLocation?.flightPriceFromJakarta;
        final price = destinationFare == null || destinationFare == 0
            ? airline.price
            : destinationFare + airline.price - 1100000;
        return FlightOffer(
          airline: airline.name,
          flightNumber: airline.flightNumber,
          departure: airline.departure,
          arrival: airline.arrival,
          duration: '1j 50m · Langsung',
          price: price > 0 ? price : 100000,
          color: Color(airline.colorValue),
        );
      })
      .toList(growable: false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBackground,
      appBar: AppBar(
        title: const Text('Pilih Penerbangan'),
        backgroundColor: Colors.white,
        foregroundColor: _ink,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: _surface(),
            child: Row(
              children: [
                const Icon(Icons.flight_rounded, color: _blue),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${query.origin} → ${query.destination}',
                        style: const TextStyle(
                          color: _ink,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${_formatDate(query.date)} · ${query.passengers} penumpang',
                        style: const TextStyle(color: _muted, fontSize: 12),
                      ),
                      if (query.destinationLocation case final destination?)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            '${destination.resolvedAirportName} (${destination.resolvedAirportCode}) · '
                            'Tiket dasar dari Jakarta ${_formatRupiah(destination.baseTicketPrice)} · '
                            'Hotel mulai ${_formatRupiah(destination.hotels.first.pricePerNight)}/malam',
                            style: const TextStyle(color: _muted, fontSize: 10),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            '${_offers.length} penerbangan tersedia',
            style: const TextStyle(
              color: _ink,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          for (final offer in _offers) ...[
            _FlightOfferCard(
              offer: offer,
              origin: query.origin,
              destination: query.destination,
              onSelect: () => Navigator.pop(context, offer),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _FlightOfferCard extends StatelessWidget {
  const _FlightOfferCard({
    required this.offer,
    required this.origin,
    required this.destination,
    required this.onSelect,
  });

  final FlightOffer offer;
  final String origin;
  final String destination;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _surface(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: offer.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(Icons.flight_rounded, color: offer.color),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      offer.airline,
                      style: const TextStyle(
                        color: _ink,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      offer.flightNumber,
                      style: const TextStyle(color: _muted, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.luggage_outlined, color: _muted, size: 19),
              const SizedBox(width: 4),
              const Text(
                'Bagasi',
                style: TextStyle(color: _muted, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _FlightTime(label: offer.departure, caption: origin),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      offer.duration,
                      style: const TextStyle(color: _muted, fontSize: 10),
                    ),
                    const SizedBox(height: 5),
                    const Divider(height: 1, color: Color(0xFFCAD5DF)),
                    const SizedBox(height: 5),
                    const Icon(Icons.flight_rounded, color: _blue, size: 16),
                  ],
                ),
              ),
              _FlightTime(label: offer.arrival, caption: destination),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: Color(0xFFEDF1F5)),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text(
                'Mulai dari',
                style: TextStyle(color: _muted, fontSize: 11),
              ),
              const Spacer(),
              Text(
                _formatRupiah(offer.price),
                style: const TextStyle(
                  color: _ink,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Text(
                ' /orang',
                style: TextStyle(color: _muted, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 42,
            child: FilledButton(
              onPressed: onSelect,
              child: const Text('Pilih Tiket'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FlightTime extends StatelessWidget {
  const _FlightTime({required this.label, required this.caption});

  final String label;
  final String caption;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 78,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: _ink,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: _muted, fontSize: 9),
          ),
        ],
      ),
    );
  }
}

class FlightCheckoutPage extends StatefulWidget {
  const FlightCheckoutPage({
    required this.query,
    required this.offer,
    super.key,
  });

  final FlightSearchQuery query;
  final FlightOffer offer;

  @override
  State<FlightCheckoutPage> createState() => _FlightCheckoutPageState();
}

class _FlightCheckoutPageState extends State<FlightCheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'agnespele6@gmail.com');
  final _phoneController = TextEditingController(text: '082188083011');
  late List<TextEditingController> _passengerControllers;
  int _passengers = 1;
  String _paymentMethod = 'Transfer Bank';

  static const _paymentMethods = [
    ('Transfer Bank', Icons.account_balance_rounded),
    ('Kartu Kredit/Debit', Icons.credit_card_rounded),
    ('E-wallet', Icons.account_balance_wallet_rounded),
  ];

  @override
  void initState() {
    super.initState();
    _passengers = widget.query.passengers;
    _passengerControllers = List.generate(
      _passengers,
      (index) => TextEditingController(text: index == 0 ? 'Agnes Lani' : ''),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    for (final controller in _passengerControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _setPassengerCount(int count) {
    if (count < 1 || count > 6) return;
    setState(() {
      while (_passengerControllers.length < count) {
        _passengerControllers.add(TextEditingController());
      }
      while (_passengerControllers.length > count) {
        _passengerControllers.removeLast().dispose();
      }
      _passengers = count;
    });
  }

  int get _totalPrice => widget.offer.price * _passengers + 15000 * _passengers;

  Future<void> _submitBooking() async {
    if (!_formKey.currentState!.validate()) return;

    final code =
        'TVL-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}';
    final booking = FlightBooking(
      origin: widget.query.origin,
      destination: widget.query.destination,
      date: widget.query.date,
      offer: widget.offer,
      bookingCode: code,
      passengerNames: _passengerControllers
          .map((controller) => controller.text.trim())
          .toList(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      totalPrice: _totalPrice,
      paymentMethod: _paymentMethod,
      originAirport: widget.query.originLocation?.airport,
      destinationAirport: widget.query.destinationLocation?.airport,
    );

    TravelData.addOrder(
      TravelOrder(
        bookingCode: booking.bookingCode,
        origin: booking.origin,
        destination: booking.destination,
        airline: booking.offer.airline,
        passengerCount: booking.passengerNames.length,
        passengerNames: booking.passengerNames,
        email: booking.email,
        phone: booking.phone,
        paymentMethod: booking.paymentMethod,
        totalPrice: booking.totalPrice,
        bookedAt: DateTime.now(),
        originAirport: booking.originAirport,
        destinationAirport: booking.destinationAirport,
      ),
    );

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        icon: const Icon(
          Icons.check_circle_rounded,
          color: Color(0xFF229A70),
          size: 44,
        ),
        title: const Text('Pembayaran berhasil'),
        content: Text('Pesanan $code siap dilihat di menu Pesanan.'),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Lihat Pesanan'),
          ),
        ],
      ),
    );
    if (mounted) {
      Navigator.pop(context, booking);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBackground,
      appBar: AppBar(
        title: const Text('Pemesanan'),
        backgroundColor: Colors.white,
        foregroundColor: _ink,
      ),
      body: Form(
        key: _formKey,
        child: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
            children: [
              _buildFlightSummary(),
              const SizedBox(height: 18),
              _buildPassengerSection(),
              const SizedBox(height: 18),
              _buildContactSection(),
              const SizedBox(height: 18),
              _buildPaymentSection(),
              const SizedBox(height: 18),
              _buildPriceSummary(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [BoxShadow(color: Color(0x10193B5A), blurRadius: 12)],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total pembayaran',
                      style: TextStyle(color: _muted, fontSize: 10),
                    ),
                    Text(
                      _formatRupiah(_totalPrice),
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton(
                key: const ValueKey('pay-booking'),
                onPressed: _submitBooking,
                child: const Text('Bayar Sekarang'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFlightSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _surface(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Penerbangan pilihan',
            style: TextStyle(
              color: _ink,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 11),
          Text(
            '${widget.query.origin} → ${widget.query.destination}',
            style: const TextStyle(color: _ink, fontWeight: FontWeight.w700),
          ),
          if (widget.query.originLocation != null) ...[
            const SizedBox(height: 5),
            Text(
              'Bandara asal: ${widget.query.originLocation!.airport.label}',
              style: const TextStyle(color: _muted, fontSize: 10),
            ),
          ],
          if (widget.query.destinationLocation != null) ...[
            const SizedBox(height: 4),
            Text(
              'Bandara tujuan: ${widget.query.destinationLocation!.airport.label}',
              style: const TextStyle(color: _muted, fontSize: 10),
            ),
          ],
          const SizedBox(height: 4),
          Text(
            '${widget.offer.airline} · ${widget.offer.flightNumber} · ${_formatDate(widget.query.date)}',
            style: const TextStyle(color: _muted, fontSize: 11),
          ),
          const SizedBox(height: 4),
          Text(
            '${widget.offer.departure} – ${widget.offer.arrival}',
            style: const TextStyle(color: _muted, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildPassengerSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _surface(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Data penumpang',
            style: TextStyle(
              color: _ink,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          _PassengerStepper(count: _passengers, onChanged: _setPassengerCount),
          const SizedBox(height: 12),
          for (var index = 0; index < _passengers; index++) ...[
            if (index > 0) const SizedBox(height: 12),
            TextFormField(
              key: ValueKey('passenger-name-$index'),
              controller: _passengerControllers[index],
              textCapitalization: TextCapitalization.words,
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Nama penumpang wajib diisi'
                  : null,
              decoration: InputDecoration(
                label: Text(
                  'Nama penumpang ${index + 1} sesuai identitas',
                  maxLines: 2,
                  softWrap: true,
                ),
                floatingLabelBehavior: FloatingLabelBehavior.always,
                prefixIcon: const Icon(Icons.person_outline_rounded),
                contentPadding: const EdgeInsets.fromLTRB(12, 22, 12, 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildContactSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _surface(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Informasi kontak',
            style: TextStyle(
              color: _ink,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            key: const ValueKey('contact-email'),
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            validator: (value) => value == null || !value.contains('@')
                ? 'Masukkan email yang valid'
                : null,
            decoration: InputDecoration(
              labelText: 'Email e-ticket',
              prefixIcon: const Icon(Icons.mail_outline_rounded),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            key: const ValueKey('contact-phone'),
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            validator: (value) => value == null || value.trim().length < 8
                ? 'Masukkan nomor telepon yang valid'
                : null,
            decoration: InputDecoration(
              labelText: 'Nomor telepon',
              prefixIcon: const Icon(Icons.phone_outlined),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSection() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _surface(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Metode pembayaran',
            style: TextStyle(
              color: _ink,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          for (final method in _paymentMethods)
            InkWell(
              onTap: () => setState(() => _paymentMethod = method.$1),
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 7),
                child: Row(
                  children: [
                    Icon(method.$2, color: _blue, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        method.$1,
                        style: const TextStyle(
                          color: _ink,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(
                      _paymentMethod == method.$1
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_off_rounded,
                      color: _paymentMethod == method.$1 ? _blue : _muted,
                      size: 20,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPriceSummary() {
    final flightTotal = widget.offer.price * _passengers;
    final serviceFee = 15000 * _passengers;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _surface(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Rincian harga',
            style: TextStyle(
              color: _ink,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          _PriceRow(
            label: 'Tiket ($_passengers penumpang)',
            price: _formatRupiah(flightTotal),
          ),
          const SizedBox(height: 8),
          _PriceRow(label: 'Biaya layanan', price: _formatRupiah(serviceFee)),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 11),
            child: Divider(height: 1),
          ),
          _PriceRow(
            label: 'Total',
            price: _formatRupiah(_totalPrice),
            emphasized: true,
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({
    required this.label,
    required this.price,
    this.emphasized = false,
  });

  final String label;
  final String price;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: emphasized ? _ink : _muted,
              fontSize: emphasized ? 13 : 11,
              fontWeight: emphasized ? FontWeight.w800 : FontWeight.w500,
            ),
          ),
        ),
        Text(
          price,
          style: TextStyle(
            color: _ink,
            fontSize: emphasized ? 14 : 11,
            fontWeight: emphasized ? FontWeight.w900 : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _PassengerStepper extends StatelessWidget {
  const _PassengerStepper({required this.count, required this.onChanged});

  final int count;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.people_alt_rounded, color: _blue, size: 20),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            'Penumpang',
            style: const TextStyle(
              color: _ink,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        IconButton(
          key: const ValueKey('decrease-passenger-count'),
          tooltip: 'Kurangi penumpang',
          onPressed: count > 1 ? () => onChanged(count - 1) : null,
          icon: const Icon(Icons.remove_circle_outline_rounded),
          color: _blue,
          visualDensity: VisualDensity.compact,
        ),
        Text(
          '$count',
          key: const ValueKey('passenger-count'),
          style: const TextStyle(color: _ink, fontWeight: FontWeight.w800),
        ),
        IconButton(
          key: const ValueKey('increase-passenger-count'),
          tooltip: 'Tambah penumpang',
          onPressed: count < 6 ? () => onChanged(count + 1) : null,
          icon: const Icon(Icons.add_circle_outline_rounded),
          color: _blue,
          visualDensity: VisualDensity.compact,
        ),
      ],
    );
  }
}

class _ChoiceTile extends StatelessWidget {
  const _ChoiceTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      tileColor: _pageBackground,
      leading: Icon(icon, color: _blue),
      title: Text(title, style: const TextStyle(color: _muted, fontSize: 10)),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          color: _ink,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
      trailing: const Icon(Icons.chevron_right_rounded, color: _muted),
    );
  }
}

BoxDecoration _surface() => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(18),
  boxShadow: const [
    BoxShadow(color: Color(0x08193B5A), blurRadius: 14, offset: Offset(0, 4)),
  ],
);

String _formatRupiah(int amount) {
  final digits = amount.toString();
  final grouped = digits.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (match) => '.',
  );
  return 'Rp$grouped';
}

String _formatDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}
