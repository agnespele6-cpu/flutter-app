import 'package:flutter/material.dart';
import 'booking_flow.dart';

const _travelokaBlue = Color(0xFF0194F3);
const _ink = Color(0xFF1F2D3D);
const _muted = Color(0xFF687C93);

void main() {
  runApp(const TravelokaApp());
}

class TravelokaApp extends StatelessWidget {
  const TravelokaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Traveloka',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: _travelokaBlue,
          primary: _travelokaBlue,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F8FC),
        fontFamily: 'Roboto',
      ),
      home: const TravelHomePage(),
    );
  }
}

class TravelHomePage extends StatefulWidget {
  const TravelHomePage({super.key});

  @override
  State<TravelHomePage> createState() => _TravelHomePageState();
}

class _TravelHomePageState extends State<TravelHomePage> {
  final PageController _pageController = PageController(viewportFraction: 0.9);
  int _currentPage = 0;
  int _selectedTab = 0;
  final List<_Booking> _bookings = [
    _Booking(
      name: 'Hotel Indigo Bali Seminyak Beach',
      type: 'Hotel',
      code: 'TVL-24081901',
      date: '19–22 Des 2026',
      status: 'E-tiket / Aktif',
      icon: Icons.hotel_rounded,
      color: Color(0xFFEE9B68),
    ),
    _Booking(
      name: 'Tiket Pesawat Jakarta – Bali',
      type: 'Pesawat',
      code: 'TVL-24081572',
      date: '15 Des 2026',
      status: 'Menunggu Pembayaran',
      icon: Icons.flight_rounded,
      color: Color(0xFF648FEA),
    ),
    _Booking(
      name: 'Tiket Kereta Jakarta – Yogyakarta',
      type: 'Kereta Api',
      code: 'TVL-24080136',
      date: '1 Des 2026',
      status: 'Selesai',
      icon: Icons.train_rounded,
      color: Color(0xFF8A65D6),
    ),
  ];

  static const _promos = [
    _Promo(
      eyebrow: 'TRAVEL SERU, HARGA HEMAT',
      title: 'Liburan impian\nmulai dari sini',
      detail: 'Diskon hotel hingga 40%',
      icon: Icons.beach_access_rounded,
      colors: [Color(0xFF0077D9), Color(0xFF43C6E8)],
      badge: 'HEMAT 40%',
    ),
    _Promo(
      eyebrow: 'SAATNYA JALAN-JALAN',
      title: 'Terbang ke destinasi\nfavoritmu',
      detail: 'Promo tiket pesawat pilihan',
      icon: Icons.flight_takeoff_rounded,
      colors: [Color(0xFF6655D9), Color(0xFFB36DE0)],
      badge: 'MULAI 299RB',
    ),
    _Promo(
      eyebrow: 'MAKIN BANYAK PILIHAN',
      title: 'Petualangan baru\nmenantimu',
      detail: 'Pesan aktivitas seru sekarang',
      icon: Icons.explore_rounded,
      colors: [Color(0xFF00A88F), Color(0xFF54C88A)],
      badge: 'JELAJAHI',
    ),
  ];

  static const _services = [
    _Service('Pesawat', Icons.flight_rounded, Color(0xFF1687E8)),
    _Service('Hotel', Icons.hotel_rounded, Color(0xFFEF7A48)),
    _Service('Kereta Api', Icons.train_rounded, Color(0xFF8A65D6)),
    _Service('Aktivitas', Icons.local_activity_rounded, Color(0xFF16A88A)),
    _Service('Antar Jemput', Icons.directions_car_rounded, Color(0xFF4A83C6)),
    _Service('Bus & Travel', Icons.directions_bus_rounded, Color(0xFFDD9C35)),
    _Service('Kuliner', Icons.restaurant_rounded, Color(0xFFE56D83)),
    _Service('Lainnya', Icons.grid_view_rounded, Color(0xFF54728F)),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'traveloka',
          style: TextStyle(
            color: _travelokaBlue,
            fontWeight: FontWeight.w800,
            letterSpacing: -1,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: _ink,
        actions: [
          IconButton(
            tooltip: 'Notifikasi',
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          Builder(
            builder: (context) => IconButton(
              tooltip: 'Menu lainnya',
              onPressed: () => Scaffold.of(context).openEndDrawer(),
              icon: const Icon(Icons.more_vert_rounded),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(color: _travelokaBlue),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    'Jelajahi Traveloka',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              _drawerDestination(context, 'Beranda', Icons.home_rounded, 0),
              _drawerDestination(
                context,
                'Pesanan',
                Icons.receipt_long_rounded,
                1,
              ),
              _drawerDestination(context, 'Favorit', Icons.favorite_rounded, 2),
              _drawerDestination(context, 'Akun', Icons.person_rounded, 3),
            ],
          ),
        ),
      ),
      endDrawer: Drawer(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text(
                'Akses cepat',
                style: TextStyle(
                  color: _ink,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(
                  Icons.flight_takeoff_rounded,
                  color: _travelokaBlue,
                ),
                title: const Text('Book Tickets'),
                subtitle: const Text('Cari dan pesan tiket pesawat'),
                onTap: () {
                  Navigator.pop(context);
                  _startFlightBooking();
                },
              ),
              ListTile(
                leading: const Icon(Icons.hotel_rounded, color: _travelokaBlue),
                title: const Text('Hotels'),
                subtitle: const Text('Lihat rekomendasi hotel'),
                onTap: () {
                  Navigator.pop(context);
                  setState(() => _selectedTab = 2);
                },
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _selectedTab,
          children: [
            _buildHomeContent(),
            _OrdersPage(bookings: _bookings),
            const _FavoritesPage(),
            const _AccountPage(),
          ],
        ),
      ),
      floatingActionButton: _selectedTab == 0
          ? FloatingActionButton.extended(
              key: const ValueKey('fab-book-tickets'),
              onPressed: _startFlightBooking,
              icon: const Icon(Icons.flight_takeoff_rounded),
              label: const Text('Book Tickets'),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        onTap: (index) {
          setState(() => _selectedTab = index);
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: _travelokaBlue,
        unselectedItemColor: _muted,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long_rounded),
            label: 'Pesanan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border_rounded),
            activeIcon: Icon(Icons.favorite_rounded),
            label: 'Favorit',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Akun',
          ),
        ],
      ),
    );
  }

  Widget _drawerDestination(
    BuildContext context,
    String title,
    IconData icon,
    int index,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      selected: _selectedTab == index,
      onTap: () {
        Navigator.pop(context);
        setState(() => _selectedTab = index);
      },
    );
  }

  Widget _buildHomeContent() {
    return CustomScrollView(
      key: const PageStorageKey('home'),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 96),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _buildLocation(),
              const SizedBox(height: 15),
              _buildFlightSearchShortcut(),
              const SizedBox(height: 15),
              _buildSearchBox(),
              const SizedBox(height: 27),
              _buildSectionHeading('Mau ke mana hari ini?', 'Lihat semua'),
              const SizedBox(height: 15),
              _buildServiceGrid(),
              const SizedBox(height: 27),
              _buildSectionHeading('Upcoming Flights', 'Lihat pesanan'),
              const SizedBox(height: 14),
              _buildUpcomingFlights(),
              const SizedBox(height: 27),
              _buildSectionHeading('Hotels', 'Lihat semua'),
              const SizedBox(height: 14),
              _buildHotelCards(),
              const SizedBox(height: 28),
              _buildSectionHeading('Promo spesial buat kamu', 'Lihat semua'),
              const SizedBox(height: 14),
              _buildPromoCarousel(),
              const SizedBox(height: 12),
              _buildCarouselIndicator(),
              const SizedBox(height: 27),
              _buildSectionHeading('Destinasi favorit', 'Jelajahi'),
              const SizedBox(height: 14),
              _buildDestinationCards(),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildLocation() {
    return Row(
      children: [
        const Icon(Icons.location_on_rounded, color: _travelokaBlue, size: 19),
        const SizedBox(width: 5),
        const Text(
          'Lokasi kamu',
          style: TextStyle(color: _muted, fontSize: 12),
        ),
        const SizedBox(width: 5),
        const Text(
          'Jakarta, Indonesia',
          style: TextStyle(
            color: _ink,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
        const Icon(Icons.keyboard_arrow_down_rounded, color: _ink, size: 19),
      ],
    );
  }

  Widget _buildSearchBox() {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0B193B5A),
            blurRadius: 16,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        readOnly: true,
        onTap: _startFlightBooking,
        textInputAction: TextInputAction.search,
        decoration: const InputDecoration(
          hintText: 'Search flights, hotels, or destinations',
          hintStyle: TextStyle(color: Color(0xFF9AA9B8), fontSize: 13),
          prefixIcon: Icon(Icons.search_rounded, color: _travelokaBlue),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 17),
        ),
      ),
    );
  }

  Widget _buildFlightSearchShortcut() {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(17),
      child: InkWell(
        key: const ValueKey('flight-search-shortcut'),
        onTap: _startFlightBooking,
        borderRadius: BorderRadius.circular(17),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  color: const Color(0xFFE7F4FE),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.flight_takeoff_rounded,
                  color: _travelokaBlue,
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Book Tickets',
                      style: TextStyle(
                        color: _ink,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Cari jadwal dan harga terbaik',
                      style: TextStyle(color: _muted, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, size: 15),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUpcomingFlights() {
    final booking = _bookings.firstWhere(
      (item) => item.type == 'Pesawat' || item.type.contains('penumpang'),
      orElse: () => _bookings.first,
    );
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: booking.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(Icons.flight_rounded, color: booking.color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${booking.date} · ${booking.code}',
                      style: const TextStyle(color: _muted, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: _muted),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => setState(() => _selectedTab = 1),
              child: const Text('Lihat pesanan'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHotelCards() {
    const hotels = [
      (
        name: 'Hotel Indigo Bali Seminyak Beach',
        location: 'Seminyak, Bali',
        price: 'Mulai Rp1.850.000 / malam',
        icon: Icons.beach_access_rounded,
        color: Color(0xFFEE9B68),
      ),
      (
        name: 'The Kayon Resort',
        location: 'Ubud, Bali',
        price: 'Mulai Rp2.450.000 / malam',
        icon: Icons.villa_rounded,
        color: Color(0xFF54A889),
      ),
    ];

    return SizedBox(
      height: 166,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: hotels.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final hotel = hotels[index];
          return Container(
            width: 228,
            padding: const EdgeInsets.all(14),
            decoration: _cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: hotel.color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: Icon(hotel.icon, color: hotel.color),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        hotel.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _ink,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  hotel.location,
                  style: const TextStyle(color: _muted, fontSize: 11),
                ),
                const SizedBox(height: 5),
                Text(
                  hotel.price,
                  style: const TextStyle(
                    color: _travelokaBlue,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _startFlightBooking() async {
    final booking = await startFlightBooking(context);
    if (booking == null || !mounted) return;
    setState(() {
      _bookings.insert(
        0,
        _Booking(
          name: booking.routeName,
          type: [
            booking.offer.airline,
            '${booking.passengerNames.length} penumpang',
            if (booking.destinationAirport != null)
              booking.destinationAirport!.label,
          ].join(' · '),
          code: booking.bookingCode,
          date: booking.dateLabel,
          status: 'E-tiket / Aktif',
          icon: Icons.flight_rounded,
          color: const Color(0xFF1687E8),
        ),
      );
      _selectedTab = 1;
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('E-tiket berhasil dibuat')));
  }

  Widget _buildSectionHeading(String title, String action) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: _ink,
              fontSize: 16,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
        ),
        Text(
          action,
          style: const TextStyle(
            color: _travelokaBlue,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildServiceGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _services.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 17,
        crossAxisSpacing: 9,
        childAspectRatio: 0.92,
      ),
      itemBuilder: (context, index) {
        final service = _services[index];
        return InkWell(
          onTap: service.label == 'Pesawat' ? _startFlightBooking : null,
          borderRadius: BorderRadius.circular(17),
          child: Column(
            children: [
              Container(
                width: 53,
                height: 53,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(17),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x09193B5A),
                      blurRadius: 12,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(service.icon, color: service.color, size: 25),
              ),
              const SizedBox(height: 8),
              Text(
                service.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: _ink,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPromoCarousel() {
    return SizedBox(
      height: 174,
      child: PageView.builder(
        key: const ValueKey('promo_carousel'),
        controller: _pageController,
        itemCount: _promos.length,
        onPageChanged: (index) => setState(() => _currentPage = index),
        itemBuilder: (context, index) {
          final promo = _promos[index];
          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _PromoCard(promo: promo),
          );
        },
      ),
    );
  }

  Widget _buildCarouselIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ...List.generate(
          _promos.length,
          (index) => AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: index == _currentPage ? 18 : 6,
            height: 6,
            margin: const EdgeInsets.symmetric(horizontal: 3),
            decoration: BoxDecoration(
              color: index == _currentPage
                  ? _travelokaBlue
                  : const Color(0xFFD8E1E9),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '${_currentPage + 1} / ${_promos.length}',
          style: const TextStyle(
            color: _muted,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildDestinationCards() {
    const destinations = [
      _Destination('Bali', 'Pantai & alam', Icons.waves_rounded, [
        Color(0xFF24A6B7),
        Color(0xFF76D3C3),
      ]),
      _Destination(
        'Yogyakarta',
        'Budaya & kuliner',
        Icons.temple_buddhist_rounded,
        [Color(0xFFD28653), Color(0xFFEBC071)],
      ),
      _Destination('Bandung', 'Sejuk & nyaman', Icons.landscape_rounded, [
        Color(0xFF578A68),
        Color(0xFFABD07D),
      ]),
    ];

    return SizedBox(
      height: 132,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: destinations.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final destination = destinations[index];
          return Container(
            width: 145,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: destination.colors,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(destination.icon, color: Colors.white, size: 28),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      destination.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      destination.subtitle,
                      style: const TextStyle(
                        color: Color(0xEFFFFFFF),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _PromoCard extends StatelessWidget {
  const _PromoCard({required this.promo});

  final _Promo promo;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: promo.colors,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              right: -24,
              top: -35,
              child: Container(
                width: 155,
                height: 155,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              right: 24,
              bottom: -34,
              child: Icon(
                promo.icon,
                size: 135,
                color: Colors.white.withValues(alpha: 0.19),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 15, 16, 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      promo.badge,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    promo.eyebrow,
                    style: const TextStyle(
                      color: Color(0xDFFFFFFF),
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    promo.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      height: 1.12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    promo.detail,
                    style: const TextStyle(
                      color: Color(0xEFFFFFFF),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrdersPage extends StatefulWidget {
  const _OrdersPage({required this.bookings});

  final List<_Booking> bookings;

  @override
  State<_OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<_OrdersPage> {
  static const _filters = [
    'Semua',
    'Menunggu Pembayaran',
    'E-tiket / Aktif',
    'Selesai',
  ];
  String _selectedFilter = 'Semua';

  @override
  Widget build(BuildContext context) {
    final bookings = widget.bookings
        .where(
          (booking) =>
              _selectedFilter == 'Semua' || booking.status == _selectedFilter,
        )
        .toList();

    return CustomScrollView(
      key: const PageStorageKey('orders'),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const _PageTitle(
                title: 'Pesanan Saya',
                subtitle: 'Atur dan lihat perjalananmu di sini',
              ),
              const SizedBox(height: 20),
              _FilterBar(
                filters: _filters,
                selected: _selectedFilter,
                onSelected: (filter) =>
                    setState(() => _selectedFilter = filter),
              ),
              const SizedBox(height: 18),
              if (bookings.isEmpty)
                const _EmptyState(
                  icon: Icons.receipt_long_rounded,
                  title: 'Belum ada pesanan',
                  message: 'Pesanan dengan status ini akan tampil di sini.',
                )
              else
                ...bookings.map(_buildBookingCard),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildBookingCard(_Booking booking) {
    final statusColor = switch (booking.status) {
      'Menunggu Pembayaran' => const Color(0xFFE69A27),
      'Selesai' => const Color(0xFF229A70),
      'Dibatalkan' => const Color(0xFFD25A5A),
      _ => _travelokaBlue,
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: booking.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(booking.icon, color: booking.color),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      booking.type,
                      style: const TextStyle(
                        color: _muted,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      booking.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Divider(height: 1, color: Color(0xFFEDF1F5)),
          ),
          Row(
            children: [
              const Icon(
                Icons.confirmation_number_outlined,
                color: _muted,
                size: 16,
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  'Kode booking  ${booking.code}',
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  booking.status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.calendar_today_rounded, color: _muted, size: 15),
              const SizedBox(width: 7),
              Text(
                booking.date,
                style: const TextStyle(color: _muted, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              if (booking.status == 'E-tiket / Aktif')
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showTicket(booking),
                    icon: const Icon(Icons.airplane_ticket_rounded, size: 17),
                    label: const Text('Lihat e-ticket'),
                  ),
                )
              else if (booking.status == 'Menunggu Pembayaran')
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _cancelBooking(booking),
                    child: const Text('Batalkan'),
                  ),
                )
              else
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _showTicket(booking),
                    icon: const Icon(Icons.receipt_long_rounded, size: 17),
                    label: const Text('Lihat detail'),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _cancelBooking(_Booking booking) async {
    final shouldCancel = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Batalkan pesanan?'),
        content: Text('Pesanan ${booking.code} akan dibatalkan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Kembali'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Ya, batalkan'),
          ),
        ],
      ),
    );
    if (shouldCancel == true && mounted) {
      setState(() {
        final index = widget.bookings.indexOf(booking);
        widget.bookings[index] = booking.copyWith(status: 'Dibatalkan');
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pesanan berhasil dibatalkan')),
      );
    }
  }

  void _showTicket(_Booking booking) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Detail perjalanan',
              style: TextStyle(
                color: _ink,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              booking.name,
              style: const TextStyle(color: _ink, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            Text(
              'Kode booking: ${booking.code}\nTanggal: ${booking.date}',
              style: const TextStyle(color: _muted, height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}

class _FavoritesPage extends StatefulWidget {
  const _FavoritesPage();

  @override
  State<_FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<_FavoritesPage> {
  static const _filters = ['Semua', 'Hotel', 'Destinasi & Aktivitas'];
  String _selectedFilter = 'Semua';
  final List<_Favorite> _favorites = [
    _Favorite(
      name: 'The Kayon Resort',
      category: 'Hotel',
      location: 'Ubud, Bali',
      rating: '4.9',
      price: 'Rp2.450.000',
      priceUnit: '/malam',
      icon: Icons.villa_rounded,
      color: Color(0xFF54A889),
    ),
    _Favorite(
      name: 'Taman Nasional Komodo',
      category: 'Destinasi & Aktivitas',
      location: 'Labuan Bajo, NTT',
      rating: '4.8',
      price: 'Rp350.000',
      priceUnit: '/tiket',
      icon: Icons.sailing_rounded,
      color: Color(0xFF478FC2),
    ),
    _Favorite(
      name: 'Hotel Tentrem Yogyakarta',
      category: 'Hotel',
      location: 'Yogyakarta',
      rating: '4.9',
      price: 'Rp1.680.000',
      priceUnit: '/malam',
      icon: Icons.hotel_rounded,
      color: Color(0xFF8A65D6),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final favorites = _favorites
        .where(
          (favorite) =>
              _selectedFilter == 'Semua' ||
              favorite.category == _selectedFilter,
        )
        .toList();

    return CustomScrollView(
      key: const PageStorageKey('favorites'),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const _PageTitle(
                title: 'Favorit',
                subtitle: 'Tempat dan pengalaman pilihanmu',
              ),
              const SizedBox(height: 20),
              _FilterBar(
                filters: _filters,
                selected: _selectedFilter,
                onSelected: (filter) =>
                    setState(() => _selectedFilter = filter),
              ),
              const SizedBox(height: 18),
              if (favorites.isEmpty)
                const _EmptyState(
                  icon: Icons.favorite_border_rounded,
                  title: 'Belum ada favorit',
                  message: 'Temukan dan simpan tempat yang kamu suka.',
                )
              else
                ...favorites.map(_buildFavoriteCard),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildFavoriteCard(_Favorite favorite) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: favorite.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(favorite.icon, color: favorite.color, size: 32),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      favorite.category,
                      style: const TextStyle(color: _muted, fontSize: 10),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      favorite.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_rounded,
                          color: _muted,
                          size: 14,
                        ),
                        const SizedBox(width: 2),
                        Expanded(
                          child: Text(
                            favorite.location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: _muted, fontSize: 11),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Hapus dari favorit',
                onPressed: () => setState(() => _favorites.remove(favorite)),
                icon: const Icon(
                  Icons.favorite_rounded,
                  color: Color(0xFFE85D75),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(
                Icons.star_rounded,
                color: Color(0xFFFFB33E),
                size: 18,
              ),
              const SizedBox(width: 3),
              Text(
                favorite.rating,
                style: const TextStyle(
                  color: _ink,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                favorite.price,
                style: const TextStyle(
                  color: _ink,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 3),
              Text(
                favorite.priceUnit,
                style: const TextStyle(color: _muted, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: FilledButton(
              onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Siap memesan ${favorite.name}')),
              ),
              child: const Text('Pesan Sekarang'),
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountPage extends StatelessWidget {
  const _AccountPage();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      key: const PageStorageKey('account'),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const _PageTitle(
                title: 'Akun Saya',
                subtitle: 'Kelola profil dan preferensi perjalananmu',
              ),
              const SizedBox(height: 18),
              _buildProfileCard(),
              const SizedBox(height: 23),
              const _SectionLabel('Akses cepat'),
              const SizedBox(height: 12),
              _buildQuickMenu(context),
              const SizedBox(height: 24),
              const _SectionLabel('Pengaturan akun'),
              const SizedBox(height: 10),
              _buildSettingsCard(context),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF087BD2), Color(0xFF31AFE9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.person_rounded,
                  color: Colors.white,
                  size: 31,
                ),
              ),
              const SizedBox(width: 13),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nadia Putri',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'nadia.putri@email.com',
                      style: TextStyle(color: Color(0xEFFFFFFF), fontSize: 11),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: Colors.white),
            ],
          ),
          const SizedBox(height: 17),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _ProfileBadge(
                icon: Icons.workspace_premium_rounded,
                label: 'Traveloka Priority',
              ),
              _ProfileBadge(icon: Icons.stars_rounded, label: '2.450 Poin'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickMenu(BuildContext context) {
    const items = [
      (Icons.people_alt_rounded, 'Passenger', 'Tamu tersimpan'),
      (Icons.credit_card_rounded, 'Metode Pembayaran', ''),
      (Icons.support_agent_rounded, 'Pusat Bantuan', ''),
    ];
    return Container(
      decoration: _cardDecoration(),
      child: Column(
        children: [
          for (var index = 0; index < items.length; index++) ...[
            if (index > 0) const Divider(height: 1, indent: 16, endIndent: 16),
            _AccountMenuTile(
              icon: items[index].$1,
              title: items[index].$2,
              subtitle: items[index].$3,
              onTap: () => _showAccountMessage(context, items[index].$2),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSettingsCard(BuildContext context) {
    const items = [
      (Icons.person_outline_rounded, 'Informasi akun'),
      (Icons.notifications_none_rounded, 'Pengaturan notifikasi'),
      (Icons.lock_outline_rounded, 'Keamanan akun'),
      (Icons.language_rounded, 'Bahasa & negara'),
      (Icons.logout_rounded, 'Keluar'),
    ];
    return Container(
      decoration: _cardDecoration(),
      child: Column(
        children: [
          for (var index = 0; index < items.length; index++) ...[
            if (index > 0) const Divider(height: 1, indent: 16, endIndent: 16),
            _AccountMenuTile(
              icon: items[index].$1,
              title: items[index].$2,
              onTap: () => _showAccountMessage(context, items[index].$2),
            ),
          ],
        ],
      ),
    );
  }

  void _showAccountMessage(BuildContext context, String title) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$title akan segera dibuka')));
  }
}

class _PageTitle extends StatelessWidget {
  const _PageTitle({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: _ink,
            fontSize: 23,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(subtitle, style: const TextStyle(color: _muted, fontSize: 12)),
      ],
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.filters,
    required this.selected,
    required this.onSelected,
  });

  final List<String> filters;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 39,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = filter == selected;
          return ChoiceChip(
            label: Text(filter),
            selected: isSelected,
            onSelected: (_) => onSelected(filter),
            showCheckmark: false,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : _muted,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
            backgroundColor: Colors.white,
            selectedColor: _travelokaBlue,
            side: BorderSide(
              color: isSelected ? _travelokaBlue : const Color(0xFFE4EAF0),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 6),
          );
        },
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 44),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFFB7C7D5), size: 48),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: _ink,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: _muted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: _ink,
        fontSize: 15,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _ProfileBadge extends StatelessWidget {
  const _ProfileBadge({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 15),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _AccountMenuTile extends StatelessWidget {
  const _AccountMenuTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.subtitle,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: _travelokaBlue, size: 21),
      title: Text(
        title,
        style: const TextStyle(
          color: _ink,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
      subtitle: subtitle == null || subtitle!.isEmpty
          ? null
          : Text(
              subtitle!,
              style: const TextStyle(color: _muted, fontSize: 10),
            ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: Color(0xFF9AA9B8),
      ),
      visualDensity: const VisualDensity(vertical: -1),
    );
  }
}

BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(18),
    boxShadow: const [
      BoxShadow(color: Color(0x08193B5A), blurRadius: 14, offset: Offset(0, 4)),
    ],
  );
}

class _Booking {
  const _Booking({
    required this.name,
    required this.type,
    required this.code,
    required this.date,
    required this.status,
    required this.icon,
    required this.color,
  });

  final String name;
  final String type;
  final String code;
  final String date;
  final String status;
  final IconData icon;
  final Color color;

  _Booking copyWith({String? status}) => _Booking(
    name: name,
    type: type,
    code: code,
    date: date,
    status: status ?? this.status,
    icon: icon,
    color: color,
  );
}

class _Favorite {
  const _Favorite({
    required this.name,
    required this.category,
    required this.location,
    required this.rating,
    required this.price,
    required this.priceUnit,
    required this.icon,
    required this.color,
  });

  final String name;
  final String category;
  final String location;
  final String rating;
  final String price;
  final String priceUnit;
  final IconData icon;
  final Color color;
}

class _Promo {
  const _Promo({
    required this.eyebrow,
    required this.title,
    required this.detail,
    required this.icon,
    required this.colors,
    required this.badge,
  });

  final String eyebrow;
  final String title;
  final String detail;
  final IconData icon;
  final List<Color> colors;
  final String badge;
}

class _Service {
  const _Service(this.label, this.icon, this.color);

  final String label;
  final IconData icon;
  final Color color;
}

class _Destination {
  const _Destination(this.name, this.subtitle, this.icon, this.colors);

  final String name;
  final String subtitle;
  final IconData icon;
  final List<Color> colors;
}
