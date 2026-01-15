import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Page(),
      debugShowCheckedModeBanner: false
    );
  }
}

class Page extends StatefulWidget {
  const Page({super.key});

  @override
  State<Page> createState() => PageState();
}

class PageState extends State<Page> {
  final List<String> note = [];
  final List<int> counts = [];
  final TextEditingController controll = TextEditingController();
  int count = 0;

  void add(){
    if (controll.text.isNotEmpty) {
      setState(() {
        note.add(controll.text);
        count++;
        counts.add(count);
        controll.clear();
      });
    }
  }

  @override
  void dispose(){
    controll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Заметки'), centerTitle: true),
      body: Padding(padding: EdgeInsets.all(8),
        child: Column(
          children: [
            TextField(
              controller: controll,
              decoration: InputDecoration(hintText: 'Напишите что-нибудь'),
            ),
            
            const SizedBox(height: 10),

            ElevatedButton(onPressed: add, child: Icon(Icons.add, size: 28, color: const Color.fromARGB(255, 112, 53, 122),)),

            const SizedBox(height: 10),

            Expanded(child: ListView.builder(
              itemCount: note.length,
              itemBuilder: (context, index) {
              return Card(
                child: ListTile(subtitle: Text(note[index]), title: Text('Заметка ${counts[index]}')),
              );
              }, 
              ), 
            ),
          ],
        ),
      ),
    );
  }
}