import 'package:material_ui/material_ui.dart';

// STATEFUL: remembers if the picture is zoomed and if the route is started
class RoutePage extends StatefulWidget {
  RoutePage({super.key});

  @override
  State<RoutePage> createState() => _RoutePageState();
}

class _RoutePageState extends State<RoutePage> {
  bool _zoomed = false;
  bool _started = false;

  void _toggleZoom() {
    setState(() {
      _zoomed = !_zoomed;
    });
  }

  void _toggleRoute() {
    setState(() {
      _started = !_started;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Route')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: _toggleZoom,
                child: Image.asset(
                  'images/route.jpg',
                  width: _zoomed ? 400 : 250,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 8),
              Text(
                _zoomed ? 'Tap the picture to make it small' : 'Tap the picture to zoom in',
                style: TextStyle(color: Colors.grey[600]),
              ),
              SizedBox(height: 16),
              Text(
                'Route to Oeschinen Lake',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                _started ? 'Navigating to Oeschinen Lake...' : 'Ready to go',
                style: TextStyle(
                  fontSize: 18,
                  color: _started ? Colors.green : Colors.grey,
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: _toggleRoute,
                icon: Icon(_started ? Icons.stop : Icons.near_me),
                label: Text(_started ? 'Stop route' : 'Start route'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}