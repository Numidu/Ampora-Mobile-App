import 'package:electric_app/provider/app_provider.dart';
import 'package:electric_app/provider/user_provider.dart';
import 'package:electric_app/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart ';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ElECTRIC_APP());
}

class ElECTRIC_APP extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: MaterialApp(
        title: 'Electric App',
        theme: ThemeData(
          primarySwatch: Colors.green,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: const HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
