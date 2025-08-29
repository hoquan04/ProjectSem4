import 'package:flutter/material.dart';

class AppBackHandler extends StatefulWidget {
  final Widget child;

  const AppBackHandler({super.key, required this.child});

  @override
  State<AppBackHandler> createState() => _AppBackHandlerState();
}

class _AppBackHandlerState extends State<AppBackHandler> {
  DateTime? _lastPressed;

  Future<bool> _onWillPop() async {
    final canPop = Navigator.of(context).canPop();
    if (canPop) return true;

    final now = DateTime.now();
    if (_lastPressed == null || now.difference(_lastPressed!) > const Duration(seconds: 2)) {
      _lastPressed = now;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nhấn lần nữa để thoát ứng dụng'),
          duration: Duration(seconds: 2),
        ),
      );
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: widget.child,
    );
  }
}
