import 'package:material_ui/material_ui.dart';

class Contact {
  final String name;
  final String phone;
  Contact(this.name, this.phone);
}

class CallPage extends StatelessWidget {
  CallPage({super.key});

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Call')),
      body: ListView.builder(
        padding: EdgeInsets.all(8),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final c = contacts[index];
          return Card(
            elevation: 3,
            margin: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            child: ListTile(
              leading: CircleAvatar(child: Text(c.name[0])),
              title: Text(c.name),
              subtitle: Text(c.phone),
              trailing: Icon(Icons.call),
            ),
          );
        },
      ),
    );
  }
}