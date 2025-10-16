import 'package:flutter/material.dart';
import 'package:loading_indicator/loading_indicator.dart';

class AppLoader extends StatelessWidget {
  const AppLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 70,
        height: 70,
        child: LoadingIndicator(
          indicatorType: Indicator.ballClipRotateMultiple,
          colors: const [Colors.orange, Colors.green, Colors.blue],
          strokeWidth: 2,
        ),
      ),
    );
  }
}