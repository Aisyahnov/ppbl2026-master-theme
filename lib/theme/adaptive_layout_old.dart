import 'package:flutter/material.dart';
import 'package:sidebarx/sidebarx.dart';
import 'package:ppbl2026/navigation/SecondScreen.dart';
import 'package:ppbl2026/navigation/ThirdScreen.dart';

class AdaptiveLayout extends StatefulWidget {
  const AdaptiveLayout({super.key});

  @override
  State<AdaptiveLayout> createState() => _AdaptiveLayoutState();
}

class _AdaptiveLayoutState extends State<AdaptiveLayout> {
  int _selectedIndex = 0;

  late SidebarXController _sidebarController;

  @override
  void initState() {
    super.initState();
    _sidebarController = SidebarXController(selectedIndex: 0, extended: true);
    _sidebarController.addListener(_onSidebarItemSelected);
  }

  @override
  void dispose() {
    _sidebarController.removeListener(_onSidebarItemSelected);
    _sidebarController.dispose();
    super.dispose();
  }

  void _onSidebarItemSelected() {
    setState(() {
      _selectedIndex = _sidebarController.selectedIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth > 600) {
            // Tablet Layout
            return _buildTabletLayout();
          } else {
            // Mobile Layout
            return _buildMobileLayout();
          }
        },
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Scaffold(
      body: _getScreen(_selectedIndex),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const <Widget>[
          NavigationDestination(
            selectedIcon: Icon(Icons.home),
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.image),
            icon: Icon(Icons.image_outlined),
            label: 'Photos',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.settings),
            icon: Icon(Icons.settings_outlined),
            label: 'Theme',
          ),
        ],
      ),
    );
  }

  Widget _buildTabletLayout() {
    return Row(
      children: [
        SidebarX(
          controller: _sidebarController,
          theme: SidebarXTheme(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blueGrey,
              borderRadius: BorderRadius.circular(20),
            ),
            hoverColor: Colors.blue[700],
            textStyle: const TextStyle(color: Colors.white),
            selectedTextStyle: const TextStyle(color: Colors.white),
            itemTextPadding: const EdgeInsets.only(left: 30),
            selectedItemTextPadding: const EdgeInsets.only(left: 30),
            itemDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.blueGrey),
            ),
            selectedItemDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.red,
                width: 2,
              ),
              gradient: LinearGradient(
                colors: [
                  Colors.blue.withValues(alpha: 0.3),
                  Colors.blue.withValues(alpha: 0.1),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.28),
                  blurRadius: 30,
                )
              ],
            ),
            iconTheme: const IconThemeData(
              color: Colors.white,
              size: 20,
            ),
            selectedIconTheme: const IconThemeData(
              color: Colors.red,
              size: 20,
            ),
          ),
          items: [
            SidebarXItem(icon: Icons.home, label: 'Home'),
            SidebarXItem(icon: Icons.image, label: 'Photos'),
            SidebarXItem(icon: Icons.settings, label: 'Theme'),
          ],
        ),
        Expanded(
          child: _getTabletScreen(_selectedIndex),
        ),
      ],
    );
  }

  Widget _getScreen(int index) {
    switch (index) {
      case 0:
        return _buildHomeScreen();
      case 1:
        return const SecondScreen();
      case 2:
        return const ThirdScreen();
      default:
        return _buildHomeScreen();
    }
  }

  Widget _getTabletScreen(int index) {
    switch (index) {
      case 0:
        return Scaffold(
          appBar: AppBar(
            title: const Text('Home'),
          ),
          body: _buildHomeTablet(),
        );
      case 1:
        return Scaffold(
          appBar: AppBar(
            title: const Text('Photo Gallery'),
          ),
          body: _buildPhotoGridTablet(),
        );
      case 2:
        return const ThirdScreen();
      default:
        return Scaffold(
          appBar: AppBar(
            title: const Text('Home'),
          ),
          body: _buildHomeTablet(),
        );
    }
  }

  Widget _buildHomeScreen() {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.home,
              size: 100,
              color: Colors.blue[400],
            ),
            const SizedBox(height: 24),
            Text(
              'Welcome to Home Screen',
              style: Theme.of(context).textTheme.displayLarge,
            ),
            const SizedBox(height: 16),
            Text(
              'Swipe or tap to navigate between screens',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeTablet() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.home,
            size: 100,
            color: Colors.blue[400],
          ),
          const SizedBox(height: 24),
          Text(
            'Welcome to Home Screen',
            style: Theme.of(context).textTheme.displayLarge,
          ),
          const SizedBox(height: 16),
          Text(
            'Use the sidebar to navigate',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoGridTablet() {
    return OrientationBuilder(
      builder: (context, orientation) {
        int crossAxisCount =
            orientation == Orientation.portrait ? 2 : 5;
        
        return GridView.builder(
          padding: const EdgeInsets.all(16.0),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 12.0,
            mainAxisSpacing: 12.0,
          ),
          itemCount: 1000,
          itemBuilder: (context, index) {
            return Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Image.network(
                      'https://picsum.photos/id/${index + 1}/400/300',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.image_not_supported),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "Photo ${index + 1}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}


