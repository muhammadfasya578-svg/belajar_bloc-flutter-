import 'package:belajar_bloc/models/jadwal_matakuliah.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';


part 'jadwal_matakuliah_event.dart';

class JadwalMatakuliahBloc
    extends Bloc<JadwalMatakuliahEvent, JadwalMatakuliah> {
  JadwalMatakuliahBloc() : super(JadwalMatakuliahStateInitial()) {
    // final dio = Dio();
    final baseUrl =
        'http://localhost:8003/api'; //    http://192.168.10.147:8003/api
    final dio = Dio(BaseOptions(baseUrl: baseUrl));
    // final dio = Dio(BaseOptions(baseUrl: 'http://localhost:8003/api'));
    on<JadwalMatakuliahEventLoadList>((event, emit) async {
      try {
        emit(JadwalMatakuliahStateLoading());
        await Future.delayed(const Duration(seconds: 1));
        final response = await dio.get('/jadwal-kuliah');
        print(response.data);
        print(response.statusCode);
        print(response.statusMessage);
        emit(
          JadwalMatakuliahStateLoadedList(
            (response.data as List).map((e) {
              print(e);
              return JadwalMatakuliah.fromJson(e);
            }).toList(),
          ),
        );
      } catch (e) {
        emit(JadwalMatakuliahStateError(e.toString()));
      }
    });

    on<JadwalMatakuliahEventLoad>((event, emit) async {
      try {
        emit(JadwalMatakuliahStateLoading());
        await Future.delayed(const Duration(seconds: 1));
        final response = await dio.get('/jadwal-kuliah/${event.id}');
        print(response.data);
        print(response.statusCode);
        print(response.statusMessage);
        emit(
          JadwalMatakuliahStateLoaded(JadwalMatakuliah.fromJson(response.data)),
        );
      } catch (e) {
        emit(JadwalMatakuliahStateError(e.toString()));
      }
    });

    on<JadwalMatakuliahEventSave>((event, emit) async {
      try {
        emit(JadwalMatakuliahStateLoading());
        final response = await dio.post(
          '/jadwal-kuliah',
          data: event.jadwalMatakuliah.toJson(),
        );
        print(response.data);
        print(response.statusCode);
        print(response.statusMessage);
        emit(JadwalMatakuliahStateSaved("Data berhasil disimpan"));
      } catch (e) {
        emit(JadwalMatakuliahStateError(e.toString()));
      }
    });

    on<JadwalMatakuliahEventUpdate>((event, emit) async {
      try {
        emit(JadwalMatakuliahStateLoading());
        final response = await dio.put(
          '/jadwal-kuliah/${event.jadwalMatakuliah.id}',
          data: event.jadwalMatakuliah.toJson(),
        );
        print(response.data);
        print(response.statusCode);
        print(response.statusMessage);
        emit(JadwalMatakuliahStateSaved("Data berhasil diperbarui"));
      } catch (e) {
        emit(JadwalMatakuliahStateError(e.toString()));
      }
    });

    on<JadwalMatakuliahEventDelete>((event, emit) async {
      try {
        emit(JadwalMatakuliahStateLoading());
        final response = await dio.delete('/jadwal-kuliah/${event.id}');
        print(response.data);
        print(response.statusCode);
        print(response.statusMessage);
        emit(JadwalMatakuliahStateDeleted("Data berhasil dihapus"));
      } catch (e) {
        emit(JadwalMatakuliahStateError(e.toString()));
      }
    });
  }
}
