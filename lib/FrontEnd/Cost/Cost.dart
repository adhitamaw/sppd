import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../../Backend/AlterFunction.dart';
import '../../Database/PostSppd.dart';
import '../TickerProvider/PengikutAdapter.dart';

class SppdCostDialog extends StatefulWidget {
  const SppdCostDialog({Key? key, required this.sppd}) : super(key: key);
  final Sppd sppd;

  @override
  _SppdCostDialogState createState() => _SppdCostDialogState();
}

class _SppdCostDialogState extends State<SppdCostDialog> {
  final TextEditingController _totalController = TextEditingController();
  final TextEditingController _qtyController = TextEditingController();
  final TextEditingController _namaController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  int _calculatedTotal = 0;

  void _updateCalculatedTotal() {
    setState(() {
      int qty = int.tryParse(_qtyController.text) ?? 0;
      int unitPrice = int.tryParse(_totalController.text) ?? 0;
      _calculatedTotal = qty * unitPrice;
    });
  }

  Future<void> _submitData() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('⚠ Mohon isi semua field yang diperlukan'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    try {
      // Parse and validate the input values
      int? qty = int.tryParse(_qtyController.text);
      int? total = int.tryParse(_totalController.text);
      String nama = _namaController.text;

      if (qty == null || total == null || nama.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('⚠ Data input tidak valid'),
            backgroundColor: Colors.orange,
          ),
        );
        return;
      }

      Map<String, String> data = {
        'SPPD_MST_SEQ': widget.sppd.index,
        'SPPD_FEE_AMT': (total * qty).toString(),
        'ITEM_QTY': qty.toString(),
        'SPPD_ITEM_NM': nama,
      };

      print('=== SUBMIT HARGA ===');
      print('SPPD_MST_SEQ: ${widget.sppd.index}');
      print('SPPD_ITEM_NM: $nama');
      print('ITEM_QTY: $qty');
      print('SPPD_FEE_AMT: ${total * qty}');

      // Define the URL for the POST request
      final String url = 'http://$api/add_harga.php';

      // Make the POST request
      final response = await http.post(
        Uri.parse(url),
        body: data,
      );

      print('=== RESPONSE ===');
      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        try {
          final jsonResponse = json.decode(response.body);

          if (jsonResponse['success'] == true) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('✓ Data harga berhasil ditambahkan'),
                backgroundColor: Colors.green,
              ),
            );

            // Navigate to refresh the page
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => PengikutAdapter(sppd: widget.sppd)),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('✗ Gagal menyimpan: ${jsonResponse['message']}'),
                backgroundColor: Colors.red,
              ),
            );
          }
        } catch (e) {
          print('Error parsing JSON: $e');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('✗ Error: Response tidak valid'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✗ Server error: ${response.statusCode}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      print('Error occurred: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✗ Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Biaya SPPD'),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Field 1: Nama Pengeluaran
              TextFormField(
                controller: _namaController,
                decoration: InputDecoration(
                  labelText: 'Nama Pengeluaran',
                  hintText: 'Contoh: Hotel, Transportasi, Makan',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.text,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Mohon isi nama pengeluaran';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              // Field 2: Harga Satuan
              TextFormField(
                controller: _totalController,
                decoration: InputDecoration(
                  labelText: 'Harga Satuan (Rp)',
                  hintText: 'Harga per item/hari',
                  border: OutlineInputBorder(),
                  prefixText: 'Rp ',
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) => _updateCalculatedTotal(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Mohon isi harga satuan';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Harus berupa angka';
                  }
                  if (int.tryParse(value)! <= 0) {
                    return 'Harga harus lebih dari 0';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),

              // Field 3: Jumlah/Quantity
              TextFormField(
                controller: _qtyController,
                decoration: InputDecoration(
                  labelText: 'Jumlah / Qty',
                  hintText: 'Contoh: 3 (hari/item)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) => _updateCalculatedTotal(),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Mohon isi jumlah';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Harus berupa angka';
                  }
                  if (int.tryParse(value)! <= 0) {
                    return 'Jumlah harus lebih dari 0';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),

              // Preview Total
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total Biaya:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Rp ${_calculatedTotal.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue.shade700,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Total = Harga Satuan × Jumlah',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text('Batal'),
        ),
        ElevatedButton(
          onPressed: () async {
            await _submitData();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
          ),
          child: Text('Simpan', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
