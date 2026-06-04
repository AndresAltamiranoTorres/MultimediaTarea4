import 'dart:convert';

class ScanModel {
  int? id;
  String? tipo;
  String valor;

  ScanModel({
    this.id,
    this.tipo,
    required this.valor,
  }) {
    //Verifica si es de un tipo Geo(maps) o https(direccion)
    if (valor.contains('http')) {
      tipo = 'http';
    } else {
      tipo = 'geo';
    }
  }


  // Pasa de un String (JSON) a un objeto ScanModel
  factory ScanModel.fromJson(String str) => ScanModel.fromMap(json.decode(str));

  // Pasa de un objeto ScanModel a un String (JSON)
  String toJson() => json.encode(toMap());

  // Crea un ScanModel a partir de un Mapa
  factory ScanModel.fromMap(Map<String, dynamic> json) => ScanModel(
        id: json["id"],
        tipo: json["tipo"],
        valor: json["valor"],
      );

  // Convierte el ScanModel en un Mapa
  Map<String, dynamic> toMap() => {
        "id": id,
        "tipo": tipo,
        "valor": valor,
      };
}