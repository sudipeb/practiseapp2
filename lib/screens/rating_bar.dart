import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

@RoutePage()
class CustomRatingBarPage extends StatefulWidget {
  const CustomRatingBarPage({super.key});

  @override
  State<CustomRatingBarPage> createState() => _CustomRatingBarPageState();
}

class _CustomRatingBarPageState extends State<CustomRatingBarPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // from the package flutter_rating_bar for the ratings that can be used for review of the products that can be build
      body: Center(
        child: RatingBar.builder(
            initialRating: 3,
            itemCount: 5,
            itemBuilder: (context, index) {
         switch (index) {
            case 0:
               return Icon(
                  Icons.sentiment_very_dissatisfied,
                  color: Colors.red,
               );
            case 1:
               return Icon(
                  Icons.sentiment_dissatisfied,
                  color: Colors.redAccent,
               );
            case 2:
               return Icon(
                  Icons.sentiment_neutral,
                  color: Colors.amber,
               );
            case 3:
               return Icon(
                  Icons.sentiment_satisfied,
                  color: Colors.lightGreen,
               );
            case 4:
                return Icon(
                  Icons.sentiment_very_satisfied,
                  color: Colors.green,
                );
            default: 
            return Icon(Icons.ac_unit_sharp);
         }
            },
            onRatingUpdate: (rating) {
        print(rating);
            },
        ),
      )
    );
  }
}