import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expense_list/expenses_list.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});
  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {
  //criando um lista de despesas
  final List<Expense> _registeredExpenses = [
    Expense(
      titulo: 'almoco', 
      quantia: 19.99, 
      data: DateTime.now(), 
      categoria: Categoria.comida,
      ),
      Expense(
      titulo: 'curso ingles', 
      quantia: 125, 
      data: DateTime.now(), 
      categoria: Categoria.work,
      ),
      Expense(
      titulo: 'cinema', 
      quantia: 11.99, 
      data: DateTime.now(), 
      categoria: Categoria.lazer,
      )
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Text('graficos'), 
          Expanded(
            child:ExpensesList(expenses: _registeredExpenses),
          ),
        ]
      ),
    );
  }
}
