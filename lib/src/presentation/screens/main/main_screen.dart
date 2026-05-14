import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mofa/generated/l10n.dart';
import 'package:mofa/src/config/theme/color_schemes.dart';
import 'package:mofa/src/core/base/widget/base_stateful_widget.dart';
import 'package:mofa/src/core/resources/image_paths.dart';
import 'package:mofa/src/presentation/screens/home/home_screen.dart';
import 'package:mofa/src/presentation/screens/more/more_screen.dart';
import 'package:mofa/src/presentation/screens/pointers_tool/pointers_tool_screen.dart';
import 'package:mofa/src/presentation/screens/project/project_screen.dart';
import 'package:mofa/src/presentation/screens/tasks/tasks_screen.dart';

class MainScreen extends BaseStatefulWidget {
  const MainScreen({super.key});

  @override
  BaseState<MainScreen> baseCreateState() => _MainScreenState();
}

class _MainScreenState extends BaseState<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _widgetOptions = [
    const HomeScreen(),
    const ProjectsScreen(),
    const TasksScreen(),
    const PointersToolScreen(),
    const MoreScreen(),
  ];

  @override
  Widget baseBuild(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: _widgetOptions,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        selectedItemColor: ColorSchemes.primary,
        unselectedItemColor: ColorSchemes.gray,
        onTap: _onItemTapped,
        items: [
          _buildNavItem(ImagePaths.homeHouse, S.of(context).home),
          _buildNavItem(ImagePaths.project, S.of(context).projects),
          _buildNavItem(ImagePaths.task, S.of(context).tasks),
          _buildNavItem(ImagePaths.pointer, S.of(context).pointers),
          _buildNavItem(ImagePaths.more, S.of(context).more),
        ],
      ),
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  BottomNavigationBarItem _buildNavItem(String asset, String label) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        asset,
        width: 24,
        height: 24,
        color: ColorSchemes.gray,
      ),
      activeIcon: SvgPicture.asset(
        asset,
        width: 24,
        height: 24,
        color: ColorSchemes.primary,
      ),
      label: label,
    );
  }
}
