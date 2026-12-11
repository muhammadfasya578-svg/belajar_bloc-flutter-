class JadwalMatakuliah {
  String? kodeMatkul;
  String? namaMatkul;
  int? dosen;
  String? hari;
  String? jamMulai;
  String? jamSelesai;

  JadwalMatakuliah({
    this.kodeMatkul,
    this.namaMatkul,
    this.dosen,
    this.hari,
    this.jamMulai,
    this.jamSelesai,
  });

  factory JadwalMatakuliah.fromJson(Map<String, dynamic> json) =>
      JadwalMatakuliah(
        kodeMatkul: json["kode_matkul"] ?? "",
        namaMatkul: json["nama_matkul"] ?? "",
        dosen: json["dosen"] ?? 0,
        hari: json["hari"] ?? "",
        jamMulai: json["jam_mulai"] ?? "",
        jamSelesai: json["jam_selesai"] ?? "",
      );

  Map<String, dynamic> toJson() => {
    "kode_matkul": kodeMatkul,
    "nama_matkul": namaMatkul,
    "dosen": dosen,
    "hari": hari,
    "jam_mulai": jamMulai,
    "jam_selesai": jamSelesai,
  };
}
