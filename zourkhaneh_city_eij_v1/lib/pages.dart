import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'main.dart';

// متن‌های داخل برنامه را اینجا ویرایش کنید.
// هر مورد: (آیکون، عنوان، توضیح)
typedef Entry = (IconData, String, String);

const programs = <Entry>[
  (Icons.child_care_rounded, 'نونهالان و نوجوانان', 'شنبه و دوشنبه، ساعت ۱۷ تا ۱۸:۳۰\nآشنایی با آداب زورخانه، نرمش و حرکات پایه'),
  (Icons.fitness_center_rounded, 'تمرین بزرگسالان', 'یکشنبه، سه‌شنبه و پنجشنبه، ساعت ۲۰ تا ۲۲\nتمرین کامل با ضرب و زنگ مرشد'),
  (Icons.school_rounded, 'کلاس مبتدیان', 'چهارشنبه، ساعت ۱۸ تا ۱۹:۳۰\nآموزش شنا، میل و پا زدن'),
  (Icons.celebration_rounded, 'آیین گلریزان', 'آخرین پنجشنبه هر ماه، ساعت ۲۰\nمراسم همیاری و نیکوکاری'),
  (Icons.emoji_events_rounded, 'جشنواره پهلوانی ایج', 'یک بار در هر فصل\nاجرای گروهی ورزشکاران با حضور خانواده‌ها'),
];

const trainings = <Entry>[
  (Icons.accessibility_new_rounded, 'نرمش و گرم کردن', 'هدف: آماده کردن بدن و پیشگیری از آسیب\n\nآموزش:\n۱. گردن، شانه و مچ‌ها را آرام بچرخانید.\n۲. زانو و کمر را با حرکات سبک گرم کنید.\n۳. پنج تا ده دقیقه آرام درجا بدوید.\n\nنکته ایمنی: هیچ‌گاه با بدن سرد ورزش سنگین نکنید.'),
  (Icons.view_agenda_rounded, 'سنگ گرفتن', 'هدف: تقویت سینه، بازو و شانه\n\nآموزش:\n۱. به پشت بخوابید و زانوها را خم کنید.\n۲. سنگ‌ها را محکم از دستگیره بگیرید.\n۳. با غلتیدن آرام به پهلوها، سنگ مقابل را بالا ببرید.\n۴. شمارش را با نفس منظم هماهنگ کنید.\n\nنکته ایمنی: با وزن سبک و حضور مربی شروع کنید.'),
  (Icons.sports_gymnastics_rounded, 'شنای زورخانه‌ای', 'هدف: قدرت دست، سینه و میان‌تنه\n\nآموزش:\n۱. دست‌ها را روی تخته شنا و پاها را بازتر از شانه بگذارید.\n۲. بدن را صاف نگه دارید.\n۳. هنگام پایین رفتن دم و هنگام بالا آمدن بازدم کنید.\n\nنکته ایمنی: کمر را گود نکنید.'),
  (Icons.fitness_center_rounded, 'میل‌گیری', 'هدف: تقویت شانه، ساعد و هماهنگی\n\nآموزش:\n۱. دو میل سبک را جلوی بدن نگه دارید.\n۲. یک میل را از پشت شانه بچرخانید و برگردانید.\n۳. همین حرکت را با دست دیگر، همراه ضرب، تکرار کنید.\n\nنکته ایمنی: اطراف خود فاصله کافی داشته باشید.'),
  (Icons.directions_walk_rounded, 'پا زدن', 'هدف: استقامت و چابکی\n\nآموزش:\n۱. سبک روی پنجه بایستید.\n۲. پاها را به نوبت با ضرب مرشد حرکت دهید.\n۳. سرعت را کم‌کم زیاد کنید.\n\nنکته ایمنی: در صورت درد زانو متوقف شوید.'),
  (Icons.autorenew_rounded, 'چرخ', 'هدف: تعادل و تمرکز\n\nآموزش:\n۱. دست‌ها را در راستای شانه باز کنید.\n۲. آهسته و روی پنجه بچرخید.\n۳. با پیشرفت تعادل، سرعت را بیشتر کنید.\n\nنکته ایمنی: اگر سرگیجه داشتید بایستید.'),
  (Icons.architecture_rounded, 'کباده‌کشی', 'هدف: قدرت و استقامت دست و شانه\n\nآموزش:\n۱. کباده سبک را با دو دست بالای سر ببرید.\n۲. با خم و راست کردن متناوب دست‌ها، آن را به چپ و راست ببرید.\n۳. گردن و کمر را ثابت نگه دارید.\n\nنکته ایمنی: وزن را تدریجی زیاد کنید.'),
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
