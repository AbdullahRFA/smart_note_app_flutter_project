import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Smart Note App'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controller = TextEditingController();

  String _searchMessage = ""; // store the message

  void showSearchMessage() {
    setState(() {
      _searchMessage = "Your search for: ${_controller.text}";
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Hi there",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Enter anything that you want to search",
              ),
              textInputAction: TextInputAction.search,
              onSubmitted: (value){
                showSearchMessage();
              },
            ),

            SizedBox(height: 20),
            FloatingActionButton(
              onPressed: showSearchMessage,
              child: Text("Search"),
            ),
            SizedBox(height: 20),
            if (_searchMessage.isNotEmpty) // show only if message exists
              Text(
                _searchMessage,
                style: TextStyle(fontSize: 18, color: Colors.blue),
              ),
          ],
        ),
      ),
    );
  }
}