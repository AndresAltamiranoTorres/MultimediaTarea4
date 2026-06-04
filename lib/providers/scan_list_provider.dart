import 'package:flutter/material.dart';
import 'package:qr_scan/providers/db_provider.dart';

class ScanListProvider extends ChangeNotifier {
  List<ScanModel> scans = [];
  String tipoSeleccionado = 'http';

  // Insertamos un nuevo Scan
  Future<ScanModel> nuevoScan(String valor) async {
    final nuevoScan = ScanModel(valor: valor);
    
    // Guardamos en la base de datos
    final id = await DBProvider.db.nuevoScan(nuevoScan);
    nuevoScan.id = id;

    tipoSeleccionado = nuevoScan.tipo ?? 'geo';
    scans.add(nuevoScan);
    notifyListeners();
    
    return nuevoScan;
  }

  // Carga todos los scans de la base de datos
  cargarScans() async {
    final scans = await DBProvider.db.getTodosLosScans();
    this.scans = [...scans];
    notifyListeners();
  }

  //Cargar scans filtrando por tipo
  cargarScansPorTipo(String tipo) async {
    final scans = await DBProvider.db.getTodosLosScans();
    // Filtramos usando la variable 'tipo'
    this.scans = scans.where((s) => s.tipo == tipo).toList();
    tipoSeleccionado = tipo;
    notifyListeners();
  }

  //Borrar todo (vaciando la tabla y la lista)
  borrarTodos() async {
    await DBProvider.db.deleteAllScans();
    scans = [];
    notifyListeners();
  }

  //Borrar por Id solo un registro.
  borrarPorId(int id) async {
    await DBProvider.db.deleteScan(id);
    scans.removeWhere((scan) => scan.id == id);
    notifyListeners();
  }
}