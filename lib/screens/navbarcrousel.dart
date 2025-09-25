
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
          CarouselView(scrollDirection: Axis.horizontal, itemExtent: double.infinity, children: List<Widget>.generate(5, (index){
            return Container(
              color: Colors.primaries[index % Colors.primaries.length],
              height: 100,
              width: 100,
              child: Center(child: Text('Item $index', style: TextStyle(fontSize: 32, color: Colors.black),)),
            );
          })),
        ],
      ),
    );
  }
}

enum CrouselImageType{
  image1('assets/images/maltese-potrait.jpg', 'Dog Image', 'This is an Dog Image'),
  image2('assets/images/maltese-potrait.jpg', 'Dog Image', 'This is an Dog Image'),
  image3('assets/images/maltese-potrait.jpg', 'Dog Image', 'This is an Dog Image'),
  image4('assets/images/maltese-potrait.jpg', 'Dog Image', 'This is an Dog Image'),
  image5('assets/images/maltese-potrait.jpg', 'Dog Image', 'This is an Dog Image');
  final String imagePath;
  final String title;
  final String description;
  const CrouselImageType(this.imagePath,  this.title,  this.description);
}