import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:web_rct/views/call_pages.dart';
import 'package:web_rct/view_model/call_viewmodel.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CallViewModel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: true,
        title: 'WebRCT',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const CallPages(),
      ),
    );
  }
}
