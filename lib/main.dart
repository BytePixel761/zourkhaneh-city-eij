import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'content.dart';
import 'culture.dart';
import 'daily.dart';
import 'extras.dart';
import 'features.dart';
import 'pages.dart';
import 'remote.dart';
import 'training.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadCache();
  await initReminders();
  runApp(const ZurkhanehApp());
  refreshRemote();
  // با برگشتن به برنامه، اطلاعات دوباره بررسی می‌شود.
  AppLifecycleListener(onResume: refreshRemote);
}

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
      title: 'زورخانه محبین اهل بیت شهر ایج',
      debugShowCheckedModeBanner: false,
      // فارسی و راست‌به‌چپ برای تمام صفحه‌ها
      locale: const Locale('fa'),
      supportedLocales: const [Locale('fa')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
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
      home: ValueListenableBuilder<Map<String, dynamic>>(
        valueListenable: remote,
        builder: (_, __, ___) => HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});

  void open(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));
  }

  // صفحه باز هم با رسیدن داده جدید دوباره ساخته می‌شود.
  void openLive(BuildContext context, Widget Function() page) => open(context, ValueListenableBuilder<Map<String, dynamic>>(valueListenable: remote, builder: (_, __, ___) => page()));

  void openNews(BuildContext context) => openLive(context, () => EntryPage(title: 'اخبار و اطلاعیه‌ها', intro: 'تازه‌ترین خبرهای زورخانه', entries: remoteEntries('news', Icons.campaign_rounded, news)));

  void openHonors(BuildContext context) => openLive(context, () => EntryPage(title: 'مسابقات و افتخارات', intro: 'مسابقه‌ها و مقام‌های ورزشکاران ایج', entries: remoteEntries('honors', Icons.emoji_events_rounded, honors)));

  void openPrograms(BuildContext context) => openLive(context, () => EntryPage(title: 'برنامه‌ها و رویدادها', intro: 'برنامه نمونه است و زمان‌های قطعی پس از اعلام زورخانه جایگزین می‌شود.', entries: remoteEntries('programs', Icons.event_rounded, programs)));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
          bottom: false,
          child: RefreshIndicator(
            onRefresh: () async {
              final ok = await refreshRemote();
              // وقتی به‌روزرسانی از راه دور غیرفعال است، پیام خطا نشان داده نمی‌شود.
              if (!ok && remoteContentUrl.isNotEmpty && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('به‌روزرسانی انجام نشد.')));
              }
            },
            child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: _topHeader(context)),
              SliverToBoxAdapter(child: NextClassCard()),
              const SliverToBoxAdapter(child: DailyVerseCard()),
              SliverToBoxAdapter(child: _hero()),
              SliverToBoxAdapter(child: _sectionTitle('بخش‌های زورخانه')),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                sliver: SliverGrid(
                  delegate: SliverChildListDelegate([
                    _FeatureTile(icon: Icons.calendar_month_rounded, title: 'برنامه‌ها و رویدادها', onTap: () => openPrograms(context)),
                    _FeatureTile(icon: Icons.fitness_center_rounded, title: 'تمرینات و آموزش‌ها', onTap: () => open(context, const TrainingPage())),
                    _FeatureTile(icon: Icons.emoji_events_rounded, title: 'مسابقات و افتخارات', onTap: () => openHonors(context)),
                    _FeatureTile(icon: Icons.insights_rounded, title: 'معرفی زورخانه', onTap: () => open(context, const EntryPage(title: 'معرفی زورخانه', intro: 'زورخانه، مکتب پهلوانی و جوانمردی', entries: about))),
                    _FeatureTile(icon: Icons.handshake_rounded, title: 'آداب زورخانه و پهلوانی', onTap: () => open(context, const EntryPage(title: 'آداب زورخانه و پهلوانی', intro: 'ادب، فروتنی و جوانمردی', entries: etiquette))),
                    _FeatureTile(icon: Icons.auto_stories_rounded, title: 'تاریخ زورخانه در ایران', onTap: () => open(context, const EntryPage(title: 'تاریخ زورخانه در ایران', intro: 'مروری کوتاه بر گذشته تا امروز', entries: iranHistory))),
                    _FeatureTile(icon: Icons.military_tech_rounded, title: 'پهلوانان نامدار', onTap: () => open(context, const EntryPage(title: 'پهلوانان نامدار ایران', intro: 'زندگی‌نامه کوتاه', entries: champions))),
                    _FeatureTile(icon: Icons.family_restroom_rounded, title: 'راهنمای تازه‌واردان', onTap: () => openLive(context, () => EntryPage(title: 'راهنمای تازه‌واردان و والدین', intro: 'پیش از نخستین جلسه بخوانید', entries: newcomerGuide()))),
                    _FeatureTile(icon: Icons.medical_services_rounded, title: 'کمک‌های اولیه', onTap: () => open(context, const EntryPage(title: 'آسیب‌ها و کمک‌های اولیه', intro: 'کارهای لازم هنگام آسیب', entries: firstAid))),
                    _FeatureTile(icon: Icons.photo_library_rounded, title: 'گالری تصاویر', onTap: () => open(context, const GalleryPage())),
                    _FeatureTile(icon: Icons.campaign_rounded, title: 'اخبار و اطلاعیه‌ها', onTap: () => openNews(context)),
                    _FeatureTile(icon: Icons.contact_phone_rounded, title: 'تماس و ثبت‌نام', onTap: () => open(context, const ContactPage())),
                    _FeatureTile(icon: Icons.history_edu_rounded, title: 'پیشکسوتان و تاریخچه', onTap: () => open(context, const HeritagePage())),
                    _FeatureTile(icon: Icons.menu_book_rounded, title: 'شعر زورخانه', onTap: () => open(context, const PoemsPage())),
                    _FeatureTile(icon: Icons.location_on_rounded, title: 'مکان و مسیر', onTap: () => openLive(context, () => LocationPage())),
                    _FeatureTile(icon: Icons.share_rounded, title: 'معرفی برنامه به دوستان', onTap: () => shareApp(context)),
                    _FeatureTile(icon: Icons.translate_rounded, title: 'واژه‌نامه زورخانه', onTap: () => open(context, const GlossaryPage())),
                    _FeatureTile(icon: Icons.volunteer_activism_rounded, title: 'کمک به زورخانه', onTap: () => openLive(context, () => DonationPage())),
                  ]),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    mainAxisExtent: 76 + MediaQuery.textScalerOf(context).scale(42),
                  ),
                ),
              ),
              SliverToBoxAdapter(child: _sectionTitle('در یک نگاه')),
              SliverToBoxAdapter(child: _informationPanels(context)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: ValueListenableBuilder<DateTime?>(
                    valueListenable: updatedAt,
                    builder: (_, time, __) {
                      final age = time == null ? null : DateTime.now().difference(time).inDays;
                      final note = age == null ? '' : '
آخرین دریافت اطلاعات: ${age < 1 ? 'کمتر از یک روز پیش' : '$age روز پیش'}';
                      return Text('نسخه ۱.۶.۰$note', textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFFB7C5D2), fontSize: 11));
                    },
                  ),
                ),
              ),
            ],
          ),
          ),
        ),
        bottomNavigationBar: _bottomBar(context),
    );
  }

  Widget _topHeader(BuildContext context) {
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
          ClipOval(child: Image.asset('assets/logo.png', width: 56, height: 56, fit: BoxFit.cover, cacheWidth: 192)),
          const Expanded(
            child: Column(
              children: [
              Text('زورخانه', style: TextStyle(color: gold, fontSize: 31, fontWeight: FontWeight.w900, letterSpacing: 1)),
              Text('محبین اهل بیت شهر ایج', textAlign: TextAlign.center, style: TextStyle(color: cream, fontSize: 16, fontWeight: FontWeight.w700)),
            ],
            ),
          ),
          _roundAction(Icons.notifications_active_outlined, () => openNews(context)),
        ],
      ),
    );
  }

  Widget _roundAction(IconData icon, VoidCallback onTap) {
    return IconButton(
      onPressed: onTap,
      tooltip: 'اخبار و اطلاعیه‌ها',
      icon: Icon(icon, color: gold, size: 23),
      style: IconButton.styleFrom(
        backgroundColor: navy2,
        side: const BorderSide(color: gold, width: 1.5),
        fixedSize: const Size(44, 44),
      ),
    );
  }

  Widget _hero() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: AspectRatio(
          aspectRatio: 1024 / 430,
          child: Image.asset('assets/zurkhaneh_hero.jpg', fit: BoxFit.cover),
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

  Widget _informationPanels(BuildContext context) {
    final upcoming = remoteEntries('programs', Icons.event_rounded, programs);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        children: [
          _InfoPanel(
            icon: Icons.campaign_rounded,
            title: 'اخبار و اطلاعیه‌ها',
            action: 'مشاهده همه',
            onTap: () => openNews(context),
            child: Column(
              children: [
                for (final item in remoteEntries('news', Icons.campaign_rounded, news).take(2)) _NewsLine(title: item.$2),
                if (remoteEntries('news', Icons.campaign_rounded, news).isEmpty) const _NewsLine(title: 'فعلاً خبری ثبت نشده است.'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _InfoPanel(
            icon: Icons.event_available_rounded,
            title: 'برنامه‌ها و رویدادها',
            action: 'جزئیات بیشتر',
            onTap: () => openPrograms(context),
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(upcoming.isEmpty ? 'برنامه‌ای ثبت نشده است.' : upcoming.first.$2, style: const TextStyle(color: cream, fontSize: 16, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 7),
                      Text(upcoming.isEmpty ? '' : upcoming.first.$3, maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFFD8E1EA), height: 1.5, fontSize: 12)),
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

  Widget _bottomBar(BuildContext context) {
    return NavigationBar(
      backgroundColor: const Color(0xFF061F37),
      selectedIndex: 0,
      onDestinationSelected: (i) {
        if (i == 1) open(context, const TrainingPage());
        if (i == 2) open(context, const ContactPage());
      },
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_rounded), label: 'خانه'),
        NavigationDestination(icon: Icon(Icons.fitness_center_rounded), label: 'تمرینات'),
        NavigationDestination(icon: Icon(Icons.contact_phone_rounded), label: 'تماس'),
      ],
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
              TextButton(onPressed: onTap, child: Text(action, style: const TextStyle(color: gold, fontSize: 11, fontWeight: FontWeight.w700))),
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
  const _NewsLine({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.article_outlined, color: gold, size: 25),
          const SizedBox(width: 10),
          Expanded(child: Text(title, style: const TextStyle(color: cream, fontSize: 13, fontWeight: FontWeight.w700))),
        ],
      ),
    );
  }
}
