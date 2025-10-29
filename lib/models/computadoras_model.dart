class ComputadoraModel {
  final int id;
  final String tipo;
  final String marca;
  final String cpu;
  final String ram;
  final String hdd;

  ComputadoraModel({
    this.id = -1,
    required this.tipo,
    required this.marca,
    required this.cpu,
    required this.ram,
    required this.hdd,
  });

  ComputadoraModel copyWith({
    int? id,
    String? tipo,
    String? marca,
    String? cpu,
    String? ram,
    String? hdd,
  }) {
    return ComputadoraModel(
      id: id ?? this.id,
      tipo: tipo ?? this.tipo,
      marca: marca ?? this.marca,
      cpu: cpu ?? this.cpu,
      ram: ram ?? this.ram,
      hdd: hdd ?? this.hdd,
    );
  }

  factory ComputadoraModel.fromMap(Map<String, dynamic> map) {
    return ComputadoraModel(
      id: map['id'],
      tipo: map['tipo'],
      marca: map['marca'],
      cpu: map['cpu'],
      ram: map['ram'],
      hdd: map['hdd'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'tipo': tipo,
      'marca': marca,
      'cpu': cpu,
      'ram': ram,
      'hdd': hdd,
    };
  }
}
