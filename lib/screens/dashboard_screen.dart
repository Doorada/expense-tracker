import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/expense_provider.dart';
import '../widgets/summary_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final expenseProvider = context.watch<ExpenseProvider>();
    final categorySummary = expenseProvider.categorySummary;

    return SafeArea(
      child: RefreshIndicator(
        onRefresh: () async {},
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                Text(
                  'Dashboard',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'Logout',
                  onPressed: () => context.read<AppAuthProvider>().logout(),
                  icon: const Icon(Icons.logout),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SummaryCard(
              title: 'Total This Month',
              value: expenseProvider.monthTotal,
              icon: Icons.calendar_month,
            ),
            const SizedBox(height: 12),
            SummaryCard(
              title: 'Total Today',
              value: expenseProvider.todayTotal,
              icon: Icons.today,
            ),
            const SizedBox(height: 16),
            Text('Category Summary', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            if (categorySummary.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No expenses yet for this month.'),
                ),
              )
            else
              ...categorySummary.entries.map(
                (entry) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.pie_chart),
                    title: Text(entry.key),
                    trailing: Text('₹${entry.value.toStringAsFixed(2)}'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
