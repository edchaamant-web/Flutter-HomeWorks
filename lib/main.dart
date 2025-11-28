import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          labelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.grey,
          ),
          floatingLabelStyle: TextStyle(
            color: Colors.green,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.green, width: 2),
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.green, width: 2.5),
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
        ),
      ),

      home: MyWidget(),
    );
  }
}

class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  final _formKey = GlobalKey<FormState>();

  String _name = '';
  String _email = '';
  String? selectedGender;
  int? selectedAge;
  bool _isChecked = false;
  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (selectedGender == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Please select gender")));
        return;
      }
      if (!_isChecked) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("You must confirm submission")),
        );
        return;
      }
      _formKey.currentState!.save();
      print(
        "Name: $_name - Email: $_email - Age: $selectedAge - Gender: $selectedGender",
      );
      _resetForm();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Saved Successfully!")));
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    setState(() {
      selectedGender = null;
      selectedAge = null;
      _isChecked = false;
      _name = '';
      _email = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Subscription",
          style: TextStyle(
            color: Colors.green[900],
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: Colors.green[200],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: ListView(
              shrinkWrap: true,
              children: [
                Text(
                  'Enter your information',
                  style: TextStyle(
                    color: Colors.green[900],
                    fontWeight: FontWeight.w600,
                    fontSize: 25,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 30),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Enter your name',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty)
                      return "Name is required";
                    return null;
                  },
                  onSaved: (value) => _name = value!,
                ),
                const SizedBox(height: 16),

                // البريد
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Enter your email',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty)
                      return "Email is required";
                    if (!value.contains("@")) return "Invalid email format";
                    return null;
                  },
                  onSaved: (value) => _email = value!,
                ),
                const SizedBox(height: 16),

                // العمر
                DropdownButtonFormField<int>(
                  value: selectedAge,
                  decoration: const InputDecoration(labelText: "Select Age"),
                  items: List.generate(
                    46,
                    (index) => DropdownMenuItem(
                      value: index + 15,
                      child: Text("${index + 15}"),
                    ),
                  ),
                  onChanged: (value) => setState(() => selectedAge = value),
                  validator: (value) {
                    if (value == null) return "Age is required";
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // الجنس
                const Text(
                  "Gender",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                Row(
                  children: [
                    Expanded(
                      child: RadioListTile<String>(
                        title: const Text("Male"),
                        value: "male",
                        groupValue: selectedGender,
                        activeColor: Colors.green,
                        onChanged: (value) {
                          setState(() => selectedGender = value);
                        },
                      ),
                    ),
                    Expanded(
                      child: RadioListTile<String>(
                        title: const Text("Female"),
                        value: "female",
                        groupValue: selectedGender,
                        activeColor: Colors.green,
                        onChanged: (value) {
                          setState(() => selectedGender = value);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Checkbox(
                      value: _isChecked,
                      checkColor: Colors.white,
                      activeColor: Colors.green,
                      onChanged: (bool? value) {
                        setState(() {
                          _isChecked = value!;
                        });
                      },
                    ),
                    Text(
                      'I confirm submission',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    _submit();
                  },
                  child: const Text("Submit"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
