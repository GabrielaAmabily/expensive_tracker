import 'package:uuid/uuid.dart';

const uuid = Uuid();

enum Categoria {comida, viagem, lazer, work }

class Expense {
  Expense({
    required this.titulo, 
    required this.quantia, 
    required this.data,
    required this.categoria,
    }): id = uuid.v4();

  final String id;
  final String titulo;
  final double quantia;
  final DateTime data;
  final Categoria categoria;
}
