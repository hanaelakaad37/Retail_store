import 'package:flutter/material.dart';
class OngoingView extends StatefulWidget {
  const OngoingView({super.key});

  @override
  State<OngoingView> createState() => _OngoingViewState();
}

class _OngoingViewState extends State<OngoingView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: Center(child: Text("Ongoing")),
    );
  }
}
