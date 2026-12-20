import 'package:material_ui/material_ui.dart';

class Contact {
  final String name;
  final String phone;
  Contact(this.name, this.phone);
}

// STATEFUL: remembers which contacts are favourites
class CallPage extends StatefulWidget {
  CallPage({super.key});

  @override
  State<CallPage> createState() => _CallPageState();
}

class _CallPageState extends State<CallPage> {
  final List<Contact> contacts = [
    Contact('Camp Reception', '+41 33 675 11 11'),
    Contact('Gondola Station', '+41 33 675 21 21'),
    Contact('Kandersteg Tourist Office', '+41 33 675 80 80'),
    Contact('Mountain Rescue', '+41 33 675 00 00'),
    Contact('Lakeside Restaurant', '+41 33 675 33 33'),
    Contact('Taxi Kandersteg', '+41 33 675 44 44'),
    Contact('Hotel Oeschinensee', '+41 33 675 55 55'),
    Contact('Toboggan Run Office', '+41 33 675 66 66'),
    Contact('Weather Information', '+41 33 675 77 77'),
    Contact('Train Station', '+41 33 675 88 88'),
  ];

  // positions of the contacts marked as favourite
  final Set<int> favorites = {};

  void _toggleFavorite(int index) {
    setState(() {
      if (favorites.contains(index)) {
        favorites.remove(index);
      } else {
        favorites.add(index);
      }
    });
  }

  // Shows a big "Calling..." screen
  void _call(Contact c) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 60,
                  child: Text(
                    c.name[0],
                    style: TextStyle(fontSize: 56),
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  c.name,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(c.phone, style: TextStyle(fontSize: 18)),
                SizedBox(height: 16),
                Text(
                  'Calling...',
                  style: TextStyle(fontSize: 22, color: Colors.green),
                ),
                SizedBox(height: 32),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(dialogContext),
                  icon: Icon(Icons.call_end),
                  label: Text('End call'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Call (${favorites.length} favourites)'),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(8),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final c = contacts[index];
          final bool isFav = favorites.contains(index);
          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            child: ListTile(
              leading: CircleAvatar(child: Text(c.name[0])),
              title: Text(c.name),
              subtitle: Text(c.phone),
              onTap: () => _call(c),
              trailing: IconButton(
                icon: Icon(isFav ? Icons.favorite : Icons.favorite_border),
                color: Colors.red,
                onPressed: () => _toggleFavorite(index),
              ),
            ),
          );
        },
      ),
    );
  }
}