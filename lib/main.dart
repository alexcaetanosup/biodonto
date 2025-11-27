import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'constants.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Título do aplicativo que aparece no gerenciador de tarefas ou aba do navegador
      title: 'Biodonto - Clínica Odontológica',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Cor primária baseada na constante
        primaryColor: primaryColor,
        // Configuração de fonte padrão (usando a fonte padrão do Flutter, que é limpa)
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontFamily: 'Roboto', color: textColor),
          // Adicione outros estilos de texto conforme necessário
        ),
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: primaryColor)
            .copyWith(secondary: accentColor),
      ),
      home: const HomePage(),
    );
  }
}
// Final do arquivo lib/main.dart
