import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'content.dart';
import 'main.dart';
import 'pages.dart';
import 'remote.dart';

// رقم‌های فارسی و عربی را به رقم لاتین تبدیل می‌کند.
String latinDigits(String text) => text.replaceAllMapped(RegExp('[۰-۹٠-٩]'), (m) {
      final c = m[0]!.codeUnitAt(0);
      return '${c >= 0x06F0 ? c - 0x06F0 : c - 0x0660}';
    });

String phoneNumber() => latinDigits(setting('phone', contactPhone)).replaceAll(RegExp(r'[^0-9+]'), '');

// آدرس بدون https (مثل t.me/name) هم باز می‌شود.
Uri webUri(String text) {
  final value = text.contains('://') ? text : 'https://$text';
  return Uri.tryParse(value) ?? Uri.parse('https://example.com');
}

Future<void> openLink(BuildContext context, Uri uri) async {
  // مقدارهای نمونه باز نمی‌شوند تا کاربر به شماره یا لینک ساختگی هدایت نشود.
  if (uri.host == 'example.com' || uri.path == '09000000000') {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('اطلاعات تماس هنوز ثبت نشده است.')));
    return;
  }
  if (uri.scheme == 'http' || uri.scheme == 'https') {
    try {
      await InternetAddress.lookup(uri.host).timeout(const Duration(seconds: 4));
    } catch (_) {
      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('اینترنت در دسترس نیست. این مطلب به اینترنت نیاز دارد.')));
      return;
    }
  }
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

  // فرم ثبت‌نام روی گوشی می‌ماند تا دوباره تایپ نشود.
  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (!mounted) return;
      name.text = p.getString('reg_name') ?? '';
      age.text = p.getString('reg_age') ?? '';
      final c = p.getString('reg_class');
      if (classNames.contains(c)) setState(() => selected = c!);
    });
  }

  @override
  void dispose() {
    name.dispose();
    age.dispose();
    super.dispose();
  }

  void register() {
    final years = int.tryParse(latinDigits(age.text.trim()));
    if (name.text.trim().isEmpty || years == null || years < 3 || years > 99) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('نام و سن درست (۳ تا ۹۹) را وارد کنید.')));
      return;
    }
    final savedName = name.text;
    SharedPreferences.getInstance().then((p) {
      p.setString('reg_name', savedName);
      p.setString('reg_age', '$years');
      p.setString('reg_class', selected);
    });
    final message = 'درخواست ثبت‌نام در زورخانه محبین اهل بیت شهر ایج\nنام: ${name.text.trim()}\nسن: $years\nکلاس: $selected';
    openLink(context, Uri(scheme: 'sms', path: phoneNumber(), query: 'body=${Uri.encodeComponent(message)}'));
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      title: 'تماس و ثبت‌نام',
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('راه‌های تماس ', style: _heading),
          goldButton(Icons.call, 'تماس با مسئول زورخانه', () => openLink(context, Uri(scheme: 'tel', path: phoneNumber()))),
          goldButton(Icons.campaign, 'کانال زورخانه', () => openLink(context, webUri(setting('channelUrl', channelUrl)))),
          goldButton(Icons.groups, 'گروه ورزشکاران', () => openLink(context, webUri(setting('groupUrl', groupUrl)))),
          const SizedBox(height: 28),
          const Text('ثبت‌نام در کلاس', style: _heading),
          const SizedBox(height: 10),
          TextField(controller: name, decoration: const InputDecoration(labelText: 'نام و نام خانوادگی', border: OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: age, keyboardType: TextInputType.number, maxLength: 2, decoration: const InputDecoration(labelText: 'سن', border: OutlineInputBorder())),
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
class TrainingMedia extends StatefulWidget {
  const TrainingMedia({super.key, required this.number});
  final int number;

  @override
  State<TrainingMedia> createState() => _TrainingMediaState();
}

class _TrainingMediaState extends State<TrainingMedia> {
  late final Future<List<String>> images = _load();

  Future<List<String>> _load() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    return manifest.listAssets().where((p) => p.startsWith('assets/training/${widget.number}_')).toList()..sort();
  }

  @override
  Widget build(BuildContext context) {
    final video = widget.number <= videoLinks.length ? videoLinks[widget.number - 1] : '';
    return Column(
      children: [
        const SizedBox(height: 12),
        FutureBuilder<List<String>>(
          future: images,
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
        if (video.isNotEmpty)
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
          const Text('تاریخچه زورخانه محبین اهل بیت شهر ایج', style: _heading),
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

class LocationPage extends StatelessWidget {
  const LocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final place = latinDigits(setting('mapLocation', mapLocation)).replaceAll('٫', '.').replaceAll(' ', '').replaceAll('،', ',');
    final text = setting('address', address);
    return PageShell(
      title: 'مکان و مسیر',
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Icon(Icons.location_on, color: gold, size: 72),
          Text(text.isEmpty ? 'آدرس زورخانه هنوز ثبت نشده است.' : text, textAlign: TextAlign.center, style: _body),
          if (place.isNotEmpty)
            goldButton(Icons.directions, 'مسیریابی', () => openLink(context, Uri.parse('geo:$place?q=$place'))),
        ],
      ),
    );
  }
}

Future<void> shareApp(BuildContext context) async {
  final url = setting('downloadUrl', downloadUrl);
  if (url.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('لینک دانلود برنامه هنوز ثبت نشده است.')));
    return;
  }
  await SharePlus.instance.share(ShareParams(text: 'برنامه زورخانه محبین اهل بیت شهر ایج را نصب کنید:\n$url'));
}
