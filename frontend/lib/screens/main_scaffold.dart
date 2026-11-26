// lib/screens/main_scaffold.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_profile_provider.dart';
import '../providers/daily_summary_provider.dart';
import '../providers/journal_provider.dart';
import '../providers/goal_provider.dart';
import '../providers/dashboard_provider.dart';
import '../providers/food_timeline_provider.dart';
import '../providers/refresh_provider.dart'; 
import '../core/widgets/dot_grid_background.dart';
import '../core/widgets/floating_neo_nav_bar.dart';
import 'home_screen.dart';
import 'chats_screen.dart';
import 'journal_list_screen.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  late final List<Widget> _widgetOptions;

  void _onItemTapped(int index) {
    if (_selectedIndex == index) return;

    final journalProvider = Provider.of<JournalProvider>(context, listen: false);

    // Navigating away from Journal tab (index 2)
    if (_selectedIndex == 2) {
      journalProvider.disconnect();
    }

    // Navigating to Journal tab (index 2)
    if (index == 2) {
      journalProvider.connect();
    }

    setState(() {
      _selectedIndex = index;
    });
  }

  Future<void> _refreshAllData() async {
    await Future.wait([
      context.read<UserProfileProvider>().fetchUserProfile(),
      context.read<DailySummaryProvider>().fetchLatestSummary(),
      context.read<JournalProvider>().fetchInitialTimeline(),
      context.read<GoalProvider>().fetchGoals(),
      context.read<DashboardProvider>().fetchDashboardData(),
      context.read<FoodTimelineProvider>().fetchTodaysFoodLog(),
    ]);
  }

  @override
  void dispose() {
    Provider.of<JournalProvider>(context, listen: false).disconnect();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    _widgetOptions = <Widget>[
      HomeScreen(
        onRefresh: _refreshAllData,
        onOpenJournal: () => _onItemTapped(2),
      ),
      ChatsScreen(onRefresh: _refreshAllData), 
      const JournalScreen(),
    ];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RefreshProvider>().setRefreshFunction(_refreshAllData);
      _refreshAllData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          DotGridBackground(
            child: SizedBox.expand(
              child: _widgetOptions.elementAt(_selectedIndex),
            ),
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).padding.bottom + 14,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: FloatingNeoNavBar(
                currentIndex: _selectedIndex,
                onTap: _onItemTapped,
              ),
            ),
          ),
        ],
      ),
    );
  }
}