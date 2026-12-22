import 'package:flutter/material.dart';

void main() {
  runApp(const CyberZoneApp());
}

class CyberZoneApp extends StatelessWidget {
  const CyberZoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CyberZone Bron',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      home: const ClubsHomeScreen(),
    );
  }
}

enum ZoneType { pc, ps }

class SeatItem {
  final int number;
  final String label;
  final String spec;
  bool isBusy;
  String? bookedBy;
  String? timeSlot;

  SeatItem({
    required this.number,
    required this.label,
    required this.spec,
    this.isBusy = false,
    this.bookedBy,
    this.timeSlot,
  });
}

class ClubItem {
  final String id;
  final String name;
  final String district;
  final String address;
  final ZoneType type;
  final int pricePerHour;
  final List<SeatItem> seats;

  ClubItem({
    required this.id,
    required this.name,
    required this.district,
    required this.address,
    required this.type,
    required this.pricePerHour,
    required this.seats,
  });

  int get totalCount => seats.length;
  int get busyCount => seats.where((s) => s.isBusy).length;
  int get freeCount => totalCount - busyCount;
}

class ClubsHomeScreen extends StatefulWidget {
  const ClubsHomeScreen({super.key});

  @override
  State<ClubsHomeScreen> createState() => _ClubsHomeScreenState();
}

class _ClubsHomeScreenState extends State<ClubsHomeScreen> {
  String selectedDistrict = 'Barchasi';
  ZoneType? selectedType;
  bool isAdminMode = false;

  final List<String> districts = [
    'Barchasi',
    'Chilonzor',
    'Yunusobod',
    'Yakkasaroy',
    'Mirzo Ulug‘bek',
  ];

  final List<ClubItem> clubs = [
    ClubItem(
      id: 'c1',
      name: 'CyberArena Pro',
      district: 'Chilonzor',
      address: 'Bunyodkor shoh ko‘chasi, 15-uy',
      type: ZoneType.pc,
      pricePerHour: 15000,
      seats: List.generate(
        10,
        (i) => SeatItem(
          number: i + 1,
          label: 'PK #${i + 1}',
          spec: i < 3 ? 'RTX 4070 • 240Hz' : 'RTX 3060 • 144Hz',
          isBusy: i == 0 || i == 2 || i == 4 || i == 7,
          bookedBy: (i == 0 || i == 2 || i == 4 || i == 7) ? 'Mijoz' : null,
          timeSlot: (i == 0 || i == 2 || i == 4 || i == 7) ? '18:00–20:00' : null,
        ),
      ),
    ),
    ClubItem(
      id: 'c2',
      name: 'PlayLounge PS5',
      district: 'Yunusobod',
      address: 'Amir Temur ko‘chasi, 88-uy',
      type: ZoneType.ps,
      pricePerHour: 25000,
      seats: List.generate(
        6,
        (i) => SeatItem(
          number: i + 1,
          label: i < 2 ? 'VIP PS5 #${i + 1}' : 'PS5 #${i + 1}',
          spec: i < 2 ? '4K TV + 2 DualSense' : 'Full HD/4K + 2 DualSense',
          isBusy: i == 1 || i == 3,
          bookedBy: (i == 1 || i == 3) ? 'Band' : null,
          timeSlot: (i == 1 || i == 3) ? '19:00–21:00' : null,
        ),
      ),
    ),
    ClubItem(
      id: 'c3',
      name: 'Matrix Gaming Club',
      district: 'Yakkasaroy',
      address: 'Shota Rustaveli ko‘chasi, 42-uy',
      type: ZoneType.pc,
      pricePerHour: 14000,
      seats: List.generate(
        8,
        (i) => SeatItem(
          number: i + 1,
          label: 'PK #${i + 1}',
          spec: 'RTX 4060 • 165Hz',
          isBusy: i % 2 == 0,
          bookedBy: i % 2 == 0 ? 'Bron' : null,
          timeSlot: i % 2 == 0 ? '17:30–19:30' : null,
        ),
      ),
    ),
    ClubItem(
      id: 'c4',
      name: 'GameHub Station',
      district: 'Mirzo Ulug‘bek',
      address: 'Mustaqillik shoh ko‘chasi, 61-uy',
      type: ZoneType.ps,
      pricePerHour: 22000,
      seats: List.generate(
        5,
        (i) => SeatItem(
          number: i + 1,
          label: 'PS5 #${i + 1}',
          spec: 'Smart TV + 2 DualSense',
          isBusy: i == 0,
          bookedBy: i == 0 ? 'Band' : null,
          timeSlot: i == 0 ? '18:00–19:00' : null,
        ),
      ),
    ),
  ];

  List<ClubItem> get filteredClubs {
    return clubs.where((club) {
      final districtOk =
          selectedDistrict == 'Barchasi' || club.district == selectedDistrict;
      final typeOk = selectedType == null || club.type == selectedType;
      return districtOk && typeOk;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final list = filteredClubs;

    return Scaffold(
      appBar: AppBar(
        title: const Text('CyberZone — Xonalar va Bron'),
        actions: [
          Row(
            children: [
              const Text('Admin', style: TextStyle(fontSize: 13)),
              Switch(
                value: isAdminMode,
                onChanged: (val) => setState(() => isAdminMode = val),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemCount: districts.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final d = districts[index];
                final active = d == selectedDistrict;
                return ChoiceChip(
                  label: Text(d),
                  selected: active,
                  onSelected: (_) => setState(() => selectedDistrict = d),
                );
              },
            ),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SegmentedButton<ZoneType?>(
              segments: const [
                ButtonSegment(value: null, label: Text('Barchasi')),
                ButtonSegment(
                  value: ZoneType.pc,
                  label: Text('PK Xona'),
                  icon: Icon(Icons.computer),
                ),
                ButtonSegment(
                  value: ZoneType.ps,
                  label: Text('PlayStation'),
                  icon: Icon(Icons.sports_esports),
                ),
              ],
              selected: {selectedType},
              onSelectionChanged: (set) {
                setState(() => selectedType = set.first);
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: list.isEmpty
                ? const Center(
                    child: Text('Tanlangan filtr bo‘yicha xona topilmadi'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: list.length,
                    itemBuilder: (context, index) {
                      final club = list[index];
                      final isPs = club.type == ZoneType.ps;
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ClubDetailScreen(
                                  club: club,
                                  isAdminMode: isAdminMode,
                                ),
                              ),
                            );
                            setState(() {});
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(14),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      isPs
                                          ? Icons.sports_esports
                                          : Icons.computer,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        club.name,
                                        style: const TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      '${club.pricePerHour} so‘m/soat',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${club.district} tumani • ${club.address}',
                                  style: TextStyle(color: Colors.grey[700]),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    _StatBadge(
                                      label: 'Jami: ${club.totalCount}',
                                      color: Colors.blueGrey,
                                    ),
                                    _StatBadge(
                                      label: 'Bo‘sh: ${club.freeCount}',
                                      color: Colors.green,
                                    ),
                                    _StatBadge(
                                      label: 'Band: ${club.busyCount}',
                                      color: Colors.red,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final String label;
  final Color color;

  const _StatBadge({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
      ),
    );
  }
}

class ClubDetailScreen extends StatefulWidget {
  final ClubItem club;
  final bool isAdminMode;

  const ClubDetailScreen({
    super.key,
    required this.club,
    required this.isAdminMode,
  });

  @override
  State<ClubDetailScreen> createState() => _ClubDetailScreenState();
}

class _ClubDetailScreenState extends State<ClubDetailScreen> {
  final List<String> timeSlots = [
    '14:00–16:00',
    '16:00–18:00',
    '18:00–20:00',
    '20:00–22:00',
  ];

  void _openBookingDialog(SeatItem seat) {
    final nameController = TextEditingController();
    String selectedSlot = timeSlots.first;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('${seat.label} — Bron qilish'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(seat.spec, style: TextStyle(color: Colors.grey[700])),
              const SizedBox(height: 12),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Ismingiz yoki telefon',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedSlot,
                decoration: const InputDecoration(
                  labelText: 'Vaqt oralig‘i',
                  border: OutlineInputBorder(),
                ),
                items: timeSlots
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    setDialogState(() => selectedSlot = val);
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Bekor'),
            ),
            FilledButton(
              onPressed: () {
                if (seat.isBusy) return;
                setState(() {
                  seat.isBusy = true;
                  seat.bookedBy = nameController.text.trim().isEmpty
                      ? 'Mijoz'
                      : nameController.text.trim();
                  seat.timeSlot = selectedSlot;
                });
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${seat.label} ($selectedSlot) bron qilindi!'),
                  ),
                );
              },
              child: const Text('Tasdiqlash'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final club = widget.club;

    return Scaffold(
      appBar: AppBar(
        title: Text(club.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${club.district} tumani • ${club.address}',
              style: TextStyle(color: Colors.grey[700]),
            ),
            const SizedBox(height: 8),
            Text(
              'Jami: ${club.totalCount} | Bo‘sh: ${club.freeCount} | Band: ${club.busyCount}',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 6),
            Text(
              widget.isAdminMode
                  ? 'Admin rejimi: Joyni bossangiz Bo‘sh/Band holati almashadi.'
                  : 'Bo‘sh (yashil) joyni bosib oldindan bron qiling.',
              style: TextStyle(
                color: widget.isAdminMode ? Colors.indigo : Colors.green[800],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                itemCount: club.seats.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 1.25,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  final seat = club.seats[index];
                  final color = seat.isBusy ? Colors.red : Colors.green;

                  return InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      if (widget.isAdminMode) {
                        setState(() {
                          seat.isBusy = !seat.isBusy;
                          seat.bookedBy = seat.isBusy ? 'Admin belgiladi' : null;
                          seat.timeSlot = seat.isBusy ? 'Hozir' : null;
                        });
                      } else {
                        if (seat.isBusy) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${seat.label} hozir band (${seat.timeSlot ?? ''})',
                              ),
                            ),
                          );
                        } else {
                          _openBookingDialog(seat);
                        }
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: color, width: 1.5),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            seat.label,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            seat.spec,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 12),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            seat.isBusy
                                ? 'BAND (${seat.timeSlot ?? ''})'
                                : 'BO‘SH — Bron qilish',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: color,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
