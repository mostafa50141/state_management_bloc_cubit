import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:state_management_bloc_cubit/controllers/cubit/task_cubit.dart';

void main() {
  runApp(MyApp(title: ''));
}

class MyApp extends StatelessWidget {
  final String title;
  final TextEditingController controller = TextEditingController();
  MyApp({super.key, required this.title});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'To Do App',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
        ),

        body: BlocProvider(
          create: (context) => TaskCubit(),
          child: BlocBuilder<TaskCubit, TaskState>(
            builder: (context, state) {
              final controllerCubit = context.read<TaskCubit>();
              return Column(
                children: [
                  TextField(
                    controller: controller,
                    decoration: InputDecoration(hintText: 'Enter a task'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (controller.text.isEmpty) return;
                      controllerCubit.addTask(controller.text);
                      controller.clear();
                    },
                    child: Text("Add a task"),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: state.taskList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return ListTile(
                          title: Text(state.taskList[index].title),
                          leading: Checkbox(
                            value: state.taskList[index].isCompleted,
                            onChanged: (value) {
                              controllerCubit.toggleTask(
                                state.taskList[index].id,
                              );
                            },
                          ),

                          trailing: IconButton(
                            onPressed: () {
                              controllerCubit.removeTask(
                                state.taskList[index].id,
                              );
                            },
                            icon: Icon(Icons.delete),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
