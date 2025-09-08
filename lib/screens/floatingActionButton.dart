import 'package:depi_flutter_app/core/colors.dart';
import 'package:depi_flutter_app/cubit/goals_cubit/goals_cubit.dart';
import 'package:flutter/material.dart';

class Floatingactionbutton extends StatelessWidget {
  const Floatingactionbutton({super.key});

  @override
  Widget build(BuildContext context) {
    return
    
    
    
     Container(
      decoration: BoxDecoration(
        //  color:My_Colors.mainColor900.withOpacity(0.3),
        boxShadow: [
          BoxShadow(
            color: My_Colors.mainColor900.withOpacity(0.3),
            spreadRadius: 2, // how much the shadow spreads
            blurRadius: 8, // how blurry the shadow is
            offset: Offset(0, 4), // changes position of shadow
          ),
        ],
        borderRadius: BorderRadius.circular(15),
      ),

      child: FloatingActionButton.extended(
        onPressed: () {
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
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: My_Colors.mainColor50,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: My_Colors.mainColor600,
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Icon(
                                Icons.add_task,
                                color: My_Colors.whiteColor,
                              ),
                            ),
                            SizedBox(width: 16),
                            Text(
                              'Add New Goal',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: My_Colors.mainColor900,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),

                      TextField(
                        controller: GoalsCubit.get(context).addTextControler,

                        decoration: InputDecoration(
                          hintText: "what do you want to achieve",
                          hintStyle: TextStyle(
                            color: My_Colors.greyColor400,
                            fontSize: 16,
                          ),
                          filled: true,
                          fillColor: My_Colors.whiteColor,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide(
                              color: My_Colors.mainColor600,
                              width: 2,
                            ),
                          ),
                          prefixIcon: Icon(
                            Icons.edit,
                            color: My_Colors.greyColor300,
                          ),
                          contentPadding: EdgeInsets.all(16),
                        ),
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(height: 15),

                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {


                                Navigator.of(context).pop();
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: My_Colors.whiteColor,
                                padding: EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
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
                                // Insert the new goal into the database
                                // and refresh the goals list
                                //clear the text field
                                // Then close the dialog
                                GoalsCubit.get(context).InsertData(GoalsCubit.get(context).addTextControler.text);
                                GoalsCubit.get(context).getData();
                                GoalsCubit.get(context).addTextControler.clear();
                                Navigator.of(context).pop();
                              },

                              style: ElevatedButton.styleFrom(
                                backgroundColor: My_Colors.mainColor600,
                                padding: EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text(
                                ' +  Add Goal ',
                                style: TextStyle(color: My_Colors.whiteColor),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },

        label: Row(
          children: [
            Icon(Icons.add, color: My_Colors.whiteColor),
            SizedBox(width: 8),
            Text(
              'Add Goal',
              style: TextStyle(
                fontSize: 18,
                color: My_Colors.whiteColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: My_Colors.mainColor600,
      ),
    );
  }
}
