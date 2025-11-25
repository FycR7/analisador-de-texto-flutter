import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart'; 
import 'viewmodels/cadastro_viewmodel.dart';
import 'viewmodels/login_viewmodel.dart';
import 'views/tela_login.dart';

void main() async {
  // Garante a inicialização dos bindings do Flutter
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializa o Hive (Banco de dados local)
  await Hive.initFlutter();
  
  // Abre a box principal antes de rodar o app para evitar erros de "Box not found"
  await Hive.openBox('usuariosBox');

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      // Injeção de dependências dos ViewModels
      providers: [
        ChangeNotifierProvider(create: (_) => CadastroViewModel()),
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
      ],
      child: MaterialApp(
        title: 'Analisador de Texto',
        // Remove a faixa de "Debug" do canto superior direito
        debugShowCheckedModeBanner: false,
        
        // --- Configuração do Tema Visual (Estilo do App) ---
        theme: ThemeData(
          // Define a cor primária como Vermelho
          primarySwatch: Colors.red,
          useMaterial3: true, // Habilita o Material Design 3
          scaffoldBackgroundColor: Colors.grey[100], // Fundo cinza claro para as telas
          
          // Estilo padrão da Barra Superior (AppBar)
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            elevation: 4,
            centerTitle: true,
            titleTextStyle: TextStyle(
              fontFamily: 'Roboto',
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          
          // Estilo padrão dos Campos de Texto (Input)
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Colors.grey[300]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: const BorderSide(color: Colors.red, width: 2),
            ),
            labelStyle: const TextStyle(color: Colors.grey),
          ),
          
          // Estilo padrão dos Botões (ElevatedButton)
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              textStyle: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
        
        // Tela inicial: Login (O usuário precisa logar para acessar a TelaPrincipal)
        home: TelaLogin(),
      ),
    );
  }
}