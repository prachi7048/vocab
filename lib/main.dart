import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        //colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 139, 29, 103)),
        //primaryColor: const Color.fromARGB(255, 28, 123, 201),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> words = [];

  List<String> categories = [
    "General",
  ];

  String selectedCategory = "General";
  void addCategory() {
  TextEditingController categoryController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("New Category"),
        content: TextField(
          controller: categoryController,
          decoration: const InputDecoration(
            hintText: "Category Name",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              if (categoryController.text.isNotEmpty) {
                setState(() {
                  categories.add(categoryController.text);
                  selectedCategory = categoryController.text;
                });

                Navigator.pop(context);
              }
            },
            child: const Text("Save"),
          ),
        ],
      );
    },
  );
}
  void addWord() {
  TextEditingController wordController = TextEditingController();
  TextEditingController meaningController = TextEditingController();
  TextEditingController translationController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  showDialog(
    context: context,
    builder: (context) {
      String selectedCategory = "General";

      return AlertDialog(
        title: const Text("Add New Word"),

        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              TextField(
                controller: wordController,
                decoration: InputDecoration(
                  hintText: "Word",
                  filled: true,
                  fillColor: Colors.blue.shade50,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: meaningController,
                decoration: InputDecoration(
                  hintText: "Meaning",
                  filled: true,
                  fillColor: Colors.blue.shade50,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: translationController,
                decoration: InputDecoration(
                  hintText: "Translation",
                  filled: true,
                  fillColor: Colors.blue.shade50,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height: 16),

DropdownButtonFormField<String>(
  value: selectedCategory,
  decoration: InputDecoration(
    labelText: "Category",
    filled: true,
    fillColor: Colors.blue.shade50,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
    ),
  ),
  items: categories.map((category) {
    return DropdownMenuItem(
      value: category,
      child: Text(category),
    );
  }).toList(),
  onChanged: (value) {
    setState(() {
      selectedCategory = value!;
    });
  },
),
TextButton.icon(
  onPressed: addCategory,
  icon: const Icon(Icons.add),
  label: const Text("Add Category"),
),
            ],
          ),
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      );
    },
  );
}
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                // Handle menu action
              },
            ),
        centerTitle: true,
        title: const Text('My Vocabulary'),
        backgroundColor: const Color.fromARGB(255, 228, 236, 243),
        titleTextStyle: const TextStyle(
          color: Color.fromARGB(255, 27, 113, 243),
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Handle search action
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: const NetworkImage('https://i.pravatar.cc/150?img=32'),
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/box.png',
            height:230),
            const Text(
              'You haven\'t added any words yet.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w500,
                color: Color.fromARGB(255, 15, 15, 15),
              ),
            ),
           
            const Text(
              'Your personal dictionary is empty. Start exploring and save the expression that inspire you most.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Color.fromARGB(255, 15, 15, 15),
              ),
            ),
            const SizedBox(height: 70),
            ElevatedButton.icon(
              icon: const Icon(
                Icons.add,
                color: Colors.white,
              ),
              label: const Text('Add your first Word',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color:Color.fromARGB(255, 243, 238, 238),
                ),
              ),
              onPressed: addWord, 
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 162, 109, 247),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9.0),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 14.0),
              ),
              
            ),
           
          ],
        ),
      ),
    );
  }
}