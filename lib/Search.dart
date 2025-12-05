import 'package:flutter/material.dart';
import 'DetailScreen.dart';
import 'list.dart';

class Search extends StatelessWidget {

  final list item1 =
  list('الصفحة الرئيسية', 'نتقل إلى الواجهة الرئيسية للتطبيق', Icons.home);
  final list item2 =
  list('البحث', 'ابحث عن أي عنصر داخل التطبيق بسهولة', Icons.search);
  final list item3 =
  list('الإعدادات', 'قم بتغيير إعدادات التطبيق بما يناسبك.', Icons.settings);
  final list item4 =
  list('الملف الشخصي', 'عرض وتعديل معلومات حسابك', Icons.person);

   Search({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: ListView(
        children: [
          ListTile(
            leading: Icon(item1.icon),
            title: Text(item1.title),
            subtitle: Text(item1.subtitle),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(item: item1),
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(item2.icon),
            title: Text(item2.title),
            subtitle: Text(item2.subtitle),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(item: item2),
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(item3.icon),
            title: Text(item3.title),
            subtitle: Text(item3.subtitle),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(item: item3),
                ),
              );
            },
          ),
          ListTile(
            leading: Icon(item4.icon),
            title: Text(item4.title),
            subtitle: Text(item4.subtitle),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(item: item4),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
