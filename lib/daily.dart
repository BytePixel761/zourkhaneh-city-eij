import 'package:flutter/material.dart';
import 'main.dart';

// گزیده بیت‌های بخش «شعر زورخانه»
const _verses = [
  ('افتادگی آموز اگر طالب فیضی\nهرگز نخورد آب زمینی که بلند است', 'منسوب به پوریای ولی'),
  ('گر بر سر نفس خود امیری، مردی\nبر کور و کر ار نکته نگیری، مردی', 'منسوب به رودکی'),
  ('مردی نبود فتاده را پای زدن\nگر دست فتاده‌ای بگیری، مردی', 'منسوب به رودکی'),
  ('ز نیرو بود مرد را راستی\nز سستی کژی زاید و کاستی', 'فردوسی'),
  ('تواضع کند هوشمند گزین\nنهد شاخ پرمیوه سر بر زمین', 'سعدی'),
  ('آسایش دو گیتی تفسیر این دو حرف است\nبا دوستان مروت، با دشمنان مدارا', 'حافظ'),
  ('از علی آموز اخلاص عمل\nشیر حق را دان مطهر از دغل', 'مولانا'),
  ('تن آدمی شریف است به جان آدمیت\nنه همین لباس زیباست نشان آدمیت', 'سعدی'),
  ('درخت دوستی بنشان که کام دل به بار آرد\nنهال دشمنی برکن که رنج بی‌شمار آرد', 'حافظ'),
];

class DailyVerseCard extends StatelessWidget {
  const DailyVerseCard({super.key});

  @override
  Widget build(BuildContext context) {
    // هر دقیقه بررسی می‌شود تا با عوض شدن روز، بیت هم عوض شود.
    return StreamBuilder<void>(
      stream: Stream<void>.periodic(const Duration(minutes: 1)),
      builder: (context, _) {
        final now = DateTime.now();
        final day = DateTime.utc(now.year, now.month, now.day).difference(DateTime.utc(2026)).inDays;
        final verse = _verses[day % _verses.length];
        return Card(
          color: navy2,
          margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: const BorderSide(color: gold)),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(children: [
              const Text('بیت روز', style: TextStyle(color: gold, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              Text(verse.$1, textAlign: TextAlign.center, style: const TextStyle(color: cream, height: 2)),
              Text(verse.$2, style: const TextStyle(color: gold2, fontSize: 11)),
            ]),
          ),
        );
      },
    );
  }
}
