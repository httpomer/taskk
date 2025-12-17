import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenA extends StatefulWidget {
  const ScreenA({super.key});

  @override
  State<ScreenA> createState() => _ScreenAState();
}

class _ScreenAState extends State<ScreenA> {
  @override
  void initState() {
    super.initState();
  }
  bool _popupShown = false;


  void _showCongratulationsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Congratulations🎉'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK', style: TextStyle(fontSize:18 ,fontWeight: FontWeight.bold,color: Colors.blue,),),
          ),
        ],
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final state = GoRouterState.of(context);
    final hasSavedData = state.extra != null &&
        (state.extra as Map)['hasSavedData'] == true;

    if (hasSavedData && !_popupShown) {
      _popupShown = true;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(seconds: 2), () {
          if (mounted) {
            _showCongratulationsDialog();
          }
        });
      });
    }
    return Scaffold(
      appBar: AppBar(
        centerTitle:true,
        title: const Text('Screen A', style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to Screen A',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => context.go('/screenB'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
              child: const Text('Go to Screen B', style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
