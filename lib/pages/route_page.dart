import 'package:material_ui/material_ui.dart';

class RoutePage extends StatelessWidget {
  RoutePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Route')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'images/route.jpg',
              width: 320,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 16),
            Text('Route to Oeschinen Lake'),
          ],
        ),
      ),
    );
  }
}