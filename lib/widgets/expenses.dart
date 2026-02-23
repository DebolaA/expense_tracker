import 'package:expense_tracker/widgets/chart/chart.dart';
import 'package:expense_tracker/widgets/expenses_list/expenses_list.dart';
import 'package:expense_tracker/widgets/new_expense.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/models/expense.dart';

class Expenses extends StatefulWidget {

  const Expenses({super.key}); 

  @override 
  State<Expenses> createState() { 
    return _ExpensesState(); 
  } 
}

class _ExpensesState extends State<Expenses> { 

  double get width => MediaQuery.of(context).size.width;
  double get height => MediaQuery.of(context).size.height;

  final List<Expense> _registeredExpenses = [
    Expense(
      title: 'Flutter Course',
      amount: 19.99,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      title: 'Cinema',
      amount: 15.00,
      date: DateTime.now(),
      category: Category.leisure,
    ),
    Expense(
      title: 'KFC',
      amount: 4.99,
      date: DateTime.now(),
      category: Category.food,
    ),
    Expense(
      title: 'Flight Tickets',
      amount: 150.00,
      date: DateTime.now(),
      category: Category.travel,
    ),
  ];

  void _openAddExpenseOverLay() {
    showModalBottomSheet(
      useSafeArea: true, //ensures that the content of the modal is displayed within the safe area of the device, avoiding notches, status bars, and other system UI elements.
      isScrollControlled: true, //for modal to take full height of the screen when keyboard is open
      context: context, 
      builder: (ctx) => NewExpense(onAddExpense: _addExpense),
    );
  }

  void _addExpense(Expense expense) { 
    setState(() {
      _registeredExpenses.add(expense);
    });
  }

  void _removeExpense(Expense expense) { 
    final expenseIndex = _registeredExpenses.indexOf(expense);
    setState(() {
      _registeredExpenses.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 3),
        content: const Text('Expense deleted.'),
        action: SnackBarAction(
          label: 'Undo', 
          onPressed: () {
            setState(() {
              _registeredExpenses.insert(expenseIndex, expense);
            });
          },
        ),
      ),
    );
  }

  @override Widget build(BuildContext context) { 
    Widget mainContent = const Center(
      child: Text('No expenses found. Start adding some!'),
    );
    if (_registeredExpenses.isNotEmpty) { 
      mainContent = ExpensesList(
        expenses: _registeredExpenses, 
        onRemoveExpense: _removeExpense,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        actions: [
          IconButton( 
            onPressed: _openAddExpenseOverLay, 
            icon: const Icon(Icons.add) 
          )
        ],
      ),
      body: width < 600 ? Column(
        children: [
          Chart(expenses: _registeredExpenses),
          Expanded( 
            child: mainContent, 
          ),
        ],
      ) 
      : 
      Row (children: [
        Expanded(child: Chart(expenses: _registeredExpenses)),
        Expanded( 
          child: mainContent, 
        ),
      ],
      )
    ); 
  }
}