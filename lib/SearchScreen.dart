import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: <Widget>[
        _buildListTile(
          context,
          'البحث عن المنتجات',
          'شاهد أحدث العروض والمنتجات المتاحة',
          Icons.shopify,
        ),
        _buildListTile(
          context,
          'البحث عن المستخدمين',
          'تصفح قائمة المستخدمين المسجلين في التطبيق',
          Icons.people,
        ),
        _buildListTile(
          context,
          'سجل البحث',
          'مراجعة عمليات البحث السابقة',
          Icons.history,
        ),
        _buildListTile(
          context,
          'البحث المتقدم',
          'تحديد خيارات بحث أكثر دقة',
          Icons.filter_alt,
        ),
        _buildListTile(
          context,
          'مساعدة البحث',
          'كيفية استخدام محرك البحث بفعالية',
          Icons.help_outline,
        ),
      ],
    );
  }

  Widget _buildListTile(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
  ) {
    return ListTile(
      leading: Icon(icon, color: Colors.purple),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('تم الضغط على: $title')));
      },
    );
  }
}
