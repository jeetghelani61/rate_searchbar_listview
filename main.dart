import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Search and Rate',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SearchListViewPage(),
    );
  }
}

class SearchListViewPage extends StatefulWidget {
  @override
  _SearchListViewPageState createState() => _SearchListViewPageState();
}

class _SearchListViewPageState extends State<SearchListViewPage> {
  TextEditingController searchController = TextEditingController();
  List<Item> allItems = [
    Item(name: 'Apple', rating: 0),
    Item(name: 'Banana', rating: 0),
    Item(name: 'Orange', rating: 0),
    Item(name: 'Mango', rating: 0),
    Item(name: 'Grapes', rating: 0),
  ];

  List<Item> filteredItems = [];

  @override
  void initState() {
    super.initState();
    filteredItems = allItems;
    searchController.addListener(_filterList);
  }

  void _filterList() {
    final query = searchController.text.toLowerCase();
    setState(() {
      filteredItems = allItems
          .where((item) => item.name.toLowerCase().contains(query))
          .toList();
    });
  }

  void _updateRating(Item item, double rating) {
    setState(() {
      item.rating = rating;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search List with Ratings'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                labelText: 'Search',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final item = filteredItems[index];
                return ListTile(
                  title: Text(item.name),
                  subtitle: RatingBar.builder(
                    initialRating: item.rating,
                    minRating: 1,
                    direction: Axis.horizontal,
                    allowHalfRating: true,
                    itemCount: 5,
                    itemSize: 24.0,
                    itemPadding: EdgeInsets.symmetric(horizontal: 2.0),
                    itemBuilder: (context, _) => Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),
                    onRatingUpdate: (rating) {
                      _updateRating(item, rating);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('User rating here : $rating'),
                        ),
                      );

                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class Item {
  String name;
  double rating;
  Item({required this.name, required this.rating});
}
