import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/expense.dart';
import '../services/firebase_expense_service.dart';

class ExpenseProvider extends ChangeNotifier {
  ExpenseProvider({FirebaseExpenseService? expenseService})
      : _expenseService = expenseService ?? FirebaseExpenseService();

  final FirebaseExpenseService _expenseService;

  String? _userId;
  bool _isLoading = false;
  String? _errorMessage;
  List<Expense> _expenses = <Expense>[];
  StreamSubscription<List<Expense>>? _expensesSub;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<Expense> get expenses => _expenses;

  void bindAuth(String? userId) {
    if (_userId == userId) {
      return;
    }

    _userId = userId;
    _expensesSub?.cancel();

    if (_userId == null) {
      _expenses = <Expense>[];
      notifyListeners();
      return;
    }

    _setLoading(true);
    _expensesSub = _expenseService.getUserExpenses(_userId!).listen(
      (expenses) {
        _expenses = expenses;
        _errorMessage = null;
        _setLoading(false);
      },
      onError: (_) {
        _errorMessage = 'Failed to load expenses.';
        _setLoading(false);
      },
    );
  }

  Future<void> addExpense({
    required double amount,
    required String category,
    required String note,
    required DateTime date,
  }) async {
    if (_userId == null) {
      _errorMessage = 'You must be logged in.';
      notifyListeners();
      return;
    }

    try {
      _setLoading(true);
      _errorMessage = null;
      await _expenseService.addExpense(
        Expense(
          id: '',
          userId: _userId!,
          amount: amount,
          category: category,
          note: note,
          date: date,
        ),
      );
    } catch (_) {
      _errorMessage = 'Failed to add expense.';
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateExpense(Expense expense) async {
    try {
      _setLoading(true);
      _errorMessage = null;
      await _expenseService.updateExpense(expense);
    } catch (_) {
      _errorMessage = 'Failed to update expense.';
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteExpense(String expenseId) async {
    try {
      _setLoading(true);
      _errorMessage = null;
      await _expenseService.deleteExpense(expenseId);
    } catch (_) {
      _errorMessage = 'Failed to delete expense.';
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  double get todayTotal {
    final now = DateTime.now();
    return _expenses
        .where((expense) =>
            expense.date.year == now.year &&
            expense.date.month == now.month &&
            expense.date.day == now.day)
        .fold(0.0, (sum, expense) => sum + expense.amount);
  }

  double get monthTotal {
    final now = DateTime.now();
    return _expenses
        .where((expense) =>
            expense.date.year == now.year && expense.date.month == now.month)
        .fold(0.0, (sum, expense) => sum + expense.amount);
  }

  Map<String, double> get categorySummary {
    final now = DateTime.now();
    final summary = <String, double>{};
    for (final expense in _expenses.where((expense) =>
        expense.date.year == now.year && expense.date.month == now.month)) {
      summary.update(
        expense.category,
        (value) => value + expense.amount,
        ifAbsent: () => expense.amount,
      );
    }
    return summary;
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    _expensesSub?.cancel();
    super.dispose();
  }
}
