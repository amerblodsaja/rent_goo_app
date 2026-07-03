import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';

void main() {
  runApp(const RentGooApp());
}

class RentGooApp extends StatelessWidget {
  const RentGooApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RENT GOO',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF090909),
        primaryColor: const Color(0xFFF6B21A),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFF6B21A),
          secondary: Color(0xFFD89A00),
          surface: Color(0xFF15151D),
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ====================================================
// MODEL DATA MOBIL
// ====================================================
class CarModel {
  final int id;
  final String brand;
  final String name;
  final String price;
  final int priceInt;
  final String rating;
  final String img;
  final String category;
  bool isFav;

  CarModel({
    required this.id,
    required this.brand,
    required this.name,
    required this.price,
    required this.priceInt,
    required this.rating,
    required this.img,
    required this.category,
    this.isFav = false,
  });
}

final List<CarModel> carFleet = [
  CarModel(id: 1, brand: 'Toyota', name: 'Avanza Veloz 2022', price: '400.000', priceInt: 400000, rating: '4.8', category: 'MPV', img: 'https://images.unsplash.com/photo-1621993202323-f438eec934ff?q=80&w=800&auto=format&fit=crop', isFav: true),
  CarModel(id: 2, brand: 'Toyota', name: 'Innova Zenix 2024', price: '800.000', priceInt: 800000, rating: '4.9', category: 'MPV', img: 'https://images.unsplash.com/photo-1695663334612-e0f6e6eb738f?q=80&w=800&auto=format&fit=crop'),
  CarModel(id: 3, brand: 'Mitsubishi', name: 'Xpander Ultimate', price: '450.000', priceInt: 450000, rating: '4.8', category: 'MPV', img: 'https://images.unsplash.com/photo-1549399542-7e3f8b79c341?q=80&w=800&auto=format&fit=crop', isFav: true),
  CarModel(id: 4, brand: 'Honda', name: 'Civic RS Turbo', price: '1.200.000', priceInt: 1200000, rating: '4.9', category: 'Sedan', img: 'https://images.unsplash.com/photo-1606016159991-dfe4f2746ad5?q=80&w=800&auto=format&fit=crop'),
  CarModel(id: 5, brand: 'Toyota', name: 'Rush GR Sport', price: '450.000', priceInt: 450000, rating: '4.7', category: 'SUV', img: 'https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?q=80&w=800&auto=format&fit=crop'),
  CarModel(id: 6, brand: 'Daihatsu', name: 'Terios IDS', price: '400.000', priceInt: 400000, rating: '4.7', category: 'SUV', img: 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?q=80&w=800&auto=format&fit=crop'),
  CarModel(id: 7, brand: 'Daihatsu', name: 'GranMax PickUp', price: '300.000', priceInt: 300000, rating: '4.6', category: 'Niaga', img: 'https://images.unsplash.com/photo-1601584115197-04ecc0da31d7?q=80&w=800&auto=format&fit=crop'),
  CarModel(id: 8, brand: 'Daihatsu', name: 'Luxio X Facelift', price: '350.000', priceInt: 350000, rating: '4.7', category: 'MPV', img: 'https://images.unsplash.com/photo-1568605114967-8130f3a36994?q=80&w=800&auto=format&fit=crop'),
];

// ====================================================
// 1. SPLASH SCREEN
// ====================================================
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _fade = Tween<double>(begin: 0.0, end: 1.0).animate(_controller);
    _controller.forward();
    Timer(const Duration(seconds: 3), () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const LoginScreen())));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.network('https://images.unsplash.com/photo-1621993202323-f438eec934ff?q=80&w=1200', fit: BoxFit.cover, height: double.infinity, width: double.infinity),
          Container(color: Colors.black87),
          FadeTransition(
            opacity: _fade,
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('RENT GOO', style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, fontStyle: FontStyle.italic, letterSpacing: 5)),
                  SizedBox(height: 10),
                  Text('INDONESIAN CAR RENTAL', style: TextStyle(fontSize: 12, letterSpacing: 3, color: Color(0xFFF6B21A))),
                  SizedBox(height: 40),
                  CircularProgressIndicator(color: Color(0xFFF6B21A)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ====================================================
// 2. LOGIN SCREEN
// ====================================================
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.network('https://images.unsplash.com/photo-1549399542-7e3f8b79c341?q=80&w=1200', fit: BoxFit.cover, height: double.infinity, width: double.infinity),
          Container(color: Colors.black54),
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(30.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                    child: Container(
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), border: Border.all(color: Colors.white10)),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('RENT GOO', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, fontStyle: FontStyle.italic, color: Color(0xFFF6B21A))),
                          const SizedBox(height: 30),
                          _loginInput('Email Address', Icons.email_outlined),
                          const SizedBox(height: 15),
                          _loginInput('Password', Icons.lock_outline, obscure: true),
                          const SizedBox(height: 30),
                          SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF6B21A), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                              onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const MainNavigation())),
                              child: const Text('Login Sekarang', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _loginInput(String h, IconData i, {bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(prefixIcon: Icon(i, color: Colors.white54), hintText: h, filled: true, fillColor: Colors.black26, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none)),
    );
  }
}

// ====================================================
// 3. MAIN NAVIGATION HUB
// ====================================================
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  final List<Widget> _tabs = [const HomeTab(), const BookingTab(), const FavoriteTab(), const ProfileTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _tabs),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        backgroundColor: const Color(0xFF15151D),
        selectedItemColor: const Color(0xFFF6B21A),
        unselectedItemColor: Colors.white30,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: 'Booking'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorite'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// ====================================================
// TAB 1: HOME TAB
// ====================================================
class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final filteredFleet = carFleet.where((c) => c.name.toLowerCase().contains(_searchQuery.toLowerCase()) || c.brand.toLowerCase().contains(_searchQuery.toLowerCase())).toList();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _homeHeader(),
          _homeHero(),
          _homeSearch(),
          const Padding(padding: EdgeInsets.symmetric(horizontal: 25, vertical: 10), child: Text('Armada Terpopuler', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: filteredFleet.length,
            itemBuilder: (context, index) => _carVerticalCard(filteredFleet[index]),
          ),
        ],
      ),
    );
  }

  Widget _homeHeader() {
    return const Padding(
      padding: EdgeInsets.all(25),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Halo, Budi Pelanggan', style: TextStyle(color: Color(0xFFF6B21A))), Text('RENT GOO', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, fontStyle: FontStyle.italic))]),
          CircleAvatar(backgroundColor: Colors.white10, child: Icon(Icons.notifications_none, color: Color(0xFFF6B21A))),
        ],
      ),
    );
  }

  Widget _homeHero() {
    return Container(
      width: double.infinity,
      height: 160,
      margin: const EdgeInsets.symmetric(horizontal: 25),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(25), image: const DecorationImage(image: NetworkImage('https://images.unsplash.com/photo-1695663334612-e0f6e6eb738f?q=80&w=800'), fit: BoxFit.cover)),
      child: Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(25), color: Colors.black45), padding: const EdgeInsets.all(20), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [Text('Innova Zenix Tersedia!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), Text('Nikmati perjalanan keluarga dengan kenyamanan maksimal.', style: TextStyle(color: Colors.white70))])),
    );
  }

  Widget _homeSearch() {
    return Padding(
      padding: const EdgeInsets.all(25),
      child: TextField(
        onChanged: (v) => setState(() => _searchQuery = v),
        decoration: InputDecoration(hintText: 'Cari Avanza, Xpander, Civic...', prefixIcon: const Icon(Icons.search, color: Color(0xFFF6B21A)), fillColor: const Color(0xFF15151D), filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none)),
      ),
    );
  }

  Widget _carVerticalCard(CarModel car) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => DetailScreen(car: car))),
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(color: const Color(0xFF15151D), borderRadius: BorderRadius.circular(25), border: Border.all(color: Colors.white10)),
        child: Column(
          children: [
            ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(25)), child: Image.network(car.img, height: 180, width: double.infinity, fit: BoxFit.cover)),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(car.brand, style: const TextStyle(color: Colors.white38)), Text(car.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))]),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('Rp ${car.price}', style: const TextStyle(fontSize: 18, color: Color(0xFFF6B21A), fontWeight: FontWeight.w900)),
                      const Text('/ Hari', style: TextStyle(fontSize: 11, color: Colors.white30)),
                    ],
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

// ====================================================
// TAB 2: BOOKING TAB
// ====================================================
class BookingTab extends StatelessWidget {
  const BookingTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, title: const Text('Riwayat Booking', style: TextStyle(fontWeight: FontWeight.bold))),
      body: ListView(
        padding: const EdgeInsets.all(25),
        children: [
          _bookingCard('Toyota Avanza Veloz 2022', '12 - 14 Juli', 'Sedang Jalan', Colors.greenAccent),
          _bookingCard('Mitsubishi Xpander Ultimate', '01 - 02 Juni', 'Selesai', Colors.white38),
        ],
      ),
    );
  }

  Widget _bookingCard(String n, String d, String s, Color c) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFF15151D), borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(n, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), maxLines: 1, overflow: TextOverflow.ellipsis), const SizedBox(height: 4), Text(d, style: const TextStyle(color: Colors.white30, fontSize: 13))])),
          const SizedBox(width: 10),
          Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: c.withOpacity(0.1), borderRadius: BorderRadius.circular(10)), child: Text(s, style: TextStyle(color: c, fontSize: 12, fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }
}

// ====================================================
// TAB 3: FAVORITE TAB
// ====================================================
class FavoriteTab extends StatelessWidget {
  const FavoriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    final favList = carFleet.where((c) => c.isFav).toList();
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.transparent, title: const Text('Favorit Saya', style: TextStyle(fontWeight: FontWeight.bold))),
      body: favList.isEmpty 
        ? const Center(child: Text('Belum ada mobil favorit.', style: TextStyle(color: Colors.white30)))
        : ListView.builder(
            padding: const EdgeInsets.all(25),
            itemCount: favList.length,
            itemBuilder: (context, index) => Container(
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(color: const Color(0xFF15151D), borderRadius: BorderRadius.circular(15)),
              child: ListTile(
                contentPadding: const EdgeInsets.all(10),
                leading: ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network(favList[index].img, width: 80, height: 60, fit: BoxFit.cover)),
                title: Text(favList[index].name, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Rp ${favList[index].price}/hari', style: const TextStyle(color: Color(0xFFF6B21A), fontSize: 13)),
                trailing: const Icon(Icons.favorite, color: Colors.redAccent),
              ),
            ),
          ),
    );
  }
}

// ====================================================
// TAB 4: PROFILE TAB & SUB-PAGES
// ====================================================
class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [
          const CircleAvatar(radius: 60, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1633332755192-727a05c4013d?q=80&w=200')),
          const SizedBox(height: 15),
          const Text('Budi Pelanggan', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const Text('NIM: 20240010022 - Kelas IF 1', style: TextStyle(color: Color(0xFFF6B21A), fontWeight: FontWeight.w500)),
          const SizedBox(height: 40),
          _profileTile(context, 'Informasi Pribadi', Icons.person_outline, const PersonalInfoPage()),
          _profileTile(context, 'Metode Pembayaran', Icons.payment_outlined, const PaymentMethodPage()),
          _profileTile(context, 'Pusat Bantuan', Icons.help_outline, const HelpCenterPage()),
          const Divider(height: 50, color: Colors.white10),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text('Logout', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
            onTap: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const LoginScreen())),
          )
        ],
      ),
    );
  }

  Widget _profileTile(BuildContext context, String t, IconData i, Widget page) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(color: const Color(0xFF15151D), borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(i, color: const Color(0xFFF6B21A)),
        title: Text(t, style: const TextStyle(fontSize: 15)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white30),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => page)),
      ),
    );
  }
}

// PROFILE SUB-PAGE 1: PERSONAL INFO
class PersonalInfoPage extends StatelessWidget {
  const PersonalInfoPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Informasi Pribadi')),
      body: ListView(
        padding: const EdgeInsets.all(25),
        children: const [
          ListTile(title: Text('Nama Lengkap'), subtitle: Text('Budi Pelanggan')),
          Divider(color: Colors.white10),
          ListTile(title: Text('Email'), subtitle: Text('budi@uas-flutter.id')),
          Divider(color: Colors.white10),
          ListTile(title: Text('No. Handphone'), subtitle: Text('+62 812-3456-7890')),
        ],
      ),
    );
  }
}

// PROFILE SUB-PAGE 2: PAYMENT METHOD
class PaymentMethodPage extends StatelessWidget {
  const PaymentMethodPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Metode Pembayaran')),
      body: ListView(
        padding: const EdgeInsets.all(25),
        children: [
          ListTile(leading: const Icon(Icons.credit_card, color: Color(0xFFF6B21A)), title: const Text('Transfer Bank (Virtual Account BCA)'), trailing: Radio(value: true, groupValue: true, onChanged: (v){})),
          const Divider(color: Colors.white10),
          ListTile(leading: const Icon(Icons.wallet, color: Color(0xFFF6B21A)), title: const Text('E-Wallet (OVO / GoPay)'), trailing: Radio(value: false, groupValue: true, onChanged: (v){})),
          const Divider(color: Colors.white10),
          ListTile(leading: const Icon(Icons.storefront, color: Color(0xFFF6B21A)), title: const Text('Tunai di Kasir (Alfamart / Indomaret)'), trailing: Radio(value: false, groupValue: true, onChanged: (v){})),
        ],
      ),
    );
  }
}

// PROFILE SUB-PAGE 3: HELP CENTER
class HelpCenterPage extends StatelessWidget {
  const HelpCenterPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pusat Bantuan')),
      body: ListView(
        padding: const EdgeInsets.all(25),
        children: const [
          ExpansionTile(title: Text('Apa saja syarat dokumen penyewaan?'), children: [Padding(padding: EdgeInsets.all(15), child: Text('Penyewa wajib membawa KTP asli, SIM A aktif, dan jaminan kartu identitas resmi lainnya saat pengambilan armada.'))]),
          ExpansionTile(title: Text('Apakah harga sudah termasuk supir dan bensin?'), children: [Padding(padding: EdgeInsets.all(15), child: Text('Harga tertera merupakan sistem sewa lepas kunci. Biaya supir dan bensin tersedia sebagai opsi tambahan saat serah terima kendaraan.'))]),
        ],
      ),
    );
  }
}

// ====================================================
// 4. DETAIL SCREEN & INTEGRATED CHECKOUT SYSTEM
// ====================================================
class DetailScreen extends StatelessWidget {
  final CarModel car;
  const DetailScreen({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.network(car.img, height: MediaQuery.of(context).size.height * 0.45, width: double.infinity, fit: BoxFit.cover),
          Positioned(top: 40, left: 20, child: CircleAvatar(backgroundColor: Colors.black54, child: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)))),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.6,
              padding: const EdgeInsets.all(30),
              decoration: const BoxDecoration(color: Color(0xFF15151D), borderRadius: BorderRadius.vertical(top: Radius.circular(35))),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(car.brand.toUpperCase(), style: const TextStyle(color: Color(0xFFF6B21A), letterSpacing: 2, fontWeight: FontWeight.bold)),
                      Row(children: [const Icon(Icons.star, color: Color(0xFFF6B21A), size: 18), const SizedBox(width: 4), Text(car.rating, style: const TextStyle(fontWeight: FontWeight.bold))]),
                    ],
                  ),
                  Text(car.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                  const SizedBox(height: 25),
                  const Text('Spesifikasi Utama', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 15),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [_spec(Icons.airline_seat_recline_normal, 'Kapasitas', '7 Kursi'), _spec(Icons.sync_alt, 'Transmisi', 'Manual/Auto'), _spec(Icons.local_gas_station, 'BBM', 'Bensin')]),
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Harga/Hari', style: TextStyle(color: Colors.white38, fontSize: 13)), Text('Rp ${car.price}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFFF6B21A)))]),
                      SizedBox(
                        height: 55,
                        width: 180,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF6B21A), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => CheckoutPage(car: car))),
                          child: const Text('Sewa Sekarang', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 15)),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _spec(IconData icon, String t, String v) {
    return Container(width: 100, padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.black26, borderRadius: BorderRadius.circular(15)), child: Column(children: [Icon(icon, color: const Color(0xFFF6B21A), size: 18), const SizedBox(height: 4), Text(t, style: const TextStyle(fontSize: 10, color: Colors.white30)), Text(v, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold))]));
  }
}

// --- FORM CHECKOUT PAGE ---
class CheckoutPage extends StatefulWidget {
  final CarModel car;
  const CheckoutPage({super.key, required this.car});
  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  int _duration = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Konfirmasi Pembayaran')),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color(0xFF15151D), borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network(widget.car.img, width: 100, height: 70, fit: BoxFit.cover)),
                  const SizedBox(width: 15),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(widget.car.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)), const SizedBox(height: 4), Text('Rp ${widget.car.price}/hari', style: const TextStyle(color: Color(0xFFF6B21A)))]))
                ],
              ),
            ),
            const SizedBox(height: 30),
            const Text('Atur Durasi Sewa', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            Row(
              children: [
                IconButton(icon: const Icon(Icons.remove_circle_outline, color: Color(0xFFF6B21A)), onPressed: () => setState(() => _duration > 1 ? _duration-- : null)),
                const SizedBox(width: 10),
                Text('$_duration Hari', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(width: 10),
                IconButton(icon: const Icon(Icons.add_circle_outline, color: Color(0xFFF6B21A)), onPressed: () => setState(() => _duration++)),
              ],
            ),
            const Divider(height: 50, color: Colors.white10),
            const Text('Rincian Biaya', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 15),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Tarif Dasar Kendaraan', style: TextStyle(color: Colors.white60)), Text('Rp ${(widget.car.priceInt * _duration).toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}')]),
            const SizedBox(height: 8),
            const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Biaya Administrasi & Apps', style: TextStyle(color: Colors.white60)), Text('Rp 10.000')]),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFF6B21A), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const SuccessPage())),
                child: const Text('Proses Booking', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// --- SUCCESS PAGE ---
class SuccessPage extends StatelessWidget {
  const SuccessPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, size: 110, color: Color(0xFFF6B21A)),
              const SizedBox(height: 25),
              const Text('Booking Berhasil!', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('Kendaraan berhasil dijadwalkan. Silakan periksa status penjemputan armada pada menu Booking aplikasi.', style: TextStyle(color: Colors.white38, fontSize: 14), textAlign: TextAlign.center),
              const SizedBox(height: 45),
              SizedBox(
                width: 200,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.white10, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => const MainNavigation()), (route) => false),
                  child: const Text('Kembali ke Home', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}