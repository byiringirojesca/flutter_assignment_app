import 'package:material_ui/material_ui.dart';

class SharePage extends StatelessWidget {
  SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Share')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'images/share.jpg',
              width: 320,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 16),
            Text('Share this beautiful place'),
          ],
        ),
      ),
    );
  }
}