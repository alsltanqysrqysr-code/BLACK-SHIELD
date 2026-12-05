import 'package:flutter/material.dart';

void main() => runApp(const BlackShieldApp());

const bg = Color(0xFF090909);
const panel = Color(0xFF171717);
const red = Color(0xFFB71C1C);
const muted = Color(0xFFAAAAAA);

class BlackShieldApp extends StatelessWidget {
  const BlackShieldApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'BLACK SHIELD',
    theme: ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      colorScheme: const ColorScheme.dark(primary: red, surface: panel),
      useMaterial3: true,
    ),
    home: const DashboardPage(),
  );
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool protectionEnabled = false;
  bool guardianLinked = false;

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        centerTitle: true,
        title: const Text('BLACK SHIELD',
          style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.w900)),
        leading: const Icon(Icons.shield_outlined, color: red),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 8),
          const Icon(Icons.shield_moon_outlined, size: 76, color: red),
          const SizedBox(height: 8),
          const Center(child: Text('احمِ نفسك من نفسك',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
          const SizedBox(height: 24),
          _card(
            icon: protectionEnabled ? Icons.verified_user : Icons.shield_outlined,
            title: 'حالة الحماية',
            subtitle: protectionEnabled
              ? 'تم تفعيل وضع العرض التجريبي'
              : 'لم يتم تفعيل الحماية الفعلية بعد',
            trailing: Switch(
              value: protectionEnabled,
              activeThumbColor: red,
              onChanged: (v) => setState(() => protectionEnabled = v),
            ),
          ),
          const SizedBox(height: 12),
          _card(
            icon: Icons.calendar_month_outlined,
            title: 'مدة الالتزام',
            subtitle: '90 يومًا — تبدأ بعد اكتمال إعداد الحماية والحارس',
            trailing: const Text('90', style: TextStyle(
              color: red, fontSize: 28, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 12),
          _card(
            icon: Icons.person_pin_circle_outlined,
            title: 'الحارس المسؤول',
            subtitle: guardianLinked ? 'تم ربط الحارس (عرض تجريبي)' : 'لم يتم ربط حارس بعد',
            trailing: Icon(guardianLinked ? Icons.check_circle : Icons.chevron_left,
              color: guardianLinked ? Colors.green : muted),
            onTap: () => _message(
              'ربط الحارس',
              'سيُضاف الربط الحقيقي بعد إعداد تسجيل الدخول والخادم. يجب أن يقبل الحارس الدعوة بنفسه.',
            ),
          ),
          const SizedBox(height: 12),
          _card(
            icon: Icons.emergency_outlined,
            title: 'طلب طوارئ',
            subtitle: 'إرسال طلب للحارس؛ مهلة المراجعة المستهدفة حتى 24 ساعة',
            onTap: () => _message(
              'طلب طوارئ',
              'هذه واجهة توضيحية فقط. لا يتم إرسال طلب حقيقي في هذه النسخة.',
            ),
          ),
          const SizedBox(height: 12),
          _card(
            icon: Icons.devices_outlined,
            title: 'الأجهزة المرتبطة',
            subtitle: 'عرض الأجهزة التي وافقت على ربطها بالحساب',
            onTap: () => _message(
              'الأجهزة',
              'ستظهر الأجهزة هنا بعد بناء تسجيل الدخول والمزامنة.',
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'تنبيه: هذه نسخة واجهة تجريبية وليست أداة حظر. لا تبدأ مدة الـ90 يومًا إلا بعد تفعيل محرك الحماية واختباره.',
            textAlign: TextAlign.center,
            style: TextStyle(color: muted, fontSize: 12, height: 1.5),
          ),
        ],
      ),
    ),
  );

  Widget _card({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) => Card(
    color: panel,
    margin: EdgeInsets.zero,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    child: ListTile(
      onTap: onTap,
      leading: Icon(icon, color: red, size: 28),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle, style: const TextStyle(color: muted, fontSize: 12)),
      trailing: trailing ?? const Icon(Icons.chevron_left, color: muted),
    ),
  );

  void _message(String title, String body) => showDialog<void>(
    context: context,
    builder: (_) => AlertDialog(
      backgroundColor: panel,
      title: Text(title),
      content: Text(body),
      actions: [TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('حسنًا'),
      )],
    ),
  );
}