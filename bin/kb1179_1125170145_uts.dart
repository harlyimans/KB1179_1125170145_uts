import 'package:kb1179_1125170145_uts/kb1179_1125170145_uts.dart'
    as kb1179_1125170145_uts;

// Class Mahasiswa
class Mahasiswa {
  String nama;
  String nim;
  String jurusan;
  int angkatan;

  Mahasiswa({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.angkatan,
  });

  void tampilkanData() {
    print("Nama : $nama");
    print("NIM : $nim");
    print("Jurusan : $jurusan");
    print("Angkatan : $angkatan");
  }
}

//Class AsistenDosen
class AsistenDosen extends Mahasiswa {
  String mataKuliah;

  AsistenDosen({
    required super.nama,
    required super.nim,
    required super.jurusan,
    required super.angkatan,
    required this.mataKuliah,
  });

  @override
  void tampilkanData() {
    super.tampilkanData();
    print('Asisten Dosen Mata Kuliah : $mataKuliah');
  }
}

// interface Pendaftaran
abstract class Pendaftaran {
  void daftarMatkul(String matkul);
}

class MahasiswaAktif extends Mahasiswa implements Pendaftaran {
  List<String> matkulDiambil = [];

  MahasiswaAktif({
    required super.nama,
    required super.nim,
    required super.jurusan,
    required super.angkatan,
  });

  @override
  void daftarMatkul(String matkul) {
    matkulDiambil.add(matkul);
    print("$nama berhasil daftar mata kuliah $matkul");
  }
}

void main() {
  // main untuk class Mahasiswa
  var mhs1 = Mahasiswa(
    nama: 'Harlyimans',
    nim: '1125170145',
    jurusan: 'Software Engineering',
    angkatan: 2025,
  );
  mhs1.tampilkanData();
  print('---------------');

  // main untuk Asisten Dosen
  var asdos1 = AsistenDosen(
    nama: 'Harlyimans',
    nim: '1125170145',
    jurusan: 'Software Engineering',
    angkatan: 2025,
    mataKuliah: "Pemrograman Mobile",
  );
  asdos1.tampilkanData();
  print('---------------');

  // main untuk Mahasiswa Aktif
  var mhs2 = MahasiswaAktif(
    nama: 'Imanssetiadi',
    nim: '1125170180',
    jurusan: 'Software Engineering',
    angkatan: 2004,
  );
  mhs2.daftarMatkul('Web Design 1');
  mhs2.daftarMatkul('Mobile Programming');
  mhs2.tampilkanData();
  print("Matkul yang diambil: ${mhs2.matkulDiambil}");
}
