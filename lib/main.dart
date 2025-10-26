import 'package:expense_duel_app/bloc/duel_add_screen_bloc/bloc/duel_add_bloc.dart';
import 'package:expense_duel_app/bloc/duel_details_screen_bloc/bloc/duel_details_bloc.dart';
import 'package:expense_duel_app/bloc/duel_screen_bloc/duel_bloc.dart';
import 'package:expense_duel_app/bloc/expense_add_screen_bloc/bloc/expense_add_bloc.dart';
import 'package:expense_duel_app/firebase_options.dart';
import 'package:expense_duel_app/screens/home_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DuelBloc>(create: (context) => DuelBloc()),
        BlocProvider<DuelAddBloc>(create: (context) => DuelAddBloc()),
        BlocProvider<DuelDetailsBloc>(create: (context) => DuelDetailsBloc()),
        BlocProvider<ExpenseAddBloc>(create: (context) => ExpenseAddBloc()),
      ],
      child: MaterialApp(
        theme: ThemeData(
          fontFamily: 'Poppins',
          textTheme: TextTheme(
            titleLarge: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              fontSize: 22,
            ),
            titleMedium: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              color: Colors.white,
              fontSize: 20,
            ),
            bodyMedium: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              color: Colors.black,
              fontSize: 18,
            ),
            bodySmall: TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              color: Colors.black,
              fontSize: 16,
            ),
          ),
          canvasColor: Colors.blue,
          useMaterial3: true,
        ),
        home: Homescreen(),
      ),
    );
  }
}
