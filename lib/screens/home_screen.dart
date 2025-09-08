import 'package:depi_flutter_app/core/colors.dart';
import 'package:depi_flutter_app/cubit/goals_cubit/goals_cubit.dart';
import 'package:depi_flutter_app/cubit/goals_cubit/goals_state.dart';
import 'package:depi_flutter_app/screens/floatingActionButton.dart';
import 'package:depi_flutter_app/screens/home_list.dart';
import 'package:depi_flutter_app/screens/no_goals.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GoalsCubit()..initSql()..getData(),

      child: BlocConsumer<GoalsCubit, GoalsState>(

        listener: (context, state) {
        
          if (state is InsertSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Goal Added Successfully!'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
          }
          
           else if (state is InsertFailureState) { 
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Failed to Add Goal. Please try again.'),
                backgroundColor: Colors.red,
                duration: Duration(seconds: 2),
              ),
            );
          }

           else if (state is DeleteSuccessState) { 
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Deleted Successfully.'),
                backgroundColor: Colors.green,
                duration: Duration(seconds: 2),
              ),
            );
          }

           else if (state is DeleteFailureState) { 
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Failed to Deleted.'),
                backgroundColor: Colors.red,
                duration: Duration(seconds: 2),
              ),
            );
          }
        },


        builder: (context, state) {
          return Scaffold(
            backgroundColor: My_Colors.whiteColor,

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
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [My_Colors.mainColor100, My_Colors.mainColor50],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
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
                        const SizedBox(width: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${GoalsCubit.get(context).goalsList.length} Goals",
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
                  const SizedBox(height: 20),
                  Expanded(child:
                   GoalsCubit.get(context).goalsList.isEmpty
                        ? const NoGoals()
                        : HomeList(goalsList: GoalsCubit.get(context).goalsList),
                   ),
                 ],
              ),
            ),
            floatingActionButton: const Floatingactionbutton(),
          );
        },
      ),
    );
  }
}
