import 'package:depi_flutter_app/core/colors.dart';
import 'package:depi_flutter_app/core/globals.dart';
// import 'package:depi_flutter_app/screens/home_screen.dart';
import 'package:flutter/material.dart';

class HomeList extends StatelessWidget {
  const HomeList({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> goals = Globals().goals;
    return ListView.builder(
      itemCount: goals.length,

      itemBuilder: (context, index) {
        final goal = goals[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: Container(
            padding: EdgeInsets.all(20),

            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [My_Colors.mainColor400, My_Colors.mainColor700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),

              color: My_Colors.mainColor500,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(

              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: My_Colors.mainColor300,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(
                    Icons.flag,
                    color: My_Colors.whiteColor,
                    size: 30,
                  ),
                ),

                SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      goal,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "Goal #${index + 1}",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white,
                        // fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                Spacer(),
Container(
  padding: EdgeInsets.all(8),
  decoration: BoxDecoration(
    color: My_Colors.mainColor300.withOpacity(0.7),
    borderRadius: BorderRadius.circular(8),
  ),
  child: Icon(
    Icons.arrow_forward_ios_outlined,
    color: My_Colors.whiteColor,
    size: 18,
  ),
)

              ],
            ),
          ),
        );
      },
    );
  }
}
