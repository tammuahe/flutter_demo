import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Lottie.network(
        'https://lottie.host/9dbd1032-6366-49e9-847f-3c0569d29cc1/gcDqMe5UYa.lottie',
      ),
    );
  }
}
