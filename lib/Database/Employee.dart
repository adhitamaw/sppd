class Employee {
  final String Id;
  final String Nama;
  final String statusPegawai;
  final String golongan;
  final String jabatan;

  Employee({
    required this.Id,
    required this.Nama,
    required this.statusPegawai,
    required this.golongan,
    required this.jabatan,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      Id: json['EMP_ID'],
      Nama: json['EMP_NM'] ?? '',
      statusPegawai: json['OFFCR_TP_CD'],
      golongan: json['GRD_CD'],
      jabatan: json['WORK_TP_CD'],
    );
  }
}
