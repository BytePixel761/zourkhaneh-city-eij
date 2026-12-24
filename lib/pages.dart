import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'main.dart';

// متن‌های داخل برنامه را اینجا ویرایش کنید.
// هر مورد: (آیکون، عنوان، توضیح)
typedef Entry = (IconData, String, String);

const programs = <Entry>[
  (Icons.wb_sunny_rounded, 'تمرین بزرگسالان', 'روز و ساعت تمرین هنوز اعلام نشده است.'),
  (Icons.child_care_rounded, 'تمرین نونهالان و نوجوانان', 'روز و ساعت تمرین هنوز اعلام نشده است.'),
  (Icons.celebration_rounded, 'مراسم و گلریزان', 'تاریخ مراسم پس از اعلام، اینجا نوشته می‌شود.'),
];

const trainings = <Entry>[
  (Icons.accessibility_new_rounded, 'گرم کردن', 'پیش از تمرین، مفاصل و عضلات را آرام و کامل گرم کنید.'),
  (Icons.view_agenda_rounded, 'سنگ گرفتن', 'ورزشکار به پشت می‌خوابد و دو سنگ (تخته‌های سنگین) را به نوبت یا با هم بالا می‌برد.'),
  (Icons.fitness_center_rounded, 'شنا', 'شنای زورخانه‌ای روی تخته شنا و هماهنگ با ضرب مرشد انجام می‌شود.'),
  (Icons.sports_gymnastics_rounded, 'میل‌گیری', 'گرداندن دو میل چوبی بر روی شانه‌ها برای تقویت دست و کتف.'),
  (Icons.directions_walk_rounded, 'پا زدن', 'حرکات پا همراه با آهنگ ضرب برای استقامت و هماهنگی.'),
  (Icons.autorenew_rounded, 'چرخ', 'چرخیدن تند و متعادل در میان گود.'),
  (Icons.architecture_rounded, 'کباده‌کشی', 'کباده ابزاری کمان‌شکل و آهنی است که بالای سر حرکت داده می‌شود.'),
];

const honors = <Entry>[
  (Icons.emoji_events_rounded, 'مسابقات پیش‌رو', 'هنوز مسابقه‌ای ثبت نشده است.'),
  (Icons.military_tech_rounded, 'افتخارات ورزشکاران', 'نام ورزشکار، عنوان و سال کسب مقام اینجا ثبت می‌شود.'),
  (Icons.groups_rounded, 'پیشکسوتان', 'معرفی پیشکسوتان زورخانه به‌زودی اضافه می‌شود.'),
];

const about = <Entry>[
  (Icons.account_balance_rounded, 'ورزش زورخانه‌ای', 'آیینی کهن ایرانی که ورزش را با ادب، فروتنی و جوانمردی همراه می‌کند.'),
  (Icons.circle_outlined, 'گود', 'محل ورزش که پایین‌تر از کف ساخته می‌شود و نشانه فروتنی است.'),
  (Icons.music_note_rounded, 'مرشد', 'با ضرب، زنگ و خواندن اشعار، حرکات ورزشکاران را هدایت می‌کند.'),
  (Icons.history_edu_rounded, 'تاریخچه زورخانه ایج', 'تاریخچه، نام مرشد و بنیان‌گذاران در اینجا نوشته می‌شود.'),
];

const news = <Entry>[
  (Icons.campaign_rounded, 'به برنامه زورخانه شهر ایج خوش آمدید', 'اطلاعیه‌های زورخانه در این صفحه قرار می‌گیرد.'),
];

class PageShell extends StatelessWidget {
  const PageShell({super.key, required this.title, required this.body});
  final String title;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
          centerTitle: true,
          backgroundColor: const Color(0xFF061F37),
          foregroundColor: gold,
          shape: const Border(bottom: BorderSide(color: gold2, width: 1.2)),
        ),
        body: SafeArea(child: body),
      ),
    );
  }
}

class EntryPage extends StatelessWidget {
  const EntryPage({super.key, required this.title, required this.intro, required this.entries});
  final String title;
  final String intro;
  final List<Entry> entries;

  @override
  Widget build(BuildContext context) {
    return PageShell(
      title: title,
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text(intro, style: const TextStyle(color: cream, fontSize: 15, height: 1.8)),
          const SizedBox(height: 16),
          for (final e in entries)
            Card(
              color: navy2,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: const BorderSide(color: gold2),
              ),
              child: ExpansionTile(
                leading: Icon(e.$1, color: gold),
                title: Text(e.$2, style: const TextStyle(color: cream, fontSize: 14, fontWeight: FontWeight.w800)),
                shape: const Border(),
                childrenPadding: const EdgeInsets.fromLTRB(18, 0, 18, 16),
                expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
                children: [Text(e.$3, style: const TextStyle(color: Color(0xFFD8E1EA), height: 1.8))],
              ),
            ),
        ],
      ),
    );
  }
}

// هر تصویری که در پوشه assets/gallery قرار دهید خودکار نمایش داده می‌شود.
class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  late final Future<List<String>> images = _load();

  Future<List<String>> _load() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    return manifest.listAssets().where((p) => p.startsWith('assets/gallery/')).toList()..sort();
  }

  void _open(String path) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => PageShell(
          title: 'نمایش تصویر',
          body: InteractiveViewer(maxScale: 4, child: Center(child: Image.asset(path))),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      title: 'گالری تصاویر',
      body: FutureBuilder<List<String>>(
        future: images,
        builder: (context, snapshot) {
          if (snapshot.hasError) return const Center(child: Text('تصاویر بارگذاری نشدند.'));
          final list = snapshot.data;
          if (list == null) return const Center(child: CircularProgressIndicator());
          if (list.isEmpty) return const Center(child: Text('هنوز تصویری اضافه نشده است.'));
          return GridView.builder(
            padding: const EdgeInsets.all(14),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: list.length,
            itemBuilder: (context, i) => GestureDetector(
              onTap: () => _open(list[i]),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(list[i], fit: BoxFit.cover, cacheWidth: 500),
              ),
            ),
          );
        },
      ),
    );
  }
}
