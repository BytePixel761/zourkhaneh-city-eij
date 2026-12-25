import 'package:flutter/material.dart';
import 'extras.dart';
import 'content.dart';
import 'main.dart';
import 'pages.dart';

// محتوای بخش «تمرینات و آموزش‌ها» را اینجا ویرایش کنید.
class Training {
  const Training(this.icon, this.title, this.level, this.goal, this.gear, this.steps, this.start, this.mistakes, this.safety);
  final IconData icon;
  final String title, level, goal, gear, start, safety;
  final List<String> steps, mistakes;
}

const trainings = <Training>[
  Training(Icons.accessibility_new_rounded, '۱. گرم کردن و نرمش', 'مقدماتی',
    'بالا بردن دمای بدن و آماده کردن مفاصل برای تمرین', 'لباس راحت',
    ['۵ دقیقه راه رفتن تند یا دویدن آرام درجا.', 'چرخش آرام گردن (نیم‌دایره)، شانه‌ها، مچ دست و مچ پا.', 'چرخش لگن و خم و راست کردن آرام زانو.', 'چند تکرار سبک از حرکتی که قرار است تمرین کنید.', 'نمونه نرمش‌های زورخانه‌ای: جنگلی، خنجرکشی، پای چپ و راست، صلیب، کف‌گرگی، کمان و خمیرگیری.'],
    '۱۰ تا ۱۵ دقیقه، پیش از هر تمرین', ['شروع ناگهانی با حرکت سنگین', 'کشش‌های ضربه‌ای و پرشی'], 'اگر هنوز بدنتان گرم نشده، گرم کردن را ادامه دهید.'),
  Training(Icons.view_agenda_rounded, '۲. سنگ گرفتن', 'پیشرفته',
    'تقویت سینه، پشت بازو و شانه', 'دو سنگ (تخته‌های چوبی سنگین) و زیرانداز',
    ['به پشت دراز بکشید و زانوها را کمی خم کنید.', 'دستگیره‌ها را محکم بگیرید و مچ را صاف نگه دارید.', 'به یک پهلو بغلتید و سنگِ طرف مقابل را رو به بالا فشار دهید.', 'آرام پایین بیاورید و همین کار را در سمت دیگر انجام دهید.'],
    'ابتدا فقط الگوی حرکت با وزنه بسیار سبک', ['رها کردن ناگهانی سنگ', 'حبس کردن نفس'], 'فقط با حضور مربی؛ برای مبتدیان و نوجوانان با سنگ سنگین مناسب نیست.'),
  Training(Icons.sports_gymnastics_rounded, '۳. شنای زورخانه‌ای', 'مقدماتی',
    'قدرت دست، سینه، شانه و میان‌تنه', 'تخته شنا',
    ['دست‌ها را روی تخته و پاها را بازتر از شانه بگذارید.', 'شکم را سفت کنید تا کمر گود نشود.', 'با دم پایین بروید و سینه را به تخته نزدیک کنید.', 'با بازدم و با حرکت رو به جلو و بالا برگردید.'],
    '۲ نوبت ۵ تا ۱۰ تایی با استراحت کافی', ['افتادن لگن', 'باز شدن زیاد آرنج‌ها به طرفین'], 'در صورت دشواری، زانوها را روی زمین بگذارید.'),
  Training(Icons.fitness_center_rounded, '۴. میل گرفتن', 'متوسط',
    'تقویت شانه، ساعد، قدرت گرفتن و هماهنگی', 'یک جفت میل سبک',
    ['پاها را به عرض شانه باز کنید و زانو را نرم نگه دارید.', 'میل‌ها را جلوی شانه و عمود نگه دارید.', 'یک میل را از کنار شانه به پشت ببرید و به جای خود برگردانید.', 'با دست دیگر تکرار کنید و با ضرب هماهنگ شوید.', 'اول آهسته تمرین کنید؛ سرعت را بعد از تسلط زیاد کنید.'],
    '۲ نوبت ۱۰ تایی با سبک‌ترین میل', ['قوس دادن کمر', 'انتخاب میل سنگین پیش از یادگیری مسیر حرکت'], 'پیش از تمرین سالم بودن میل را بررسی کنید، دور خود فضای کافی داشته باشید و دستتان خشک باشد.'),
  Training(Icons.directions_walk_rounded, '۵. پا زدن', 'مقدماتی',
    'استقامت قلبی، چابکی و هماهنگی', 'کف مناسب و غیرلغزنده',
    ['سبک روی سینه پا بایستید.', 'پاها را به نوبت و منظم با ضرب حرکت دهید.', 'نرم فرود بیایید و سرعت را کم‌کم زیاد کنید.'],
    '۳ نوبت ۳۰ ثانیه‌ای', ['کوبیدن پاشنه به زمین', 'تند کردن زودهنگام'], 'با درد زانو، ساق یا مچ، تمرین را متوقف کنید.'),
  Training(Icons.autorenew_rounded, '۶. چرخیدن', 'متوسط',
    'تعادل، تمرکز و کنترل بدن', 'گود خلوت',
    ['دست‌ها را در راستای شانه باز کنید.', 'روی سینه پا و آهسته شروع به چرخیدن کنید.', 'سر را هم‌راستای بدن نگه دارید.', 'سرعت را آرام کم کنید و سپس بایستید.'],
    'چند دور آهسته، سپس استراحت', ['توقف ناگهانی', 'شروع با سرعت زیاد'], 'با سرگیجه یا تهوع بنشینید و ادامه ندهید.'),
  Training(Icons.architecture_rounded, '۷. کباده کشیدن', 'پیشرفته',
    'استقامت شانه و دست‌ها', 'کباده تمرینی سبک',
    ['کباده را با دو دست بالای سر ببرید.', 'یک آرنج را خم و دست دیگر را باز کنید.', 'حرکت را نرم و متناوب به چپ و راست ادامه دهید.', 'تنه و گردن را ثابت نگه دارید.'],
    '۲ نوبت کوتاه ۲۰ ثانیه‌ای', ['پرتاب کباده با شتاب', 'خم کردن سر و کمر'], 'در صورت مشکل شانه یا گردن، پیش از تمرین با پزشک مشورت کنید.'),
];

const guides = <Entry>[
  (Icons.handshake_rounded, 'آداب گود', '• با لباس پاکیزه و با احترام وارد شوید.\n• به مرشد، میاندار و پیشکسوتان احترام بگذارید.\n• جای خود را طبق رسم زورخانه انتخاب کنید و نظم گروه را نگه دارید.\n• فروتنی و کمک به تازه‌واردها بخشی از تمرین است.'),
  (Icons.calendar_today_rounded, 'برنامه پیشنهادی ۴ هفته اول', 'دو جلسه در هفته با حداقل یک روز فاصله:\n\nهفته ۱ و ۲: گرم کردن، شنا، پا زدن، سرد کردن\nهفته ۳ و ۴: موارد بالا + آموزش میل سبک\n\nفقط وقتی حرکت را درست انجام می‌دهید، تعداد را کم‌کم بیشتر کنید.'),
  (Icons.self_improvement_rounded, 'سرد کردن و بازیابی', '۵ دقیقه راه رفتن آرام، سپس کشش ملایم شانه، سینه، ساق و ران (هر کدام ۲۰ تا ۳۰ ثانیه). آب بنوشید و خواب کافی داشته باشید.'),
  (Icons.health_and_safety_rounded, 'پیش از شروع', 'اگر بیماری قلبی، فشار خون، آسیب مفصلی یا بیماری دیگری دارید، اول با پزشک مشورت کنید. با درد قفسه سینه، تنگی نفس غیرعادی یا سرگیجه، فوراً تمرین را متوقف کنید و کمک پزشکی بگیرید.'),
];

class TrainingPage extends StatelessWidget {
  const TrainingPage({super.key});

  Widget _block(String title, String text) => Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Text.rich(TextSpan(children: [
          TextSpan(text: '$title\n', style: const TextStyle(color: gold, fontWeight: FontWeight.w800)),
          TextSpan(text: text, style: const TextStyle(color: cream)),
        ], style: const TextStyle(height: 1.8))),
      );

  Widget _card(IconData icon, String title, String? subtitle, List<Widget> children) => Card(
        color: navy2,
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: gold2)),
        child: ExpansionTile(
          key: PageStorageKey<String>(title),
          leading: Icon(icon, color: gold),
          title: Text(title, style: const TextStyle(color: cream, fontSize: 14, fontWeight: FontWeight.w800)),
          subtitle: subtitle == null ? null : Text(subtitle, style: const TextStyle(color: gold2, fontSize: 11)),
          shape: const Border(),
          childrenPadding: const EdgeInsets.fromLTRB(18, 0, 18, 16),
          expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return PageShell(
      title: 'تمرینات و آموزش‌ها',
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('راهنمای عمومی ورزش زورخانه‌ای. تعدادها پیشنهاد شروع‌اند و نظر مربی مقدم است.', style: TextStyle(color: cream, height: 1.8)),
          const SizedBox(height: 16),
          for (final g in guides) _card(g.$1, g.$2, null, [Text(g.$3, style: const TextStyle(color: cream, height: 1.8))]),
          _card(Icons.school_rounded, 'آشنایی با آیین‌ها', 'منبع: آوای مرشد (نیاز به اینترنت)', [
            for (final l in siteGuides)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.open_in_new, color: gold),
                title: Text(l.$1, style: const TextStyle(color: cream, fontSize: 13)),
                onTap: () => openLink(context, Uri.parse(l.$2)),
              ),
          ]),
          _card(Icons.music_note_rounded, 'آموزش ضرب زورخانه', 'منبع: آوای مرشد (نیاز به اینترنت)', [
            for (final l in zarbLessons)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.open_in_new, color: gold),
                title: Text(l.$1, style: const TextStyle(color: cream, fontSize: 13)),
                onTap: () => openLink(context, Uri.parse(l.$2)),
              ),
          ]),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Text('حرکات', style: TextStyle(color: gold, fontSize: 18, fontWeight: FontWeight.w800)),
          ),
          for (final t in trainings)
            _card(t.icon, t.title, 'سطح: ${t.level}', [
              _block('هدف', t.goal),
              _block('وسایل', t.gear),
              _block('مراحل اجرا', [for (final s in t.steps) '• $s'].join('\n')),
              _block('شروع پیشنهادی', t.start),
              _block('اشتباه‌های رایج', [for (final m in t.mistakes) '• $m'].join('\n')),
              _block('نکته ایمنی', t.safety),
              TrainingMedia(number: trainings.indexOf(t) + 1),
            ]),
        ],
      ),
    );
  }
}
