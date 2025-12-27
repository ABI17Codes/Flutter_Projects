import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getxstate/controller/counter_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CounterController controller = Get.put(CounterController());
  
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  controller.counter.value.count == 5 ? '' : controller.inc();
                },
                child: Text("Increment"),
              ),
              Obx(() {
                return controller.counter.value.count == 5
                    ? Text("You Reached Count 5!!!")
                    : Text("Count: ${controller.counter.value.count}");
              }),
              ElevatedButton(
                onPressed: () {
                  controller.dec();
                },
                child: Text("Decrement"),
              ),
              ElevatedButton(
                onPressed: () {
                  controller.reset();
                },
                child: Text("Reset"),
              ),

              SizedBox(height: 50,),
              Text("To Do List"),
              SizedBox(height: 20,),
              TextField(
                controller: TextEditingController(),
              )

            ],
          ),
        ),
      ),
    );
  }
}
