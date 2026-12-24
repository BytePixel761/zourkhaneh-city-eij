import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'content.dart';
import 'main.dart';
import 'pages.dart';

Future<void> openLink(BuildContext context, Uri uri) async {
  var ok = false;
  try {
    ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (_) {}
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('باز کردن ممکن نشد.')));
  }
}

Widget goldButton(IconData icon, String label, VoidCallback onTap) => Padding(
      padding: const EdgeInsets.only(top: 10),
      child: FilledButton.icon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Text(label),
        style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: navy, minimumSize: const Size.fromHeight(48)),
      ),
    );

const _heading = TextStyle(color: gold, fontSize: 18, fontWeight: FontWeight.w800);
const _body = TextStyle(color: cream, height: 1.8);

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});
  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final name = TextEditingController();
  final age = TextEditingController();
  String selected = classNames.first;

  @override
  void dispose() {
    name.dispose();
    age.dispose();
    super.dispose();
  }

  void register() {
    if (name.text.trim().isEmpty || age.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('نام و سن را وارد کنید.')));
      return;
    }
    final message = 'درخواست ثبت‌نام در زورخانه ایج\nنام: ${name.text.trim()}\nسن: ${age.text.trim()}\nکلاس: $selected';
    openLink(context, Uri(scheme: 'sms', path: contactPhone, query: 'body=${Uri.encodeComponent(message)}'));
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      title: 'تماس و ثبت‌نام',
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('راه‌های تماس (شماره و لینک‌ها نمونه‌اند)', style: _heading),
          goldButton(Icons.call, 'تماس با مسئول زورخانه', () => openLink(context, Uri(scheme: 'tel', path: contactPhone))),
          goldButton(Icons.campaign, 'کانال زورخانه', () => openLink(context, Uri.parse(channelUrl))),
          goldButton(Icons.groups, 'گروه ورزشکاران', () => openLink(context, Uri.parse(groupUrl))),
          const SizedBox(height: 28),
          const Text('ثبت‌نام در کلاس', style: _heading),
          const SizedBox(height: 10),
          TextField(controller: name, decoration: const InputDecoration(labelText: 'نام و نام خانوادگی', border: OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: age, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'سن', border: OutlineInputBorder())),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              for (final c in classNames) ChoiceChip(label: Text(c), selected: selected == c, onSelected: (_) => setState(() => selected = c)),
            ],
          ),
          goldButton(Icons.sms, 'آماده کردن پیامک ثبت‌نام', register),
          const Text('پیامک در برنامه پیام گوشی باز می‌شود و خودتان آن را ارسال می‌کنید.', style: _body),
        ],
      ),
    );
  }
}

// عکس‌هایی که نامشان با «شماره حرکت_» شروع شود خودکار نمایش داده می‌شوند.
class TrainingMedia extends StatelessWidget {
  const TrainingMedia({super.key, required this.number});
  final int number;

  Future<List<String>> _load() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    return manifest.listAssets().where((p) => p.startsWith('assets/training/${number}_')).toList()..sort();
  }

  @override
  Widget build(BuildContext context) {
    final video = videoLinks[number - 1];
    return Column(
      children: [
        const SizedBox(height: 12),
        FutureBuilder<List<String>>(
          future: _load(),
          builder: (context, snapshot) {
            final list = snapshot.data ?? const <String>[];
            if (list.isEmpty) return const SizedBox.shrink();
            return SizedBox(
              height: 130,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: list.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) => ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.asset(list[i], cacheWidth: 500)),
              ),
            );
          },
        ),
        if (video.isEmpty)
          const Text('مطلب آموزشی تکمیلی هنوز اضافه نشده است.', style: _body)
        else
          goldButton(Icons.play_circle, 'مطلب آموزشی در آوای مرشد', () => openLink(context, Uri.parse(video))),
      ],
    );
  }
}

class HeritagePage extends StatelessWidget {
  const HeritagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageShell(
      title: 'پیشکسوتان و تاریخچه',
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('محتوای این صفحه نمونه است و واقعیت تاریخی نیست.', style: _body),
          const SizedBox(height: 16),
          const Text('تاریخچه زورخانه ایج', style: _heading),
          for (final h in history)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.history_edu, color: gold),
              title: Text(h.$1, style: const TextStyle(color: gold2)),
              subtitle: Text(h.$2, style: _body),
            ),
          const SizedBox(height: 16),
          const Text('پیشکسوتان', style: _heading),
          for (final p in pioneers)
            Card(
              color: navy2,
              margin: const EdgeInsets.only(top: 12),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    ClipOval(child: Image.asset(p.$5, width: 110, height: 110, fit: BoxFit.cover)),
                    const SizedBox(height: 10),
                    Text(p.$1, style: _heading),
                    Text(p.$2, style: const TextStyle(color: gold2)),
                    const SizedBox(height: 8),
                    Text(p.$3, textAlign: TextAlign.center, style: _body),
                    Text('افتخارات: ${p.$4}', style: _body),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class PoemsPage extends StatelessWidget {
  const PoemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageShell(
      title: 'شعر زورخانه',
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          for (final p in poems)
            Card(
              color: navy2,
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(p.$2, textAlign: TextAlign.center, style: const TextStyle(color: cream, fontSize: 16, height: 2.1)),
                    const SizedBox(height: 8),
                    Text(p.$1, style: const TextStyle(color: gold)),
                    if (p.$3.isNotEmpty) TextButton(onPressed: () => openLink(context, Uri.parse(p.$3)), child: const Text('بیشتر در آوای مرشد')),
                  ],
                ),
              ),
            ),
          goldButton(Icons.open_in_new, 'شعرهای بیشتر در آوای مرشد', () => openLink(context, Uri.parse(tagUrl))),
        ],
      ),
    );
  }
}
