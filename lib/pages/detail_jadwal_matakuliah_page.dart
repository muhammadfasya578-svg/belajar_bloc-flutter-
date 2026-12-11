import 'package:belajar_bloc/models/jadwal_matakuliah.dart';
import 'package:flutter/widgets.dart';

class DetailJadwalMatakuliahPage extends StatelessWidget {
  const DetailJadwalMatakuliahPage({
    super.key,
    required this.jadwalId,
    required this.jadwalMatakuliah,
  });

  final String jadwalId;
  final JadwalMatakuliah jadwalMatakuliah;

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
