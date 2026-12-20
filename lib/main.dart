import 'package:material_ui/material_ui.dart';
import 'pages/call_page.dart';
import 'pages/route_page.dart';
import 'pages/share_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final String lakeImage = 'images/lake.jpg';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter layout demo',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flutter layout demo'),
          centerTitle: true,
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 420),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ImageSection(image: lakeImage),
                  TitleSection(
                    name: 'Oeschinen Lake Campground',
                    location: 'Kandersteg, Switzerland',
                  ),
                  ButtonSection(),
                  TextSection(
                    description:
                        'Lake Oeschinen lies at the foot of the Bluemlisalp in the '
                        'Bernese Alps. Situated 1,578 meters above sea level, it '
                        'is one of the larger Alpine Lakes. A gondola ride from '
                        'Kandersteg, followed by a half-hour walk through pastures '
                        'and pine forest, leads you to the lake, which warms to 20 '
                        'degrees Celsius in the summer. Activities enjoyed here '
                        'include rowing, and riding the summer toboggan run.',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ImageSection extends StatelessWidget {
  ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      width: double.infinity,
      height: 240,
      fit: BoxFit.cover,
    );
  }
}

class TitleSection extends StatelessWidget {
  TitleSection({super.key, required this.name, required this.location});

  final String name;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          ),
          FavoriteWidget(),
        ],
      ),
    );
  }
}

class ButtonSection extends StatelessWidget {
  ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).primaryColor;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ButtonWithText(
          color: color,
          icon: Icons.call,
          label: 'CALL',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => CallPage()),
            );
          },
        ),
        ButtonWithText(
          color: color,
          icon: Icons.near_me,
          label: 'ROUTE',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => RoutePage()),
            );
          },
        ),
        ButtonWithText(
          color: color,
          icon: Icons.share,
          label: 'SHARE',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SharePage()),
            );
          },
        ),
      ],
    );
  }
}

class ButtonWithText extends StatelessWidget {
  ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final Color color;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color),
            Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// STATEFUL: manages its own state (_expanded), like TapboxA
class TextSection extends StatefulWidget {
  TextSection({super.key, required this.description});

  final String description;

  @override
  State<TextSection> createState() => _TextSectionState();
}

class _TextSectionState extends State<TextSection> {
  bool _expanded = false;

  void _toggleExpanded() {
    setState(() {
      _expanded = !_expanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.description,
            softWrap: true,
            maxLines: _expanded ? null : 3,
            overflow: _expanded ? TextOverflow.visible : TextOverflow.ellipsis,
          ),
          TextButton(
            onPressed: _toggleExpanded,
            child: Text(_expanded ? 'Show less' : 'Read more'),
          ),
        ],
      ),
    );
  }
}

// STATEFUL: manages its own state (_isFavorited and _favoriteCount)
class FavoriteWidget extends StatefulWidget {
  FavoriteWidget({super.key});

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  bool _isFavorited = true;
  int _favoriteCount = 41;

  void _toggleFavorite() {
    setState(() {
      if (_isFavorited) {
        _favoriteCount -= 1;
        _isFavorited = false;
      } else {
        _favoriteCount += 1;
        _isFavorited = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorited ? 'Added to favorites' : 'Removed from favorites',
        ),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          padding: EdgeInsets.all(0),
          alignment: Alignment.centerRight,
          icon: _isFavorited ? Icon(Icons.star) : Icon(Icons.star_border),
          color: Colors.red[500],
          onPressed: _toggleFavorite,
        ),
        SizedBox(width: 30, child: Text('$_favoriteCount')),
      ],
    );
  }
}