import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TerminalDeAcesso(),
  ));
}

class TerminalDeAcesso extends StatelessWidget {
  @override
  _TerminalDeAcessoState createState() => _TerminalDeAcessoState();
}

class _TerminalDeAcessoState extends State<TerminalDeAcesso> {
  //A mão que segurar o texto que o usuario digitar
  TextEditingController controlName = TextEditingController();
  
  void exibirBoasVindas() {
    String nomeDigitado = controlName.text;

    //Montamos o aviso que vai subir na tela
    final aviso = SnackBar(
      content: Text('Bem-vindo, $nomeDigitado!'),
      style: TextStyle(fontSize: 20, fontweight: FontWeight.bold, color: Colors.white),
    ),
    backgroundColor: CoLors.green[700],
    duration: Duration (seconds : 3), // o tempo que o aviso ficou na teia
    ); // snackbear

    // 3. disparamos a aviso na tela do usuario
    ScaffoldMessenger.of(context).showSnackBar(aviso);

  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[100],
      
      appBar: AppBar(
        title: Text('Sistema de Acesso', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),  
        backgroundColor: Colors.limeAccent,
        centerTitle: true,
      ),  
      body: Padding(
        padding: EdgeInsets.all(30), // Margem para desgrudar das bordas child: []        
        child: column()
         )
      )
    );
  }
}




class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
