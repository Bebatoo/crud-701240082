import 'package:material_ui/material_ui.dart';

class BarisInfo extends StatelessWidget {
  final String label;
  final String nilai;

  const BarisInfo({super.key, required this.label, required this.nilai});

  @override
  Widget build(BuildContext context) {
    return ListTile(dense: true, title: Text(label), subtitle: Text(nilai));
  }
}
