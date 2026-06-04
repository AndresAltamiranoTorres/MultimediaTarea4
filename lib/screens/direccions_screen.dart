import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_scan/providers/scan_list_provider.dart';
import 'package:qr_scan/utils/utils.dart'; 

class DireccionsScreen extends StatelessWidget {
  const DireccionsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final scanListProvider = Provider.of<ScanListProvider>(context);
    final scans = scanListProvider.scans.where((s) => s.tipo == 'http').toList();

    return ListView.builder(
      itemCount: scans.length,
      itemBuilder: (_, i) => ListTile(
        leading: Icon(Icons.compass_calibration, color: Theme.of(context).primaryColor),
        title: Text(scans[i].valor),
        subtitle: Text('ID: ${scans[i].id ?? i}'),
        trailing: const Icon(Icons.keyboard_arrow_right, color: Colors.grey),
        onTap: () => launchURL(context, scans[i]), 
      ),
    );
  }
}