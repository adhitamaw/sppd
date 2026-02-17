import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:sppd/Backend/AlterFunction.dart';
import 'package:sppd/FrontEnd/TickerProvider/SPPD.dart';

import '../../Database/Pesawat.dart';
import '../../Database/Provinsi.dart';

class SppdCreate extends StatefulWidget {
  @override
  _SppdCreateState createState() => _SppdCreateState();
}

class _SppdCreateState extends State<SppdCreate> {
  final _formKey = GlobalKey<FormState>();
  final DateFormat _dateFormat = DateFormat('yyyy-MM-dd');
  final _noSppdController = TextEditingController();
  final _tanggalDikeluarkanController = TextEditingController();
  final _tanggalPermohonanController = TextEditingController();
  final _tanggalMulaiController = TextEditingController();
  final _tanggalAkhirController = TextEditingController();
  final _tipeOrganisasiController = TextEditingController();
  final _transportasiController = TextEditingController();
  final _statusController = TextEditingController();
  final _organisasiController = TextEditingController();
  final _berangkatController = TextEditingController();
  final _tujuanController = TextEditingController();
  final _maksudController = TextEditingController();

  DateTime? _tanggalPermohonan;
  DateTime? _tanggalMulai;
  DateTime? _tanggalAkhir;

  List<Pesawat> pesawatList = [];
  List<Provinsi> provinsiList = [];
  List<String> kodeKota = [];
  late String kodeBerangkat = '';
  late String kodeTujuan = '';
  String Harga = '';
  @override
  void initState() {
    super.initState();
    fetchPesawatList();
    fetchProvinsiList();
  }

  void fetchPesawatList() async {
    String url = 'http://${api}/get_pesawat.php';
    try {
      final response = await http.get(Uri.parse(url));
      print(response.statusCode);
      print(response.body);
      if (response.statusCode == 200) {
        List<dynamic> jsonResponse = json.decode(response.body);
        pesawatList =
            jsonResponse.map((pesawat) => Pesawat.fromJson(pesawat)).toList();
      } else {
        print('Request failed with status: ${response.statusCode}.');
      }
    } catch (e) {
      print('Error fetching pesawat data: $e');
    }
  }

  void fetchProvinsiList() async {
    String url = 'http://${api}/get_kota.php';
    try {
      final response = await http.get(Uri.parse(url));
      print(response.body);
      if (response.statusCode == 200) {
        List<dynamic> jsonResponse = json.decode(response.body);
        provinsiList = jsonResponse
            .map((provinsi) => Provinsi.fromJson(provinsi))
            .toList();
      } else {
        print('Request failed with status: ${response.statusCode}.');
      }
    } catch (e) {
      print('Error fetching provinsi data: $e');
    }
  }

  void _showProvinsiDialog(TextEditingController controller) async {
    // Show dialog and get selected province data
    Map<String, String>? selectedData = await showDialog<Map<String, String>>(
      context: context,
      builder: (BuildContext context) {
        String initialValue = controller.text;
        List<Provinsi> filteredProvinsiList = List.from(provinsiList);

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text('Pilih Provinsi'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Cari provinsi...',
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: (value) {
                      setDialogState(() {
                        filteredProvinsiList = provinsiList
                            .where((provinsi) => provinsi.Nama.toLowerCase()
                                .contains(value.toLowerCase()))
                            .toList();
                      });
                    },
                  ),
                  SizedBox(height: 10),
                  Container(
                    height: 300,
                    child: SingleChildScrollView(
                      child: Column(
                        children: filteredProvinsiList.map((provinsi) {
                          return ListTile(
                            title: Text(provinsi.Nama),
                            onTap: () {
                              // Return both name and code
                              Navigator.of(context).pop({
                                'nama': provinsi.Nama,
                                'kode': provinsi.Kode,
                              });
                            },
                            selected: provinsi.Nama == initialValue,
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    // Update parent state with selected province data
    if (selectedData != null) {
      setState(() {
        controller.text = selectedData['nama']!;

        if (controller == _berangkatController) {
          kodeBerangkat = selectedData['kode']!;
        } else if (controller == _tujuanController) {
          kodeTujuan = selectedData['kode']!;
        }

        // Update harga tiket after selecting province
        if (kodeBerangkat.isNotEmpty && kodeTujuan.isNotEmpty) {
          searchPesawat(kodeBerangkat, kodeTujuan);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    List<String> transportasiList = ['Pesawat'];
    List<String> statusList = ['Complete', 'Menunggu'];
    List<String> tipeOrg = ['Internal', 'External'];
    List<String> org = ['Pusat Data dan Sistem Informasi'];

    void _showTransportasi(TextEditingController controller) async {
      String? selectedTransportasi = await showDialog<String>(
        context: context,
        builder: (BuildContext context) {
          String initialValue = controller.text;
          String? selectedValue = initialValue;

          // Filtered list based on search query
          List<String> filteredTransportasiList = List.from(transportasiList);

          return AlertDialog(
            title: Text('Pilih Transportasi'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Cari transportasi...',
                    prefixIcon: Icon(Icons.search),
                  ),
                  onChanged: (value) {
                    setState(() {
                      filteredTransportasiList = transportasiList
                          .where((transportasi) => transportasi
                              .toLowerCase()
                              .contains(value.toLowerCase()))
                          .toList();
                    });
                  },
                ),
                SizedBox(height: 10),
                Container(
                  height: 300, // Adjust height as needed
                  child: SingleChildScrollView(
                    child: Column(
                      children: filteredTransportasiList.map((transportasi) {
                        return ListTile(
                          title: Text(transportasi),
                          onTap: () {
                            selectedValue = transportasi;
                            Navigator.of(context).pop(selectedValue);
                          },
                          selected: transportasi == initialValue,
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );

      if (selectedTransportasi != null) {
        String displayText =
            selectedTransportasi.replaceAll('C8001', 'Pesawat');
        controller.text = displayText;
      }
    }

    void _showStatus(TextEditingController controller) async {
      String? selectedTransportasi = await showDialog<String>(
        context: context,
        builder: (BuildContext context) {
          String initialValue = controller.text;
          String? selectedValue = initialValue;

          // Filtered list based on search query
          List<String> filteredTransportasiList = List.from(statusList);

          return AlertDialog(
            title: Text('Pilih Transportasi'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 300, // Adjust height as needed
                  child: SingleChildScrollView(
                    child: Column(
                      children: filteredTransportasiList.map((transportasi) {
                        return ListTile(
                          title: Text(transportasi),
                          onTap: () {
                            selectedValue = transportasi;
                            Navigator.of(context).pop(selectedValue);
                          },
                          selected: transportasi == initialValue,
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );

      if (selectedTransportasi != null) {
        String displayText =
            selectedTransportasi.replaceAll('C8001', 'Pesawat');
        controller.text = displayText;
      }
    }

    void _showTipe(TextEditingController controller) async {
      String? selectedTransportasi = await showDialog<String>(
        context: context,
        builder: (BuildContext context) {
          String initialValue = controller.text;
          String? selectedValue = initialValue;

          // Filtered list based on search query
          List<String> filteredTransportasiList = List.from(tipeOrg);

          return AlertDialog(
            title: Text('Pilih Transportasi'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 300, // Adjust height as needed
                  child: SingleChildScrollView(
                    child: Column(
                      children: filteredTransportasiList.map((transportasi) {
                        return ListTile(
                          title: Text(transportasi),
                          onTap: () {
                            selectedValue = transportasi;
                            Navigator.of(context).pop(selectedValue);
                          },
                          selected: transportasi == initialValue,
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );

      if (selectedTransportasi != null) {
        String displayText =
            selectedTransportasi.replaceAll('C8001', 'Pesawat');
        controller.text = displayText;
      }
    }

    void _showOrganisasi(TextEditingController controller) async {
      String? selectedTransportasi = await showDialog<String>(
        context: context,
        builder: (BuildContext context) {
          String initialValue = controller.text;
          String? selectedValue = initialValue;

          // Filtered list based on search query
          List<String> filteredTransportasiList = List.from(org);

          return AlertDialog(
            title: Text('Pilih Transportasi'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 300, // Adjust height as needed
                  child: SingleChildScrollView(
                    child: Column(
                      children: filteredTransportasiList.map((transportasi) {
                        return ListTile(
                          title: Text(transportasi),
                          onTap: () {
                            selectedValue = transportasi;
                            Navigator.of(context).pop(selectedValue);
                          },
                          selected: transportasi == initialValue,
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );

      if (selectedTransportasi != null) {
        String displayText =
            selectedTransportasi.replaceAll('C8001', 'Pesawat');
        controller.text = displayText;
      }
    }

    Future<void> selectDate(
      BuildContext context,
      DateTime? initialDate,
      void Function(DateTime) onDateSelected,
    ) async {
      final selectedDate = await showDatePicker(
        context: context,
        initialDate: initialDate ?? DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(2100),
      );

      if (selectedDate != null) {
        onDateSelected(selectedDate);
      }
    }

    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.7,
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Text('Permohonan', style: TextStyle(color: Colors.black)),
                      Container(
                        width: 130,
                        padding: EdgeInsets.all(5),
                        color: Colors.grey[300],
                        child: TextFormField(
                          readOnly: true,
                          controller: _tanggalPermohonanController,
                          decoration: InputDecoration.collapsed(hintText: ''),
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                          onTap: () async {
                            await selectDate(
                              context,
                              _tanggalPermohonan,
                              (date) {
                                setState(() {
                                  _tanggalPermohonan = date;
                                  _tanggalPermohonanController.text =
                                      _dateFormat.format(date);
                                });
                              },
                            );
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Masukkan Tanggal Permohonan';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 5,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text('Tanggal Mulai',
                          style: TextStyle(color: Colors.black)),
                      Container(
                        width: 130,
                        padding: EdgeInsets.all(5),
                        color: Colors.grey[300],
                        child: TextFormField(
                          readOnly: true,
                          controller: _tanggalMulaiController,
                          decoration: InputDecoration.collapsed(hintText: ''),
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                          onTap: () async {
                            await selectDate(
                              context,
                              _tanggalMulai,
                              (date) {
                                setState(() {
                                  _tanggalMulai = date;
                                  _tanggalMulaiController.text =
                                      _dateFormat.format(date);
                                });
                              },
                            );
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Masukkan Tanggal Mulai';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 5,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text('Tanggal Akhir',
                          style: TextStyle(color: Colors.black)),
                      Container(
                        width: 130,
                        padding: EdgeInsets.all(5),
                        color: Colors.grey[300],
                        child: TextFormField(
                          readOnly: true,
                          controller: _tanggalAkhirController,
                          decoration: InputDecoration.collapsed(hintText: ''),
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                          onTap: () async {
                            await selectDate(
                              context,
                              _tanggalAkhir,
                              (date) {
                                setState(() {
                                  _tanggalAkhir = date;
                                  _tanggalAkhirController.text =
                                      _dateFormat.format(date);
                                });
                              },
                            );
                            print(_tanggalAkhir);
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Masukkan Tanggal Akhir';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Text('Tipe Organisasi',
                          style: TextStyle(color: Colors.black)),
                      Container(
                        width: 130,
                        padding: EdgeInsets.all(5),
                        color: Colors.grey[300],
                        child: TextFormField(
                          readOnly: true,
                          controller: _tipeOrganisasiController,
                          onTap: () {
                            _showTipe(_tipeOrganisasiController);
                          },
                          decoration: InputDecoration.collapsed(hintText: ''),
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 5,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text('Transportasi',
                          style: TextStyle(color: Colors.black)),
                      Container(
                        width: 130,
                        padding: EdgeInsets.all(5),
                        color: Colors.grey[300],
                        child: TextFormField(
                          controller: _transportasiController,
                          readOnly: true,
                          decoration: InputDecoration.collapsed(hintText: ''),
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Masukkan Transportasi';
                            }
                            return null;
                          },
                          onTap: () {
                            _showTransportasi(_transportasiController);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 5,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text('Status', style: TextStyle(color: Colors.black)),
                      Container(
                        width: 130,
                        padding: EdgeInsets.all(5),
                        color: Colors.grey[300],
                        child: TextFormField(
                          controller: _statusController,
                          readOnly: true,
                          onTap: () {
                            _showStatus(_statusController);
                          },
                          decoration: InputDecoration.collapsed(hintText: ''),
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Masukkan Status';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Text('Organisasi', style: TextStyle(color: Colors.black)),
                      Container(
                        width: 130,
                        padding: EdgeInsets.all(5),
                        color: Colors.grey[300],
                        child: TextFormField(
                          controller: _organisasiController,
                          readOnly: true,
                          onTap: () {
                            _showOrganisasi(_organisasiController);
                          },
                          decoration: InputDecoration.collapsed(hintText: ''),
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Text('Berangkat', style: TextStyle(color: Colors.black)),
                      Container(
                        width: 130,
                        padding: EdgeInsets.all(5),
                        color: Colors.grey[300],
                        child: TextFormField(
                          controller: _berangkatController,
                          readOnly: true,
                          decoration: InputDecoration.collapsed(hintText: ''),
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Pilih Berangkat';
                            }
                            return null;
                          },
                          onTap: () {
                            _showProvinsiDialog(_berangkatController);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 5,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text('Tujuan', style: TextStyle(color: Colors.black)),
                      Container(
                        width: 130,
                        padding: EdgeInsets.all(5),
                        color: Colors.grey[300],
                        child: TextFormField(
                          controller: _tujuanController,
                          readOnly: true,
                          decoration: InputDecoration.collapsed(hintText: ''),
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.black,
                          ),
                          textAlign: TextAlign.center,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Pilih Tujuan';
                            }
                            return null;
                          },
                          onTap: () {
                            _showProvinsiDialog(_tujuanController);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Harga Tiket',
                          style: TextStyle(color: Colors.black)),
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Harga.isEmpty
                              ? Colors.grey[300]
                              : Colors.green[100],
                          border: Border.all(
                            color: Harga.isEmpty ? Colors.grey : Colors.green,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          Harga.isEmpty
                              ? 'Pilih rute terlebih dahulu'
                              : 'Rp ${NumberFormat('#,###', 'id_ID').format(double.tryParse(Harga) ?? 0)}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Harga.isEmpty
                                ? Colors.grey[600]
                                : Colors.green[900],
                            fontWeight: Harga.isEmpty
                                ? FontWeight.normal
                                : FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Maksud', style: TextStyle(color: Colors.black)),
                Container(
                  width: double.infinity,
                  height: 100,
                  padding: EdgeInsets.all(5),
                  color: Colors.grey[300],
                  child: TextFormField(
                    controller: _maksudController,
                    decoration: InputDecoration.collapsed(hintText: ''),
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Spacer(),
            Align(
              alignment: Alignment.bottomRight,
              child: ElevatedButton(
                onPressed: () {
                  print('=== TOMBOL SUBMIT DI-KLIK ===');
                  print('Permohonan: ${_tanggalPermohonanController.text}');
                  print('Tanggal Mulai: ${_tanggalMulaiController.text}');
                  print('Tanggal Akhir: ${_tanggalAkhirController.text}');
                  print('Tipe Organisasi: ${_tipeOrganisasiController.text}');
                  print('Transportasi: ${_transportasiController.text}');
                  print('Status: ${_statusController.text}');
                  print('Organisasi: ${_organisasiController.text}');
                  print('Berangkat: ${_berangkatController.text}');
                  print('Tujuan: ${_tujuanController.text}');
                  print('Maksud: ${_maksudController.text}');
                  print('kodeBerangkat: $kodeBerangkat');
                  print('kodeTujuan: $kodeTujuan');

                  bool isValid = _formKey.currentState!.validate();
                  print('Form validation result: $isValid');

                  if (isValid) {
                    print('✓ Validation PASS - calling submitForm()');
                    submitForm(context);
                  } else {
                    print('✗ Validation FAILED - ada field yang kosong!');
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            '⚠️ Mohon lengkapi semua field yang wajib diisi'),
                        backgroundColor: Colors.orange,
                        duration: Duration(seconds: 3),
                      ),
                    );
                  }
                },
                child: Text('Submit'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool searchPesawat(String kodeBerangkat, String kodeTujuan) {
    String namaKotaBerangkat = '';
    String namaKotaTujuan = '';

    print('=== DEBUG searchPesawat ===');
    print('kodeBerangkat: $kodeBerangkat');
    print('kodeTujuan: $kodeTujuan');

    // Get nama kota from kode provinsi
    for (var provinsi in provinsiList) {
      if (kodeBerangkat == provinsi.Kode) {
        namaKotaBerangkat = provinsi.NamaKota;
        print('Found Berangkat: ${provinsi.Nama} -> Kota: $namaKotaBerangkat');
      }
      if (kodeTujuan == provinsi.Kode) {
        namaKotaTujuan = provinsi.NamaKota;
        print('Found Tujuan: ${provinsi.Nama} -> Kota: $namaKotaTujuan');
      }
    }

    print('Searching route: $namaKotaBerangkat -> $namaKotaTujuan');
    print('Available pesawat routes:');
    for (var pesawat in pesawatList) {
      print('  ${pesawat.Asal} -> ${pesawat.Tujuan} (Rp ${pesawat.Harga})');
    }

    // Search in pesawat list
    for (var pesawat in pesawatList) {
      if (pesawat.Asal == namaKotaBerangkat &&
          pesawat.Tujuan == namaKotaTujuan) {
        print('✓ Route FOUND! Harga: ${pesawat.Harga}');
        setState(() {
          Harga = pesawat.Harga;
        });
        return true;
      }
    }

    print('✗ Route NOT FOUND');
    setState(() {
      Harga = '';
    });
    return false;
  }

  void updateHargaTiket() {
    // Update harga when both berangkat and tujuan are selected
    if (kodeBerangkat.isNotEmpty && kodeTujuan.isNotEmpty) {
      searchPesawat(kodeBerangkat, kodeTujuan);
    } else {
      setState(() {
        Harga = '';
      });
    }
  }

  void submitForm(BuildContext context) async {
    String input = DateTime.now().toIso8601String();
    String issu = DateFormat('yyyyMMdd')
        .format(DateTime.parse(input)); // Fixed: char(8) format
    String formattedDate =
        DateFormat('yyyy/MM/dd').format(DateTime.parse(input));
    final noSppd = '/SPPD/${formattedDate}';
    final tanggalDikeluarkan = issu;

    // Convert tanggal from yyyy-MM-dd to yyyyMMdd (char(8) format)
    final tanggalPermohonan = _tanggalPermohonanController.text.isNotEmpty
        ? DateFormat('yyyyMMdd').format(
            DateFormat('yyyy-MM-dd').parse(_tanggalPermohonanController.text))
        : '';
    final tanggalMulai = _tanggalMulaiController.text.isNotEmpty
        ? DateFormat('yyyyMMdd').format(
            DateFormat('yyyy-MM-dd').parse(_tanggalMulaiController.text))
        : '';
    final tanggalAkhir = _tanggalAkhirController.text.isNotEmpty
        ? DateFormat('yyyyMMdd').format(
            DateFormat('yyyy-MM-dd').parse(_tanggalAkhirController.text))
        : '';

    final tipeOrganisasi = _tipeOrganisasiController.text;
    final transportasi =
        convertTransportasiDisplayToPost(_transportasiController.text);
    final status = _statusController.text;
    final organisasi = _organisasiController.text;
    final berangkat = _berangkatController.text;
    final tujuan = _tujuanController.text;
    final maksud = _maksudController.text;

    print('=== SUBMIT FORM ===');
    print('Data yang akan dikirim:');
    print('noSppd: $noSppd');
    print('tanggalDikeluarkan: $tanggalDikeluarkan (char(8) format)');
    print('tanggalPermohonan: $tanggalPermohonan (char(8) format)');
    print('tanggalMulai: $tanggalMulai (char(8) format)');
    print('tanggalAkhir: $tanggalAkhir (char(8) format)');
    print('kodeBerangkat: $kodeBerangkat');
    print('kodeTujuan: $kodeTujuan');
    print('berangkat: $berangkat');
    print('tujuan: $tujuan');

    if (searchPesawat(kodeBerangkat, kodeTujuan)) {
      try {
        final response = await http.post(
          Uri.parse('http://${api}/add_sppd.php'),
          body: {
            'SPPD_DOC_NO': noSppd,
            'SPPD_ISSU_DT': tanggalDikeluarkan,
            'RQEST_DT': tanggalPermohonan,
            'SPPD_STR_DT': tanggalMulai,
            'SPPD_END_DT': tanggalAkhir,
            'ORG_CD': convertTransportasiDisplayToPost(tipeOrganisasi),
            'TRSPT_CD': transportasi,
            'STAT_CD': convertTransportasiDisplayToPost(status),
            'ORG_NM': convertTransportasiDisplayToPost(organisasi),
            'ORG_MGMT_NO': kodeBerangkat,
            'SPPD_ORG_MEMO': berangkat,
            'DEST_MGMT_NO': kodeTujuan,
            'SPPD_DEST_MEMO': tujuan,
            'PURPS_CNTT': maksud,
          },
        );

        print('=== RESPONSE ===');
        print('Status Code: ${response.statusCode}');
        print('Response Body: ${response.body}');

        if (response.statusCode == 200) {
          // Parse JSON response
          try {
            final jsonResponse = json.decode(response.body);

            if (jsonResponse['success'] == true) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('✓ Data berhasil disimpan'),
                  backgroundColor: Colors.green,
                ),
              );

              // Clear form fields after submission
              setState(() {
                _noSppdController.clear();
                _tanggalDikeluarkanController.clear();
                _tanggalPermohonanController.clear();
                _tanggalMulaiController.clear();
                _tanggalAkhirController.clear();
                _tipeOrganisasiController.clear();
                _transportasiController.clear();
                _statusController.clear();
                _organisasiController.clear();
                _berangkatController.clear();
                _tujuanController.clear();
                _maksudController.clear();
                kodeBerangkat = '';
                kodeTujuan = '';
                Harga = '';
              });

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SppdAdapter()),
              );
            } else {
              // Database error
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                      '✗ Error: ${jsonResponse['message'] ?? 'Gagal menyimpan data'}'),
                  backgroundColor: Colors.red,
                  duration: Duration(seconds: 5),
                ),
              );
            }
          } catch (e) {
            print('Error parsing JSON: $e');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('✗ Error: Invalid response from server'),
                backgroundColor: Colors.red,
              ),
            );
          }
        } else {
          // HTTP error
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('✗ HTTP Error ${response.statusCode}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } catch (e) {
        print('Error submitting form: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✗ Network error: $e'),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 5),
          ),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Perjalanan Tidak Ditemukan'),
        ),
      );
    }
  }
}
