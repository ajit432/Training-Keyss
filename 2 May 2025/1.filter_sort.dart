import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: SortFilterList());
  }
}

class SortFilterList extends StatefulWidget {
  @override
  _SortFilterListState createState() => _SortFilterListState();
}

class _SortFilterListState extends State<SortFilterList> {
  List<String> allItems = ['Apple', 'Orange', 'Banana', 'Mango', 'Grape' , 'Pineapple','Strawberry','Watermelon','Kiwi','Blueberry',];
  List<String> displayedItems = [];

  bool isSortedAsc = true;

  @override
  void initState() {
    super.initState();
    displayedItems = List.from(allItems);
  }

  void _sortItems() {
    setState(() {
      displayedItems.sort((a, b) =>
      isSortedAsc ? a.compareTo(b) : b.compareTo(a));
      isSortedAsc = !isSortedAsc;
    });
  }

  void _filterItems(String keyword) {
    setState(() {
      displayedItems = allItems
          .where((item) => item.toLowerCase().contains(keyword.toLowerCase()))
          .toList();
    });
  }

  void _resetFilter() {
    setState(() {
      displayedItems = List.from(allItems);
    });
  }




  // =================================================  ui =====================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sort & Filter List")),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: _sortItems, child: Text("Sort")),


              SizedBox(width: 10),


              ElevatedButton(
                onPressed: () => _filterItems('a'),
                child: Text("Filter (contains 'a')"),
              ),



              SizedBox(width: 10),


              ElevatedButton(
                onPressed: _resetFilter,
                child: Text("Reset"),
              ),
            ],
          ),



          Expanded(
            child: ListView.builder(
              itemCount: displayedItems.length,
              itemBuilder: (context, index) {
                return ListTile(title: Text(displayedItems[index]));
              },
            ),
          ),
        ],
      ),
    );
  }
}
