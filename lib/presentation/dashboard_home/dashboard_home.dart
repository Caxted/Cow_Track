import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/farm_header_widget.dart';
import './widgets/milk_trend_chart_widget.dart';
import './widgets/quick_actions_widget.dart';
import './widgets/recent_alerts_widget.dart';
import './widgets/recent_transactions_widget.dart';
import './widgets/summary_statistics_widget.dart';
import './widgets/weather_widget.dart';

class DashboardHome extends StatefulWidget {
  const DashboardHome({super.key});

  @override
  State<DashboardHome> createState() => _DashboardHomeState();
}

class _DashboardHomeState extends State<DashboardHome> {
  bool _isRefreshing = false;

  // Mock data for dashboard
  final List<Map<String, dynamic>> _milkProductionData = [
    {
      "date": DateTime.now().subtract(Duration(days: 6)),
      "production": 85.5,
    },
    {
      "date": DateTime.now().subtract(Duration(days: 5)),
      "production": 92.3,
    },
    {
      "date": DateTime.now().subtract(Duration(days: 4)),
      "production": 78.8,
    },
    {
      "date": DateTime.now().subtract(Duration(days: 3)),
      "production": 95.2,
    },
    {
      "date": DateTime.now().subtract(Duration(days: 2)),
      "production": 88.7,
    },
    {
      "date": DateTime.now().subtract(Duration(days: 1)),
      "production": 91.4,
    },
    {
      "date": DateTime.now(),
      "production": 87.9,
    },
  ];

  final List<Map<String, dynamic>> _alertsData = [
    {
      "id": 1,
      "type": "vaccination",
      "title": "Cow #B-001 Vaccination Due",
      "description": "Annual FMD vaccination required for Bella",
      "priority": "high",
      "dueDate": DateTime.now().add(Duration(days: 1)),
    },
    {
      "id": 2,
      "type": "treatment",
      "title": "Cow #H-003 Treatment Follow-up",
      "description": "Check healing progress on hoof treatment",
      "priority": "medium",
      "dueDate": DateTime.now().add(Duration(days: 3)),
    },
    {
      "id": 3,
      "type": "checkup",
      "title": "Monthly Health Checkup",
      "description": "Routine health assessment for 5 cattle",
      "priority": "low",
      "dueDate": DateTime.now().add(Duration(days: 7)),
    },
    {
      "id": 4,
      "type": "breeding",
      "title": "Cow #D-002 Breeding Schedule",
      "description": "Optimal breeding window for Daisy",
      "priority": "medium",
      "dueDate": DateTime.now().add(Duration(days: 2)),
    },
  ];

  final Map<String, dynamic> _weatherData = {
    "temperature": 24.5,
    "condition": "Partly Cloudy",
    "humidity": 68,
    "windSpeed": 12.3,
  };

  final List<Map<String, dynamic>> _transactionsData = [
    {
      "type": "income",
      "amount": 245.50,
      "category": "Milk Sales",
      "description": "Daily milk delivery to Green Valley Dairy",
      "date": DateTime.now(),
    },
    {
      "type": "expense",
      "amount": 85.00,
      "category": "Feed",
      "description": "Premium cattle feed - 50kg bags",
      "date": DateTime.now().subtract(Duration(days: 1)),
    },
    {
      "type": "income",
      "amount": 1200.00,
      "category": "Cattle Sales",
      "description": "Sale of bull #M-005 to Johnson Farm",
      "date": DateTime.now().subtract(Duration(days: 2)),
    },
    {
      "type": "expense",
      "amount": 150.00,
      "category": "Veterinary",
      "description": "Dr. Smith - Routine vaccinations",
      "date": DateTime.now().subtract(Duration(days: 3)),
    },
    {
      "type": "expense",
      "amount": 320.00,
      "category": "Equipment",
      "description": "New milking equipment maintenance",
      "date": DateTime.now().subtract(Duration(days: 4)),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: AppTheme.lightTheme.colorScheme.primary,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: FarmHeaderWidget(
                farmName: 'Green Valley Farm',
                notificationCount: _alertsData.length,
                onNotificationTap: _handleNotificationTap,
              ),
            ),
            SliverToBoxAdapter(
              child: SummaryStatisticsWidget(
                totalCattle: 24,
                todayMilkProduction:
                    _milkProductionData.last["production"] as double,
                dailyIncome: _calculateDailyIncome(),
              ),
            ),
            SliverToBoxAdapter(
              child: MilkTrendChartWidget(
                milkData: _milkProductionData,
                onTap: _handleMilkTrendTap,
              ),
            ),
            SliverToBoxAdapter(
              child: RecentAlertsWidget(
                alerts: _alertsData,
                onAlertComplete: _handleAlertComplete,
              ),
            ),
            SliverToBoxAdapter(
              child: QuickActionsWidget(
                onAddCow: _handleAddCow,
                onLogMilk: _handleLogMilk,
                onRecordSale: _handleRecordSale,
              ),
            ),
            SliverToBoxAdapter(
              child: WeatherWidget(
                weatherData: _weatherData,
              ),
            ),
            SliverToBoxAdapter(
              child: RecentTransactionsWidget(
                transactions: _transactionsData,
                onViewAll: _handleViewAllTransactions,
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(height: 10.h), // Bottom padding for navigation
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentIndex: 0, // Dashboard is at index 0
        onTap: _handleBottomNavTap,
      ),
    );
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate data refresh
    await Future.delayed(Duration(seconds: 2));

    setState(() {
      _isRefreshing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Dashboard data refreshed'),
        backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
      ),
    );
  }

  void _handleNotificationTap() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Notifications',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 2.h),
            Text(
              'You have ${_alertsData.length} pending reminders',
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
            SizedBox(height: 3.h),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // Navigate to full notifications screen
              },
              child: Text('View All Notifications'),
            ),
          ],
        ),
      ),
    );
  }

  void _handleMilkTrendTap() {
    Navigator.pushNamed(context, '/milk-production-logging');
  }

  void _handleAlertComplete(int alertId) {
    setState(() {
      _alertsData.removeWhere((alert) => alert["id"] == alertId);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Reminder marked as complete'),
        backgroundColor: AppTheme.lightTheme.colorScheme.tertiary,
      ),
    );
  }

  void _handleAddCow() {
    Navigator.pushNamed(context, '/cattle-list');
  }

  void _handleLogMilk() {
    Navigator.pushNamed(context, '/milk-production-logging');
  }

  void _handleRecordSale() {
    Navigator.pushNamed(context, '/sales-transaction-entry');
  }

  void _handleViewAllTransactions() {
    Navigator.pushNamed(context, '/sales-transaction-entry');
  }

  void _handleBottomNavTap(int index) {
    switch (index) {
      case 0:
        // Already on dashboard
        break;
      case 1:
        Navigator.pushNamed(context, '/cattle-list');
        break;
      case 2:
        Navigator.pushNamed(context, '/milk-production-logging');
        break;
      case 3:
        Navigator.pushNamed(context, '/sales-transaction-entry');
        break;
    }
  }

  double _calculateDailyIncome() {
    final today = DateTime.now();
    final todayTransactions = _transactionsData.where((transaction) {
      final transactionDate = transaction["date"] as DateTime;
      return transactionDate.day == today.day &&
          transactionDate.month == today.month &&
          transactionDate.year == today.year;
    });

    double income = 0.0;
    for (final transaction in todayTransactions) {
      if (transaction["type"] == "income") {
        income += transaction["amount"] as double;
      }
    }

    return income;
  }
}
