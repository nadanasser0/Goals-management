import 'package:depi_flutter_app/cubit/goals_cubit/goals_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class GoalsCubit extends Cubit<GoalsState> {
  GoalsCubit() : super(InitialState());

 static GoalsCubit get(context) => BlocProvider.of<GoalsCubit>(context);
 var addTextControler = TextEditingController();


  initSql() async {
    /*
1) Get a location using getDatabasesPath
2) Open the database
3) Create the table
CREATE TABLE + "name of table"  : Create a table   
(id INTEGER PRIMARY KEY, name TEXT): id is the primary key and name is a text field
  
  
  **/
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath + 'goals.db');
    Database database = await openDatabase(
      path,
      version: 1,

      onCreate: (Database db, int version) async {
        await db.execute(
          'CREATE TABLE Goals (id INTEGER PRIMARY KEY, name TEXT)',
        );
      },
    );
  }

    List<Map> goalsList = [];
  getData() async {
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath + 'goals.db');
    Database database = await openDatabase(path);

    await database
        .rawQuery("SELECT * FROM Goals")
        .then((value) {
          goalsList = value;
          emit(GetSuccessState());
        })
        .catchError((error) {
          print(error.toString());
          emit(GetFailureState());
        });

    database.close();
    // return goalsList;
  }

  InsertData(String name) async {
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath + 'goals.db');
    Database database = await openDatabase(path);

    await database
        .rawInsert('INSERT INTO Goals(name) VALUES(?)', [name])
        .then((value) {
          print("$value inserted successfully");
          emit(InsertSuccessState());
        })
        .catchError((error) {
          print("Error when inserting new record ${error.toString()}");
          emit(InsertFailureState());
        });
        
    database.close();
  }

 deletetData(id) async {
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath + 'goals.db');
    Database database = await openDatabase(path);

    await database
        .rawDelete('DELETE FROM Goals WHERE id = ?', [id])
        .then((value) {
          print("$value deleted successfully");
          emit(DeleteSuccessState());
        }).catchError((error){
          print("${error.toString()}");
          emit(DeleteFailureState());
        });


    database.close();
  }
}
