// import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';

class NewExpense extends StatefulWidget {

  const NewExpense({super.key, required this.onAddExpense});

  final void Function(Expense expense) onAddExpense;

  @override
  State<NewExpense> createState() {
    return _NewExpenseState();
  }  
}

class _NewExpenseState extends State<NewExpense> {
  // var _enteredTitle = '';
  // void _saveTitleInput(String input) { 
  //   _enteredTitle = input;
  // }
  // OR
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime? _selectedDate;
  Category _selectedCategory = Category.food;

  void _presentDatePicker() async {
    final pickedDate = await showDatePicker(
      context: context, 
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)), 
      lastDate: DateTime.now().add( const Duration(days: 365))
    );
    setState(() {
      _selectedDate = pickedDate;
    });
  }

  void _submitExpenseData() { 
    final enteredAmount = double.tryParse(_amountController.text); 
    if (enteredAmount == null || enteredAmount <= 0 || _titleController.text.trim().isEmpty || _selectedDate == null) { 
      // Show an error message or handle invalid input 
      showDialog(context: context, builder: (ctx) => AlertDialog(
        title: Text('Invalid Input'),
        content: Text('Please enter a valid title, amount, and date.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
            },
            child: Text('OK'),
          )
        ],
      ));
      return;
    } 
    final newExpense = Expense( 
      title: _titleController.text, 
      amount: double.parse(_amountController.text), 
      date: _selectedDate!, 
      category: _selectedCategory, 
    ); // Add the new expense to the list or perform necessary actions 
    widget.onAddExpense(newExpense);
    Navigator.pop(context); // Close the modal after saving the expense
  }

  @override
  void dispose() {
    _titleController.dispose(); 
    _amountController.dispose();
    super.dispose(); 
  }
  
  @override 
  Widget build(BuildContext context) { 
    final keyboardInset = MediaQuery.of(context).viewInsets.bottom; //space taken by the keyboard when it is open
    return LayoutBuilder(builder: (ctx, constraints) { // LayoutBuilder gives us the constraints of the parent widget, 
    // which we can use to make responsive layouts
      final width = constraints.maxWidth;

      return SizedBox(
        height: double.infinity,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16.0, 48.0, 16.0, keyboardInset + 16.0),
            child: Column(
              children: [
                if (width > 600)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextField(
                          // onChanged: _saveTitleInput, OR
                          controller: _titleController,
                          maxLength: 50,
                          decoration: InputDecoration(
                            label: Text('Title'),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16,),
                      Expanded(
                        child: TextField( 
                          keyboardType: TextInputType.number, 
                          controller: _amountController,
                          decoration: InputDecoration( 
                            prefixText: '\$ ',
                            label: Text('Amount'), 
                          ), 
                        ),
                      ),
                    ],
                  )
                else
                  TextField(
                    // onChanged: _saveTitleInput, OR
                    controller: _titleController,
                    maxLength: 50,
                    decoration: InputDecoration(
                      label: Text('Title'),
                    ),
                  ),
                if (width > 600)
                  Row(
                    children: [
                      DropdownButton(
                        value: _selectedCategory,
                        items: Category.values.map((category) {
                          return DropdownMenuItem(
                            value: category,
                            child: Text(category.name.toUpperCase()),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedCategory = value!;
                          });
                        }
                      ),
                      SizedBox(width: 16,),
                      Expanded( 
                        flex: 4,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(_selectedDate == null ? 'No Date Chosen' : formatter.format(_selectedDate!).toString()),
                            IconButton(
                              onPressed: _presentDatePicker, 
                              icon: Icon(Icons.calendar_month)
                            ),
                          ]
                        ),
                      ) 
                    ],
                  )
                else
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: TextField( 
                          keyboardType: TextInputType.number, 
                          controller: _amountController,
                          decoration: InputDecoration( 
                            prefixText: '\$ ',
                            label: Text('Amount'), 
                          ), 
                        ),
                      ),
                      SizedBox(width: 16,),
                      Expanded( 
                        flex: 4,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(_selectedDate == null ? 'No Date Chosen' : formatter.format(_selectedDate!).toString()),
                            IconButton(
                              onPressed: _presentDatePicker, 
                              icon: Icon(Icons.calendar_month)
                            ),
                          ]
                        ),
                      ) 
                    ],
                  ), 
                SizedBox(height: 16,),        
                Row(
                  children: [
                    if (width < 600)
                      DropdownButton(
                        value: _selectedCategory,
                        items: Category.values.map((category) {
                          return DropdownMenuItem(
                            value: category,
                            child: Text(category.name.toUpperCase()),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedCategory = value!;
                          });
                        }
                      ),
                    if (width < 600)
                      Spacer(),
                    OutlinedButton(
                      onPressed: () { 
                        Navigator.pop(context);
                      },
                      child: Text('Cancel'), 
                    ), 
                    ElevatedButton(
                      onPressed: () {
                        _submitExpenseData();
                      }, 
                      child: Text('Save Expense'), 
                    )
                  ],
                ),       
              ],
            ),
          ),
        ),
      ); 
    });
  }
}