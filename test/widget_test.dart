import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:traveloka_app/main.dart';
import 'package:traveloka_app/travel_data.dart';

void main() {
  testWidgets('home shows the requested Traveloka layout and quick drawer', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TravelokaApp());

    expect(find.byType(AppBar), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
    expect(find.text('Book Tickets'), findsWidgets);
    expect(
      find.text('Search flights, hotels, or destinations'),
      findsOneWidget,
    );

    await tester.drag(
      find.byType(CustomScrollView).first,
      const Offset(0, -600),
    );
    await tester.pumpAndSettle();
    expect(find.text('Upcoming Flights'), findsOneWidget);

    await tester.tap(find.byTooltip('Menu lainnya'));
    await tester.pumpAndSettle();
    expect(find.text('Akses cepat'), findsOneWidget);
    expect(find.text('Book Tickets'), findsWidgets);
    expect(find.text('Hotels'), findsWidgets);
  });

  testWidgets('app opens home and bottom navigation works without login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TravelokaApp());

    expect(find.text('traveloka'), findsOneWidget);
    expect(find.text('Mau ke mana hari ini?'), findsOneWidget);
    expect(find.text('Beranda'), findsOneWidget);

    await tester.tap(find.text('Pesanan'));
    await tester.pumpAndSettle();
    expect(find.text('Pesanan Saya'), findsOneWidget);
  });

  testWidgets('orders, favorites, and account tabs show their main actions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TravelokaApp());

    await tester.tap(find.text('Pesanan'));
    await tester.pumpAndSettle();
    expect(find.textContaining('TVL-24081901'), findsOneWidget);
    expect(find.text('Lihat e-ticket'), findsOneWidget);

    await tester.tap(find.text('Favorit'));
    await tester.pumpAndSettle();
    expect(find.text('The Kayon Resort'), findsOneWidget);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Destinasi & Aktivitas'));
    await tester.pumpAndSettle();
    expect(find.text('Taman Nasional Komodo'), findsOneWidget);
    expect(find.text('The Kayon Resort'), findsNothing);

    await tester.tap(find.byTooltip('Hapus dari favorit'));
    await tester.pumpAndSettle();
    expect(find.text('Taman Nasional Komodo'), findsNothing);

    await tester.tap(find.text('Akun'));
    await tester.pumpAndSettle();
    expect(find.text('Nadia Putri'), findsOneWidget);
    expect(find.text('Metode Pembayaran'), findsOneWidget);
    expect(find.text('Pusat Bantuan'), findsOneWidget);
  });

  testWidgets('flight booking completes checkout and appears in orders', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const TravelokaApp());

    await tester.tap(find.byKey(const ValueKey('flight-search-shortcut')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Mamuju');
    await tester.pumpAndSettle();
    expect(find.textContaining('Bandara Tampa Padang (MJU)'), findsWidgets);
    await tester.tap(find.widgetWithText(ListTile, 'Mamuju').first);
    await tester.pumpAndSettle();
    expect(
      tester.widget<TextField>(find.byType(TextField).last).controller!.text,
      'Mamuju, Sulawesi Barat (MJU)',
    );
    await tester.tap(find.byKey(const ValueKey('increase-passenger-count')));
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('search-flights')));
    await tester.pumpAndSettle();
    expect(find.text('Garuda Indonesia'), findsOneWidget);
    expect(find.textContaining('Bandara Tampa Padang'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Pilih Tiket').first);
    await tester.pumpAndSettle();

    expect(find.text('Data penumpang'), findsOneWidget);
    expect(
      find.text('Bandara tujuan: Bandara Tampa Padang (MJU)'),
      findsOneWidget,
    );
    expect(find.text('Rp5.330.000'), findsWidgets);
    expect(
      tester
          .widget<TextFormField>(find.byKey(const ValueKey('passenger-name-0')))
          .controller!
          .text,
      'Agnes Lani',
    );
    expect(
      tester
          .widget<TextFormField>(find.byKey(const ValueKey('contact-email')))
          .controller!
          .text,
      'agnespele6@gmail.com',
    );
    expect(
      tester
          .widget<TextFormField>(find.byKey(const ValueKey('contact-phone')))
          .controller!
          .text,
      '082188083011',
    );
    expect(find.text('Nama penumpang 1 sesuai identitas'), findsOneWidget);
    final orderCountBeforeInvalidSubmission = TravelData.orders.length;
    await tester.enterText(
      find.byKey(const ValueKey('contact-email')),
      'invalid-email',
    );
    await tester.tap(find.byKey(const ValueKey('pay-booking')));
    await tester.pumpAndSettle();
    expect(find.text('Masukkan email yang valid'), findsOneWidget);
    expect(TravelData.orders, hasLength(orderCountBeforeInvalidSubmission));
    await tester.enterText(
      find.byKey(const ValueKey('contact-email')),
      'agnespele6@gmail.com',
    );
    tester.testTextInput.hide();
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const ValueKey('passenger-name-0')));
    await tester.enterText(
      find.byKey(const ValueKey('passenger-name-0')),
      'Nadia Putri',
    );
    await tester.ensureVisible(find.byKey(const ValueKey('passenger-name-1')));
    await tester.enterText(
      find.byKey(const ValueKey('passenger-name-1')),
      'Arif Putra',
    );
    await tester.ensureVisible(find.byKey(const ValueKey('contact-email')));
    await tester.enterText(
      find.byKey(const ValueKey('contact-email')),
      'nadia@example.com',
    );
    await tester.ensureVisible(find.byKey(const ValueKey('contact-phone')));
    await tester.enterText(
      find.byKey(const ValueKey('contact-phone')),
      '081234567890',
    );
    tester.testTextInput.hide();
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('E-wallet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('E-wallet'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('pay-booking')));
    await tester.pumpAndSettle();
    expect(find.text('Pembayaran berhasil'), findsOneWidget);
    await tester.tap(find.text('Lihat Pesanan'));
    await tester.pumpAndSettle();

    expect(find.text('Pesanan Saya'), findsOneWidget);
    expect(find.textContaining('TVL-'), findsWidgets);
    expect(find.textContaining('Garuda Indonesia'), findsOneWidget);
    final order = TravelData.orders.last;
    expect(order.airline, 'Garuda Indonesia');
    expect(order.destination, 'Mamuju, Sulawesi Barat (MJU)');
    expect(order.destinationAirport?.code, 'MJU');
    expect(order.passengerNames, ['Nadia Putri', 'Arif Putra']);
    expect(order.email, 'nadia@example.com');
    expect(order.phone, '081234567890');
    expect(order.paymentMethod, 'E-wallet');
    expect(order.totalPrice, 5330000);
  });
}
