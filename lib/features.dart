import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;
import 'extras.dart';
import 'main.dart';
import 'pages.dart';
import 'remote.dart';

const _days = {'دوشنبه': 1, 'سهشنبه': 2, 'چهارشنبه': 3, 'پنجشنبه': 4, 'جمعه': 5, 'شنبه': 6, 'یکشنبه': 7};
final _plugin = FlutterLocalNotificationsPlugin();
const _key = 'class_reminders';

typedef Session = ({String title, int day, String dayName, int hour, int minute});

List<Session> sessions() {
  final list = remote.value['schedule'];
  if (list is! List) return [];
  final result = <Session>[];
  for (final item in list) {
    if (item is! Map) continue;
    final dayName = '${item['day']}'.trim();
    final day = _days[dayName.replaceAll(RegExp('[\u200c ]'), '')];
    final time = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(latinDigits('${item['time']}'.trim()));
    if (day == null || time == null) continue;
    final hour = int.parse(time[1]!), minute = int.parse(time[2]!);
    if (hour > 23 || minute > 59) continue;
    result.add((title: '${item['title'] ?? 'کلاس زورخانه'}', day: day, dayName: dayName, hour: hour, minute: minute));
  }
  return result;
}

// ساعت کلاس‌ها به وقت ایران است.
tz.TZDateTime _next(Session s, {Duration before = Duration.zero}) {
  final now = tz.TZDateTime.now(tz.getLocation('Asia/Tehran'));
  var date = tz.TZDateTime(now.location, now.year, now.month, now.day + (s.day - now.weekday) % 7, s.hour, s.minute).subtract(before);
  if (!date.isAfter(now)) date = date.add(const Duration(days: 7));
  return date;
}

Future<void> initReminders() async {
  tzdata.initializeTimeZones();
  try {
    await _plugin.initialize(const InitializationSettings(android: AndroidInitializationSettings('@mipmap/ic_launcher')));
    remote.addListener(syncReminders);
    await syncReminders();
  } catch (_) {}
}

Future<void> syncReminders() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    await _plugin.cancelAll();
    if (!(prefs.getBool(_key) ?? false)) return;
    final list = sessions();
    for (var i = 0; i < list.length; i++) {
      final s = list[i];
      await _plugin.zonedSchedule(
        i,
        'یادآور کلاس زورخانه',
        '${s.title}، یک ساعت دیگر',
        _next(s, before: const Duration(hours: 1)),
        const NotificationDetails(android: AndroidNotificationDetails('class', 'یادآور کلاس', importance: Importance.high, priority: Priority.high)),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
      );
    }
  } catch (_) {}
}

class NextClassCard extends StatefulWidget {
  const NextClassCard({super.key});
  @override
  State<NextClassCard> createState() => _NextClassCardState();
}

class _NextClassCardState extends State<NextClassCard> {
  bool enabled = false;
  late final Timer timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(minutes: 1), (_) => setState(() {}));
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => enabled = p.getBool(_key) ?? false);
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  Future<void> toggle(bool value) async {
    if (value) {
      var granted = false;
      try {
        granted = await _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission() ?? false;
      } catch (_) {}
      if (!mounted) return;
      if (!granted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('اجازه اعلان داده نشد. آن را از تنظیمات گوشی فعال کنید.')));
        return;
      }
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
    if (mounted) setState(() => enabled = value);
    await syncReminders();
  }

  @override
  Widget build(BuildContext context) {
    final list = sessions()..sort((a, b) => _next(a).compareTo(_next(b)));
    var text = 'برنامه کلاس‌ها هنوز ثبت نشده است.';
    if (list.isNotEmpty) {
      final s = list.first, date = _next(s);
      final now = tz.TZDateTime.now(date.location);
      final tomorrow = now.add(const Duration(days: 1));
      final when = date.day == now.day ? 'امروز' : date.day == tomorrow.day ? 'فردا' : s.dayName;
      text = '${s.title}\n$when، ساعت ${s.hour}:${s.minute.toString().padLeft(2, '0')}';
    }
    return Card(
      color: navy2,
      margin: const EdgeInsets.fromLTRB(12, 14, 12, 0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: const BorderSide(color: gold)),
      child: Column(children: [
        ListTile(
          leading: const Icon(Icons.schedule_rounded, color: gold),
          title: const Text('جلسه بعدی کلاس', style: TextStyle(color: gold, fontWeight: FontWeight.w800)),
          subtitle: Text(text, style: const TextStyle(color: cream, height: 1.7)),
        ),
        if (list.isNotEmpty)
          SwitchListTile(value: enabled, onChanged: toggle, title: const Text('یادآوری یک ساعت پیش از هر کلاس', style: TextStyle(color: cream, fontSize: 13))),
      ]),
    );
  }
}

// (دسته، [(واژه، معنی)])
const _groups = [
  ('مکان و جایگاه', [
    ('زورخانه', 'خانه ورزش باستانی و آیین‌های پهلوانی.'),
    ('گود', 'میدان ورزش در میانه زورخانه، معمولاً چندضلعی و پایین‌تر از کف.'),
    ('سردم', 'سکوی بلند مرشد، مشرف بر گود؛ جز مرشد کسی بر آن نمی‌نشیند.'),
  ]),
  ('افراد و مراتب', [
    ('مرشد', 'کسی که با ضرب، زنگ و شعر ورزش را هدایت می‌کند.'),
    ('میاندار', 'ورزشکار باتجربه‌ای که میان گود می‌ایستد و دیگران حرکاتش را دنبال می‌کنند.'),
    ('پیشکسوت', 'ورزشکار باسابقه و محترم؛ پیشکسوتی تنها به سن نیست.'),
    ('کسوت', 'سابقه و رتبه ورزشی که ترتیب احترام و نوبت‌ها با آن سنجیده می‌شود.'),
    ('نوچه', 'ورزشکار جوانی که زیر نظر یک پهلوان شاگردی می‌کند.'),
    ('نوخاسته', 'جوان ورزیده‌ای که برای هنرنمایی و کشتی به زورخانه‌های دیگر هم می‌رود.'),
    ('ساخته', 'ورزشکار کارآزموده‌ای که حرکات و فنون را خوب آموخته است.'),
    ('کهنه‌سوار', 'استاد بسیار باسابقه؛ در گذشته آموزش ورزشکاران با او بود.'),
    ('پهلوان', 'ورزشکاری که افزون بر توان بدنی، به جوانمردی شناخته می‌شود.'),
    ('صاحب ضرب', 'بزرگی که هنگام ورودش مرشد به احترام او ضرب می‌گیرد.'),
    ('صاحب زنگ', 'پهلوان نامداری که هنگام ورودش مرشد زنگ می‌زند.'),
    ('مشت‌مالچی', 'کسی که بدن ورزشکاران را مشت‌مال می‌دهد.'),
  ]),
  ('پوشاک و ابزار', [
    ('لنگ', 'پارچه‌ای که ورزشکار به کمر می‌بندد.'),
    ('تنکه', 'شلوار کوتاه ویژه ورزش باستانی و کشتی.'),
    ('تنبان نطعی', 'شلوار چرمی ویژه کشتی پهلوانی.'),
    ('ضرب', 'ساز کوبه‌ای مرشد.'),
    ('زنگ', 'زنگ فلزی آویخته نزد سردم که مرشد می‌نوازد.'),
    ('تخته شنا', 'تخته‌ای که هنگام شنا دست‌ها روی آن قرار می‌گیرد.'),
    ('سنگ', 'دو تخته سنگین که ورزشکار به پشت خوابیده بالا می‌برد.'),
    ('میل', 'ابزار چوبی سنگین که جفتی دور شانه گردانده می‌شود.'),
    ('میل بازی', 'میل سبک‌تر ویژه پرتاب کردن و گرفتن.'),
    ('کباده', 'ابزار آهنی کمان‌مانند با زنجیر که بالای سر حرکت داده می‌شود.'),
  ]),
  ('حرکات', [
    ('نرمش', 'حرکات آماده‌سازی و کششی بدن.'),
    ('سنگ گرفتن', 'بالا بردن سنگ‌ها به نوبت، همراه غلتیدن به دو پهلو.'),
    ('شنای کرسی', 'شنایی با پاهای بسیار باز، بی‌آنکه کف پا از گود جدا شود.'),
    ('شنای دست و پا مقابل', 'شنایی که پاها هم‌اندازه دست‌ها باز می‌شوند.'),
    ('شنای دوشلاقه', 'دو شنای دست و پا مقابلِ پیاپی و سپس درنگی کوتاه.'),
    ('میل گرفتن', 'گرداندن میل‌ها دور شانه، هماهنگ با ضرب.'),
    ('پا زدن', 'گام‌های تند و موزون؛ گونه‌هایی مانند جنگلی، تبریزی و کرمانی دارد.'),
    ('چرخ', 'چرخیدن ورزشکار در گود، معمولاً به ترتیب از کوچک‌تر به بزرگ‌تر کسوت.'),
    ('کباده کشیدن', 'بردن کباده به دو سوی بالای سر به تناوب.'),
  ]),
  ('آیین‌ها و اصطلاحات', [
    ('رخصت', 'اجازه خواستن از بزرگ‌تر پیش از آغاز حرکت.'),
    ('فرصت', 'پاسخ «رخصت»؛ یعنی اجازه داده شد.'),
    ('خاک‌بوسی', 'بوسیدن خاک گود هنگام ورود، به نشانه فروتنی.'),
    ('دعا', 'نیایش پایان ورزش که حاضران به آن آمین می‌گویند.'),
    ('گلریزان', 'آیین گردآوری کمک برای نیازمندان.'),
    ('گل کشتی', 'شعری که مرشد پیش از کشتی پهلوانی می‌خواند.'),
    ('کشتی پهلوانی', 'کشتی سنتی و آیینی زورخانه.'),
    ('لنگ انداختن', 'انداختن لنگ برای پایان دادن به کشتی؛ کنایه از تسلیم شدن.'),
    ('مشت‌مال', 'مالش و ماساژ بدن ورزشکار.'),
    ('فتوت', 'آیین جوانمردی: گذشت، راستی، فروتنی و یاری دیگران.'),
    ('پوریای ولی', 'پهلوان و عارف سده‌های هفتم و هشتم هجری، نماد فروتنی.'),
  ]),
];

class GlossaryPage extends StatefulWidget {
  const GlossaryPage({super.key});
  @override
  State<GlossaryPage> createState() => _GlossaryPageState();
}

class _GlossaryPageState extends State<GlossaryPage> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    // نیم‌فاصله، فاصله و حروف عربی در جست‌وجو یکسان می‌شوند.
    String norm(String t) => t.replaceAll('ي', 'ی').replaceAll('ك', 'ک').replaceAll('آ', 'ا').replaceAll(RegExp('[\u200c ]'), '');
    final q = norm(query);
    final found = [
      for (final g in _groups) (g.$1, g.$2.where((w) => norm(w.$1).contains(q) || norm(w.$2).contains(q)).toList()),
    ].where((g) => g.$2.isNotEmpty).toList();
    return PageShell(
      title: 'واژه‌نامه زورخانه',
      body: ListView(padding: const EdgeInsets.all(18), children: [
        TextField(onChanged: (v) => setState(() => query = v), decoration: const InputDecoration(labelText: 'جست‌وجوی واژه', prefixIcon: Icon(Icons.search), border: OutlineInputBorder())),
        const Padding(padding: EdgeInsets.only(top: 10), child: Text('رسم‌ها و اصطلاحات در زورخانه‌ها ممکن است کمی متفاوت باشد.', style: TextStyle(color: cream, fontSize: 12))),
        if (found.isEmpty) const Padding(padding: EdgeInsets.all(18), child: Text('واژه‌ای پیدا نشد.')),
        for (final g in found) ...[
          Padding(padding: const EdgeInsets.only(top: 18), child: Text(g.$1, style: const TextStyle(color: gold2, fontSize: 18, fontWeight: FontWeight.w900))),
          for (final w in g.$2)
            ListTile(
              title: Text(w.$1, style: const TextStyle(color: gold, fontWeight: FontWeight.w800)),
              subtitle: Text(w.$2, style: const TextStyle(color: cream, height: 1.7)),
            ),
        ],
      ]),
    );
  }
}

class DonationPage extends StatelessWidget {
  const DonationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final raw = remote.value['donation'];
    String field(String key) => raw is Map && raw[key] is String ? (raw[key] as String).trim() : '';
    final card = latinDigits(field('card')).replaceAll(RegExp('[^0-9]'), '');
    var sheba = latinDigits(field('sheba')).replaceAll(RegExp('[^0-9]'), '');
    final owner = field('owner');
    Widget row(String label, String value) => Card(
          color: navy2,
          margin: const EdgeInsets.only(top: 12),
          child: ListTile(
            title: Text(label, style: const TextStyle(color: gold)),
            subtitle: Text(value, textDirection: TextDirection.ltr, style: const TextStyle(color: cream, fontSize: 16)),
            trailing: IconButton(
              tooltip: 'کپی',
              icon: const Icon(Icons.copy, color: gold),
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: value));
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$label کپی شد.')));
              },
            ),
          ),
        );
    // فقط شماره کامل و همراه با نام صاحب حساب نمایش داده می‌شود.
    final validCard = card.length == 16, validSheba = sheba.length == 24;
    final ready = owner.isNotEmpty && (validCard || validSheba);
    return PageShell(
      title: 'کمک به زورخانه',
      body: ListView(padding: const EdgeInsets.all(18), children: [
        Text(ready ? 'به نام: $owner\nپیش از واریز، نام صاحب حساب را در برنامه بانک بررسی کنید.' : 'شماره حساب رسمی زورخانه هنوز ثبت نشده است.', style: const TextStyle(color: cream, height: 1.8)),
        if (ready && validCard) row('شماره کارت', card),
        if (ready && validSheba) row('شماره شبا', 'IR$sheba'),
      ]),
    );
  }
}
