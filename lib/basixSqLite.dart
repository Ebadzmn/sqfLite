import 'package:flutter/material.dart';
import 'package:sqlite/basic_db_handler.dart';

class Basicsqlite extends StatelessWidget {
  const Basicsqlite({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Basic SqLite'),
      ),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(onPressed: () async{
              await basicDbHandler().addData(6,'ebad', 22);
            }, child: Text('Insert Button')),
            ElevatedButton(onPressed: () async{
              final data = await basicDbHandler().readData();
              print(data);
            }, child: Text('Read Button')),
          ],
        ),
      ),
    );
  }
}
