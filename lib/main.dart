import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
        textTheme: const TextTheme(
        displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        bodyMedium: TextStyle(fontSize: 16),
      ),
      ),
      home: MyHomePage(title: 'Calculate BMI'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var wtcontroller = TextEditingController();
  var ftcontroller = TextEditingController();
  var incontroller = TextEditingController();

  var result = "";
  var bgColor = Colors.indigo.shade200;
  Color resultColor = Colors.blueGrey.shade800;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: AnimatedContainer(
        duration: Duration(milliseconds: 400),
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              Color(0xff2c5364),
              Color(0xff203a43),
              Color(0xff0f2027),
            ],
            center: Alignment.center,
          ),
        ),
        child: Center(
          child: Card(
            elevation: 12,
            shadowColor: Colors.black38,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            child: Container(
              width: 340,
              padding: EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'BMI Calculator',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      color: Colors.blueGrey.shade800,
                    ),
                  ),
                  SizedBox(height: 20),

                  TextField(
                    controller: wtcontroller,
                    keyboardType: TextInputType.numberWithOptions(),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      label: Text('Enter your Weight (kg)'),
                      prefixIcon: Icon(Icons.line_weight),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),

                  TextField(
                    controller: ftcontroller,
                    keyboardType: TextInputType.numberWithOptions(),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      label: Text('Enter your Height (ft)'),
                      prefixIcon: Icon(Icons.height),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),

                  TextField(
                    controller: incontroller,
                    keyboardType: TextInputType.numberWithOptions(),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      label: Text('Enter your Height (inches)'),
                      prefixIcon: Icon(Icons.height),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey.shade700,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 6,
                      ),
                      onPressed: () {
                        var wt = wtcontroller.text.toString();
                        var ft = ftcontroller.text.toString();
                        var inch = incontroller.text.toString();

                        if (wt != "" && ft != "" && inch != "") {
                          var iWt = int.parse(wt);
                          var iFt = int.parse(ft);
                          var iInch = int.parse(inch);

                          var tInch = (iFt * 12) + iInch;
                          var tCm = tInch * 2.54;
                          var tM = tCm / 100;
                          var bmi = iWt / (tM * tM);
                          var msg = "";

                          setState(() {
                            if (bmi > 25) {
                              msg = "You're overweight";
                              bgColor = Colors.orange.shade200;
                              resultColor = Colors.red;
                            } else if (bmi < 18) {
                              msg = "You're underWeight";
                              bgColor = Colors.red.shade200;
                              resultColor = Colors.orange;
                            } else {
                              msg = "You're healthy";
                              bgColor = Colors.green.shade200;
                              resultColor = Colors.green;
                            }
                            result =
                                "Your BMI is ${bmi.toStringAsFixed(2)}\n$msg";
                          });
                        } else {
                          setState(() {
                            result = 'Please fill the required details!';
                          });
                        }
                      },
                      child: Text('Calculate', style: TextStyle(fontSize: 18)),
                    ),
                  ),
                  SizedBox(height: 20),

                  AnimatedOpacity(
                    duration: Duration(milliseconds: 300),
                    opacity: result.isEmpty ? 0 : 1,
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 300),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: resultColor,
                      ),
                      child: Text(result, textAlign: TextAlign.center),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
