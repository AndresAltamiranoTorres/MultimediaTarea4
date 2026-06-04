import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:qr_scan/models/scan_model.dart';

Future<void> launchURL(BuildContext context, ScanModel scan) async {
  
  final urlString = scan.valor;
  
  if (scan.tipo == 'http') {
    final Uri url = Uri.parse(urlString);

    try {
      // Se usara LaunchMode para que la pantalla no se quede en blanco/colgada.
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (e) {
      // Para que la aplicacion no se detenga al fallar.
      debugPrint('Error al abrir la URL: $e');
    }

  } else {
    Navigator.pushNamed(context, 'mapa', arguments: scan);
  }
}