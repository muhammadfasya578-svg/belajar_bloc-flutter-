import 'package:belajar_bloc/bloc/jadwal_matakuliah_bloc.dart';
import 'package:belajar_bloc/bloc/jadwal_matakuliah_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class JadwalMatakuliahPage extends StatelessWidget {
  const JadwalMatakuliahPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<JadwalMatakuliahBloc, JadwalMatakuliahState>(
        bloc: context.read<JadwalMatakuliahBloc>()
          ..add(JadwalMatakuliahEventLoadList()),
        builder: (context, state) {
          if (state is JadwalMatakuliahStateLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is JadwalMatakuliahStateLoadedList) {
            return ListView.builder(
              itemCount: state.jadwalMatakuliah.length,
              itemBuilder: (context, index) {
                final jadwal = state.jadwalMatakuliah[index];
                return ListTile(
                  title: Text(jadwal.namaMatkul),
                  subtitle: Text(
                    '${jadwal.hari} ${jadwal.jamMulai} - ${jadwal.jamSelesai}',
                  ),
                );
              },
            );
          } else if (state is JadwalMatakuliahStateError) {
            return Center(child: Text(state.message));
          }
          return const Center(child: Text('No data'));
        },
      ),
    );
  }
}
