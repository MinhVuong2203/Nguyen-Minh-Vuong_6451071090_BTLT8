import 'package:flutter/material.dart';
import 'package:nguyen_minh_vuong_storage/controller/category_controller.dart';
import '../../controller/expense_controller.dart';
import '../../data/models/category.dart';
import '../../data/models/expense.dart';

class ExpenseFormScreen extends StatefulWidget {
  final Expense? expense;

  ExpenseFormScreen({this.expense});

  @override
  State<ExpenseFormScreen> createState() => _ExpenseFormScreenState();
}

class _ExpenseFormScreenState extends State<ExpenseFormScreen> {
  final controller = ExpenseController();
  final categoryController = CategoryController();

  final amountController = TextEditingController();
  final noteController = TextEditingController();

  List<Category> categories = [];
  int? selectedCategoryId;

  @override
  void initState() {
    super.initState();
    loadCategories();

    if (widget.expense != null) {
      amountController.text = widget.expense!.amount.toString();
      noteController.text = widget.expense!.note;
      selectedCategoryId = widget.expense!.categoryId;
    }
  }

  Future<void> loadCategories() async {
    categories = await categoryController.getCategories();
    setState(() {});
  }

  void save() async {
    if (selectedCategoryId == null) return;

    final e = Expense(
      id: widget.expense?.id,
      amount: double.parse(amountController.text),
      note: noteController.text,
      categoryId: selectedCategoryId!,
    );

    if (widget.expense == null) {
      await controller.add(e);
    } else {
      await controller.update(e);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Thêm chi tiêu')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Số tiền'),
            ),
            TextField(
              controller: noteController,
              decoration: InputDecoration(labelText: 'Ghi chú'),
            ),
            DropdownButtonFormField<int>(
              value: selectedCategoryId,
              hint: Text('Chọn category'),
              items: categories.map((c) {
                return DropdownMenuItem(
                  value: c.id,
                  child: Text(c.name),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategoryId = value;
                });
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: save,
              child: Text('Save'),
            )
          ],
        ),
      ),
    );
  }
}
