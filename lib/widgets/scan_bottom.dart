import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobile_scanner/mobile_scanner.dart'; 
import 'package:qr_scan/providers/scan_list_provider.dart';

class ScanButton extends StatelessWidget {
  const ScanButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 0,
      child: const Icon(Icons.filter_center_focus),
      onPressed: () {
        
        final cameraController = MobileScannerController(
          detectionSpeed: DetectionSpeed.normal,
          facing: CameraFacing.back,
        );

        showModalBottomSheet(
          context: context,
          builder: (context) => MobileScanner(
            controller: cameraController,
            onDetect: (capture) {
              final List<Barcode> barcodes = capture.barcodes;
              for (final barcode in barcodes) {
                final String? code = barcode.rawValue;
                if (code != null) {
                  
                  // Guardamos el dato
                  final scanListProvider = Provider.of<ScanListProvider>(context, listen: false);
                  scanListProvider.nuevoScan(code);
                  
                  //Apagagar
                  cameraController.stop();
                  
                  // Cerramos la ventana
                  Navigator.pop(context);
                  break;
                }
              }
            },
          ),
        ).then((_) {
          // Si cerramos la ventana sin escanear nada,la camara se quitarara de memoria.
          cameraController.dispose();
        });
      },
    );
  }
}