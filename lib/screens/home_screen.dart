import 'package:depi_flutter_app/core/colors.dart';
import 'package:depi_flutter_app/core/globals.dart';
import 'package:depi_flutter_app/screens/floatingActionButton.dart';
import 'package:depi_flutter_app/screens/home_list.dart';
import 'package:depi_flutter_app/screens/no_goals.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  // Use Globals.count directly since it's a static member

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        toolbarHeight: 70,

        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [My_Colors.mainColor700, My_Colors.mainColor900],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),

        title: Center(
          child: Column(
            children: [
              Text(
                'My Goals',
                style: TextStyle(
                  fontSize: 28,
                  color: My_Colors.whiteColor,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              Text(
                "Track Your Progress",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(18),

              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [My_Colors.mainColor100, My_Colors.mainColor50],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),

                // color: Colors.indigo[100]!,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: My_Colors.mainColor700,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      Icons.track_changes,
                      color: My_Colors.whiteColor,
                      size: 24,
                    ),
                  ),

                  SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${Globals().goals.length} Goals",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: My_Colors.mainColor700,
                        ),
                      ),
                      Text(
                        "Keep Pushing Forward!",
                        style: TextStyle(
                          fontSize: 14,
                          color: My_Colors.greyColor500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Expanded(child: Globals().goals.isEmpty ? NoGoals() : HomeList()),
          ],
        ),
      ),

      floatingActionButton: Floatingactionbutton(),
    );
  }
}
