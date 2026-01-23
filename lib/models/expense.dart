import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Expense {
  Expense({
  required this.titulo, 
  required this.quantia, 
  required this.data,
  }) : id = uuid.v4();

  final String id;
  final String titulo;
  final double quantia;
  final DateTime data;
}
