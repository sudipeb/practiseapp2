import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  //direct list of the categories of the options
  List<String> categories = [
    'Technology',
    'Science',
    'Art',
    'History',
    'Sports',
    'Music',
    'Travel',
    'Food',
    'Health',
    'Education'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // this categories cant override the original   
      appBar: AppBar(title: const Text("CategoriesPage")),
      body: Column(
        children: [
          // 🔹 Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            // we first created the searchanchor bar which in built builds the search box and advantage of the search anchor bar is that 
            //we can filter the elements
            child: SearchAnchor.bar(
              barHintText: "Search for Hobby",
              suggestionsBuilder: (context, controller) {
                final query = controller.text.toLowerCase();
                // takes the query text to filter the elements from categories and return to the list
                final filtered = categories
                    .where((item) => item.toLowerCase().contains(query))
                    .toList();
                  //returns the list from the searched bar
                return List.generate(filtered.length, (index) {
                  // returns the list tile to show the content
                  return ListTile(
                    title: Text(filtered[index]),
                    onTap: () {
                      controller.text = filtered[index];
                      controller.closeView(filtered[index]);
                    },
                  );
                });
              },
            ),
          ),

          const SizedBox(height: 10),

          // 🔹 Expanded ListView
          Expanded(
            child: ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    color: Colors.primaries[index % Colors.primaries.length]
                        .withOpacity(0.2),
                    child: ListTile(
                      title: Text(categories[index]),
                      leading: const Icon(Icons.category),
                      trailing: const Icon(Icons.arrow_forward),
                      onTap: () {
                        // Handle category tap (navigate or show detail)
                      },
                    ),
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
