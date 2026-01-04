import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoriverpod/main.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

@override

  Widget build(BuildContext context, WidgetRef ref) {

    final tasks = ref.watch(taskListProvider);

    return Scaffold(
      backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text('To Do List - Riverpod'),
          backgroundColor: Colors.amber,
          centerTitle: true,
        ),
        body: 
          tasks.isEmpty 
          ?
          Center(child: Text('Click on icon to add a task'),)
          :
        ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            return TaskWidget(task: tasks[index]);
          },
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) {
                return Center(
                  child: Dialog(
                    backgroundColor: Colors.white,
                    constraints: BoxConstraints(maxWidth: 400, maxHeight: 300),
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextField(
                            controller: ref.watch(taskControllerProvider),
                            decoration: InputDecoration(
                              hintText: 'Add Task',
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.amber)
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.amber)
                              )
                            ),
                          ),
                          SizedBox(height: 50),
                          ElevatedButton(
                            onPressed: () {
                              ref.read(taskListProvider.notifier).update((state) => [...state, ref.watch(taskControllerProvider).text]);
                              ref.read(taskControllerProvider).clear();
                              Navigator.pop(context);
                            },
                            style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.greenAccent)),
                            child: Text('Save', style: TextStyle(color: Colors.black),),
                          ),
                          SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.redAccent)),
                            child: Text('Close', style: TextStyle(color: Colors.black),),
                          ),
                        ],
                      ),
                    ),
                  )
                );
              },
            );
          },
          backgroundColor: Colors.amber,
          child: Icon(
            Icons.add,
          ),
        ),
      );
  }
}

class TaskWidget extends ConsumerWidget {

  final task;

  const TaskWidget({super.key, required this.task});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(30),
        child: Container(
          width: 300,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.amber)
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 10, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1.5
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: (){
                        ref.read(taskListProvider.notifier).update((state) => [...state..remove(task)]);
                      }, 
                      icon: Icon(Icons.delete)),
                    SizedBox(width: 15),
                    IconButton(
                      onPressed: (){
                        ref.read(taskControllerProvider).text = task;
                        showDialog(
                          context: context,
                          builder: (context) {
                            return Dialog(
                          backgroundColor: Colors.white,
                          constraints: BoxConstraints(maxWidth: 400, maxHeight: 300),
                          child: Padding(
                            padding: EdgeInsets.all(20),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextField(
                                  controller: ref.read(taskControllerProvider),
                                  decoration: InputDecoration(
                                    hintText: 'Add Task',
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Colors.amber)
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: Colors.amber)
                                    )
                                  ),
                                ),
                                SizedBox(height: 50),
                                ElevatedButton(
                                  onPressed: () {
                                     ref.read(taskListProvider.notifier).update(
                                      (state){
                                        return [
                                          for(final item in state)
                                            if(item == task) ref.read(taskControllerProvider).text
                                            else item
                                        ];
                                      }
                                     );
                                     ref.read(taskControllerProvider).clear();
                                     Navigator.pop(context);
                                  },
                                  style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.greenAccent)),
                                  child: Text('Save', style: TextStyle(color: Colors.black),),
                                ),
                                SizedBox(height: 20),
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  style: ButtonStyle(backgroundColor: WidgetStatePropertyAll(Colors.redAccent)),
                                  child: Text('Close', style: TextStyle(color: Colors.black),),
                                ),
                              ],
                             ),
                            ),
                          );
                        },
                      );
                    }, 
                      icon: Icon(Icons.edit)),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
