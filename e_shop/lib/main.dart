import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import 'eshop_provider.dart';
import 'auth_page.dart';
import 'home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

 
  await Supabase.initialize(
    url: 'https://ormevhxrptfitczzvofz.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im9ybWV2aHhycHRmaXRjenp2b2Z6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njc2MjI4NDUsImV4cCI6MjA4MzE5ODg0NX0.i28g9osWDdLr44Z3Trb1E1CTq1Ss_JsmBR2SAoXxfo4',
  );

  runApp(
    ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MaterialApp(
        home: AuthCheck(),
        debugShowCheckedModeBanner: false,
      ),
    ),
  );
}

class AuthCheck extends StatelessWidget {
  const AuthCheck({super.key});
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: Supabase.instance.client.auth.onAuthStateChange,
      builder: (context, snapshot) {
        if (snapshot.data?.session != null) return const HomePage();
        return const AuthPage();
      },
    );
  }
}