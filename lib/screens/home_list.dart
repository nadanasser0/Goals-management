import 'package:depi_flutter_app/core/colors.dart';
import 'package:depi_flutter_app/cubit/goals_cubit/goals_cubit.dart';
// import 'package:depi_flutter_app/core/globals.dart';
// import 'package:depi_flutter_app/cubit/goals_cubit/goals_cubit.dart';
// import 'package:depi_flutter_app/screens/home_screen.dart';
import 'package:flutter/material.dart';

class HomeList extends StatelessWidget {
  final List<Map> goalsList;

  const HomeList({super.key, required this.goalsList});
  @override
  Widget build(BuildContext context) {
    // List<String> goals = Globals().goals;

    return ListView.builder(
      itemCount: goalsList.length,

      itemBuilder: (context, index) {
        final goal = goalsList[index];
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
                      goal['name'],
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
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (_) {
                        return Dialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          elevation: 16,
                          child: Container(
                            padding: EdgeInsets.all(24),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: My_Colors.redAccentColor.withOpacity(
                                      0.1,
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  padding: EdgeInsets.all(16),

                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: My_Colors.redAccentColor,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Icon(
                                          Icons.edit,
                                          color: My_Colors.whiteColor,
                                        ),
                                      ),

                                      SizedBox(width: 16),
                                      Column(
                                        // mainAxisAlignment: MainAxisAlignment
                                        //     .center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Manage Goal',
                                            style: TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: My_Colors.redColor,
                                            ),
                                          ),
                                          // SizedBox(height: 5),
                                          Text(
                                            'what would you like to do?',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: My_Colors.greyColor600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 20),
                                Container(
                                  padding: EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: My_Colors.whiteColor,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: My_Colors.mainColor600,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "#${index + 1}",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14,
                                              color: My_Colors.whiteColor,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 16),
                                      Text(
                                        'Task :${goal['name']}',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: My_Colors.blackColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 20),
                                Row(
                                  children: [
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: () {
                                          Navigator.of(context).pop();
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: My_Colors.whiteColor,
                                          padding: EdgeInsets.symmetric(
                                            vertical: 14,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                        ),
                                        child: Text(
                                          'Cancel ',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: My_Colors.greyColor600,
                                          ),
                                        ),
                                      ),
                                    ),

                                    SizedBox(width: 10),
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: () {
                                          // Delete the goal from the database
                                          // and refresh the goals list
                                          // Then close the dialog
                                          GoalsCubit.get(
                                            context,
                                          ).deletetData(goal['id']);
                                          GoalsCubit.get(context).getData();
                                          Navigator.of(context).pop();
                                          // Navigator.of(context).pop();
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: My_Colors.redColor,
                                          padding: EdgeInsets.symmetric(
                                            vertical: 14,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.delete,
                                              color: My_Colors.whiteColor,
                                            ),
                                            Text(
                                              'Remove ',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: My_Colors.whiteColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(width: 10),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                  child: Container(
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
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
