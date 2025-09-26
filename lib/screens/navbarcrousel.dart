/*
This page is designed to observe the hands on of the crousel view. While working with the crousel view we must
ensure that it is wrapped inside the sizedbox by providing the actual height rather than double. infinity.
*/


import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

@RoutePage()
class ViewCrouselPage extends StatefulWidget {
  const ViewCrouselPage({super.key});

  @override
  State<ViewCrouselPage> createState() => _ViewCrouselPageState();
}

class _ViewCrouselPageState extends State<ViewCrouselPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 200, // Set a fixed height
            //enables the crousel view and returns the container having height, width and color as well as child which need to return something.
            child: CarouselView(
              scrollDirection: Axis.horizontal,
              itemExtent: 200, // Should be a fixed value, not double.infinity
              children: List<Widget>.generate(5, (index) {
                return Container(
                  color: Colors.primaries[index % Colors.primaries.length],
                  height: 100,
                  width: 100,
                  child: Center(
                    child: Text(
                      'Item $index',
                      style: TextStyle(fontSize: 32, color: Colors.black),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
