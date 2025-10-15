import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:state_management_bloc_cubit/model/task_model.dart';
import 'package:uuid/uuid.dart';
part 'task_state.dart';

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(TaskInitial());

  addTask(String title) {
    final model = TaskModel(id: Uuid().v4(), title: title, isCompleted: false);
    emit(TaskUpdate([...state.taskList, model]));
  }

  removeTask(String id) {
    final List<TaskModel> newList = state.taskList
        .where((task) => task.id != id)
        .toList();
    emit(TaskUpdate(newList));
  }

  toggleTask(String id) {
    final List<TaskModel> newList = state.taskList.map((task) {
      return task.id == id
          ? task.copyWith(isCompleted: !task.isCompleted)
          : task;
    }).toList();

    emit(TaskUpdate(newList));
  }
}
