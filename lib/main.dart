import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'tela.dart';
import "tela2.dart";
import 'tela3.dart';

void main() {
  runApp(const MaterialApp(title: 'Lista', home: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lista',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          surface: AppColors.surface,
          error: AppColors.error,
        ),
      ),
      home: Scaffold(
        backgroundColor: Color(AppColors.background.value),
        appBar: AppBar(
          title: Text(
            'Controle de falta',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Color(AppColors.primary.value),
          centerTitle: true,
        ),
        body: ListView(
          children: [
            const SizedBox(height: 35),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => tela()),
                );
              },
              child: Card(
                color: Color(AppColors.primary.value),
                child: SizedBox(
                  height: 200,
                  child: Center(
                    child: Text(
                      'Area Umida',
                      style: TextStyle(fontSize: 24, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 35),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => tela2()),
                );
              },
              child: Card(
                color: Color(AppColors.primary.value),
                child: SizedBox(
                  height: 200,
                  child: Center(
                    child: Text(
                      'Dobra Manual',
                      style: TextStyle(fontSize: 24, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 35),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => tela3()),
                );
              },
              child: Card(
                color: Color(AppColors.primary.value),
                child: SizedBox(
                  height: 200,
                  child: Center(
                    child: Text(
                      'Calandra',
                      style: TextStyle(fontSize: 24, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
