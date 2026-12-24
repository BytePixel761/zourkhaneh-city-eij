import 'package:flutter/material.dart';

void main() => runApp(const ZurkhanehApp());

const navy = Color(0xFF03182B);
const navy2 = Color(0xFF082744);
const gold = Color(0xFFFFC64D);
const gold2 = Color(0xFFE9A92E);
const cream = Color(0xFFFFF5DC);

class ZurkhanehApp extends StatelessWidget {
  const ZurkhanehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'زورخانه شهر ایج',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: navy,
        colorScheme: ColorScheme.fromSeed(
          seedColor: gold,
          brightness: Brightness.dark,
          surface: navy2,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedTab = 0;

  void showSection(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('بخش «$title» در مرحله بعد تکمیل می‌شود.'),
        backgroundColor: navy2,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _topHeader()),
              SliverToBoxAdapter(child: _hero()),
              SliverToBoxAdapter(child: _sectionTitle('بخش‌های زورخانه')),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                sliver: SliverGrid(
                  delegate: SliverChildListDelegate([
                    _FeatureTile(icon: Icons.calendar_month_rounded, title: 'برنامه‌ها و رویدادها', onTap: () => showSection('برنامه‌ها و رویدادها')),
                    _FeatureTile(icon: Icons.fitness_center_rounded, title: 'تمرینات و آموزش‌ها', onTap: () => showSection('تمرینات و آموزش‌ها')),
                    _FeatureTile(icon: Icons.emoji_events_rounded, title: 'مسابقات و افتخارات', onTap: () => showSection('مسابقات و افتخارات')),
                    _FeatureTile(icon: Icons.insights_rounded, title: 'معرفی زورخانه', onTap: () => showSection('معرفی زورخانه')),
                  ]),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.65,
                  ),
                ),
              ),
              SliverToBoxAdapter(child: _sectionTitle('در یک نگاه')),
              SliverToBoxAdapter(child: _informationPanels()),
              const SliverToBoxAdapter(child: SizedBox(height: 110)),
            ],
          ),
        ),
        bottomNavigationBar: _bottomBar(),
      ),
    );
  }

  Widget _topHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF061F37), navy],
        ),
        border: Border(bottom: BorderSide(color: gold2, width: 1.2)),
      ),
      child: Row(
        children: [
          _roundAction(Icons.settings_rounded, () => showSection('تنظیمات')),
          const Spacer(),
          Column(
            children: const [
              Text('زورخانه', style: TextStyle(color: gold, fontSize: 31, fontWeight: FontWeight.w900, letterSpacing: 1)),
              Text('شهر ایج', style: TextStyle(color: cream, fontSize: 19, fontWeight: FontWeight.w700)),
            ],
          ),
          const Spacer(),
          _roundAction(Icons.notifications_active_outlined, () => showSection('اعلان‌ها')),
        ],
      ),
    );
  }

  Widget _roundAction(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: gold, width: 1.5),
          color: navy2,
        ),
        child: Icon(icon, color: gold, size: 23),
      ),
    );
  }

  Widget _hero() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            AspectRatio(
              aspectRatio: 2.15,
              child: Image.asset('assets/zurkhaneh_hero.jpg', fit: BoxFit.cover),
            ),
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, navy.withOpacity(.88)],
                    stops: const [0.42, 1],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 10, right: 10, bottom: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                decoration: BoxDecoration(
                  color: navy.withOpacity(.88),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: gold, width: 1.2),
                ),
                child: const Text(
                  'زورخانه، مکتب پهلوانی و جوانمردی',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: cream, fontSize: 16, fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
      child: Row(
        children: [
          Container(width: 4, height: 22, decoration: BoxDecoration(color: gold, borderRadius: BorderRadius.circular(4))),
          const SizedBox(width: 9),
          Text(title, style: const TextStyle(color: gold, fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(width: 10),
          const Expanded(child: Divider(color: Color(0x665F7890))),
        ],
      ),
    );
  }

  Widget _informationPanels() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        children: [
          _InfoPanel(
            icon: Icons.campaign_rounded,
            title: 'اخبار و اطلاعیه‌ها',
            action: 'مشاهده همه',
            onTap: () => showSection('اخبار و اطلاعیه‌ها'),
            child: Column(
              children: const [
                _NewsLine(title: 'اطلاعیه‌ها و اخبار زورخانه', date: 'آخرین اطلاعیه‌ها'),
                Divider(color: Color(0x334F6C84), height: 16),
                _NewsLine(title: 'برنامه تمرینات و فعالیت‌ها', date: 'به‌روزرسانی برنامه'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _InfoPanel(
            icon: Icons.event_available_rounded,
            title: 'رویدادهای پیش‌رو',
            action: 'جزئیات بیشتر',
            onTap: () => showSection('رویدادهای پیش‌رو'),
            child: Row(
              children: [
                Container(
                  width: 76, height: 76,
                  decoration: BoxDecoration(
                    color: const Color(0xFF3B260E),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: gold2),
                  ),
                  child: const Icon(Icons.emoji_events_rounded, color: gold, size: 48),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('رویدادها و مسابقات', style: TextStyle(color: cream, fontSize: 16, fontWeight: FontWeight.w800)),
                      SizedBox(height: 7),
                      Text('زمان‌بندی برنامه‌های آینده در این بخش نمایش داده می‌شود.', style: TextStyle(color: Color(0xFFD8E1EA), height: 1.5, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bottomBar() {
    final items = [
      (Icons.person_rounded, 'حساب کاربری'),
      (Icons.home_rounded, 'خانه'),
      (Icons.location_on_rounded, 'مکان و مسیر'),
    ];
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF061F37),
        border: Border(top: BorderSide(color: gold2, width: 1.2)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 66,
          child: Row(
            children: List.generate(items.length, (i) {
              final active = selectedTab == i;
              return Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() => selectedTab = i);
                    if (i != 1) showSection(items[i].$2);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(items[i].$1, color: active ? gold : const Color(0xFFD5B56E), size: active ? 27 : 23),
                      const SizedBox(height: 3),
                      Text(items[i].$2, style: TextStyle(color: active ? gold : cream, fontSize: 11, fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.icon, required this.title, required this.onTap});
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: navy2,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: gold, width: 1.35),
            boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 7, offset: Offset(0, 3))],
          ),
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: gold, size: 31),
              const SizedBox(height: 7),
              Text(title, textAlign: TextAlign.center, style: const TextStyle(color: cream, fontSize: 13, fontWeight: FontWeight.w800)),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoPanel extends StatelessWidget {
  const _InfoPanel({required this.icon, required this.title, required this.action, required this.onTap, required this.child});
  final IconData icon;
  final String title;
  final String action;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF061F37),
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: gold, width: 1.2),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: gold, size: 21),
              const SizedBox(width: 8),
              Expanded(child: Text(title, style: const TextStyle(color: gold, fontSize: 15, fontWeight: FontWeight.w900))),
              InkWell(onTap: onTap, child: Text(action, style: const TextStyle(color: gold, fontSize: 11, fontWeight: FontWeight.w700))),
            ],
          ),
          const SizedBox(height: 13),
          child,
        ],
      ),
    );
  }
}

class _NewsLine extends StatelessWidget {
  const _NewsLine({required this.title, required this.date});
  final String title;
  final String date;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Icon(Icons.article_outlined, color: gold, size: 25),
        const SizedBox(width: 10),
        Expanded(child: Text(title, style: const TextStyle(color: cream, fontSize: 13, fontWeight: FontWeight.w700))),
        Text(date, style: const TextStyle(color: Color(0xFFB7C5D2), fontSize: 10)),
      ],
    );
  }
}
