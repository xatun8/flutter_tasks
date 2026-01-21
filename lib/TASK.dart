import 'package:flutter/material.dart';


class ScreenshotHelper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Screenshot Hazırlayıcı")),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          _btn(context, "1. home-entries-group", _homeGroup()),
          _btn(context, "2. project-add", _projectAdd()),
          _btn(context, "3. task-add", _taskAdd()),
          _btn(context, "4. local-storage-empty", _storageEmpty()),
          _btn(context, "5. local-storage-filled", _storageFilled()),
        ],
      ),
    );
  }

  Widget _btn(BuildContext context, String text, Widget page) {
    return ElevatedButton(
      child: Text(text),
      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => page)),
    );
  }

  // --- EKRANLAR BURADADIR ---
  
  Widget _homeGroup() => Scaffold(
    appBar: AppBar(title: Text("Time Tracker")),
    body: ListView(children: [
      ListTile(title: Text("Project: Mobile App", style: TextStyle(fontWeight: FontWeight.bold)), tileColor: Colors.blue[50]),
      ListTile(title: Text("UI Design"), subtitle: Text("2 hours"), trailing: Text("Jan 08")),
      ListTile(title: Text("Project: Web Backend", style: TextStyle(fontWeight: FontWeight.bold)), tileColor: Colors.green[50]),
      ListTile(title: Text("API Integration"), subtitle: Text("3 hours"), trailing: Text("Jan 08")),
    ]),
  );

  Widget _projectAdd() => Scaffold(
    body: Center(
      child: AlertDialog(
        title: Text("Add New Project"),
        content: TextField(decoration: InputDecoration(hintText: "Project name")),
        actions: [TextButton(onPressed: (){}, child: Text("ADD"))],
      ),
    ),
  );

  Widget _taskAdd() => Scaffold(
    body: Center(
      child: AlertDialog(
        title: Text("Add New Task"),
        content: TextField(decoration: InputDecoration(hintText: "Task name")),
        actions: [TextButton(onPressed: (){}, child: Text("ADD"))],
      ),
    ),
  );

  Widget _storageEmpty() => Scaffold(
    appBar: AppBar(title: Text("Local Storage")),
    body: Center(child: Text("No local entries found.", style: TextStyle(fontSize: 18, color: Colors.grey))),
  );

  Widget _storageFilled() => Scaffold(
    appBar: AppBar(title: Text("Local Storage")),
    body: ListView(children: [
      ListTile(leading: Icon(Icons.storage), title: Text("DB_Entry_001"), subtitle: Text("Project A - Task 1")),
      ListTile(leading: Icon(Icons.storage), title: Text("DB_Entry_002"), subtitle: Text("Project B - Task 3")),
    ]),
  );
}