import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// O seu MyApp continua sendo a raiz do aplicativo
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Forja de Widgets',
      debugShowCheckedModeBanner: false, // Remove a faixinha de debug
      theme: ThemeData(
        // CORRIGIDO: Adicionado o "ColorScheme" antes do .fromSeed
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Aqui dizemos para o app começar direto na tela do Exercício!
      home: const CadastroHeroiTela(), 
    );
  }
}

// DAQUI PARA BAIXO ENTRA A SÉRIE DE EXERCÍCIOS DA GUILDA:

class CadastroHeroiTela extends StatefulWidget {
  const CadastroHeroiTela({super.key});

  @override
  State<CadastroHeroiTela> createState() => _CadastroHeroiTelaState();
}

class _CadastroHeroiTelaState extends State<CadastroHeroiTela> {
  
  // EXERCÍCIO 3: Controlador do campo de texto
  final TextEditingController controleHeroi = TextEditingController();

  // EXERCÍCIO 5: Lógica do SnackBar
  void mostrarAviso() {
    String nome = controleHeroi.text;

    final snackBar = SnackBar(
      content: Text("O Herói $nome acaba de nascer no servidor!"),
      backgroundColor: Colors.deepPurple,
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  @override
  void dispose() {
    controleHeroi.dispose(); // Limpa o controlador da memória
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    
    // EXERCÍCIO 1: Estrutura base (Scaffold e AppBar)
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cadastro de Heróis"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      
      // EXERCÍCIO 2: Organização vertical (Column)
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Ícone de escudo
            const Icon(
              Icons.shield, 
              size: 60, 
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 10),
            
            // Texto indicativo
            const Text(
              "Preencha seus dados",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // EXERCÍCIO 3: Campo de captura de texto
            TextField(
              controller: controleHeroi,
              decoration: const InputDecoration(
                labelText: "Nome do Herói",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // =======================================================
            // EXERCÍCIO 4 e 5: CORRIGIDO (O botão entra direto na lista)
            // =======================================================
            ElevatedButton(
              onPressed: mostrarAviso, 
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              child: const Text("REGISTRAR"),
            ),
          
          ],
        ),
      ),
    );
  }
}