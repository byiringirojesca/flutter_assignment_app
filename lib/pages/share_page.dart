import 'package:material_ui/material_ui.dart';

// STATEFUL: remembers the like, and which people are selected
class SharePage extends StatefulWidget {
  SharePage({super.key});

  @override
  State<SharePage> createState() => _SharePageState();
}

class _SharePageState extends State<SharePage> {
  bool _liked = false;
  int _likeCount = 0;

  final List<String> people = [
    'Jesca',
    'Alice',
    'Eric',
    'Grace',
    'Patrick',
    'Diane',
    'Samuel',
    'Aline',
  ];

  void _toggleLike() {
    setState(() {
      if (_liked) {
        _likeCount -= 1;
        _liked = false;
      } else {
        _likeCount += 1;
        _liked = true;
      }
    });
  }

  // Opens the list of people when Share is pressed
  void _openPeopleList() {
    final Set<int> selected = {};

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        // StatefulBuilder lets the checkboxes update inside the popup
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.75,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Share with',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Divider(height: 1),
                  Flexible(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: people.length,
                      itemBuilder: (context, i) {
                        return CheckboxListTile(
                          value: selected.contains(i),
                          onChanged: (value) {
                            setSheetState(() {
                              if (value == true) {
                                selected.add(i);
                              } else {
                                selected.remove(i);
                              }
                            });
                          },
                          secondary: CircleAvatar(child: Text(people[i][0])),
                          title: Text(people[i]),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: selected.isEmpty
                            ? null
                            : () {
                                final names =
                                    selected.map((i) => people[i]).toList();
                                Navigator.pop(sheetContext);
                                _showShared(names);
                              },
                        icon: Icon(Icons.send),
                        label: Text(
                          selected.isEmpty
                              ? 'Choose people'
                              : 'Send to ${selected.length} people',
                        ),
                      ),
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

  // Big "Shared!" box
  void _showShared(List<String> names) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_circle, color: Colors.green, size: 100),
                SizedBox(height: 16),
                Text(
                  'Shared!',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Oeschinen Lake was shared with:',
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8),
                Text(
                  names.join(', '),
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text('OK'),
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
      appBar: AppBar(title: Text('Share')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'images/share.jpg',
                width: 320,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 16),
              Text(
                'Share this beautiful place',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(
                      _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    ),
                    color: _liked ? Colors.blue : Colors.grey,
                    iconSize: 32,
                    onPressed: _toggleLike,
                  ),
                  Text(
                    '$_likeCount likes',
                    style: TextStyle(
                      fontSize: 16,
                      color: _liked ? Colors.blue : Colors.grey,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: _openPeopleList,
                icon: Icon(Icons.share),
                label: Text('Share'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}