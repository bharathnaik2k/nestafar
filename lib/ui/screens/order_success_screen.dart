import 'package:flutter/material.dart';
import 'package:nestafar/ui/utils/app_colors.dart';

class OrderSuccessScreen extends StatelessWidget {
  static const routeName = '/order-success';
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Placed'),
        automaticallyImplyLeading: false,
        centerTitle: true,
        backgroundColor: AppColors.litegreenColor,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.check_circle_outline,
                size: 96,
                color: AppColors.greenColor,
              ),
              SizedBox(height: 90),
              Text(
                'Your order has been placed!',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox(height: 12),
              Text(
                'You will receive updates in the app. Thank you!',
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: 58,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.litegreenColor),
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
              context,
              '/',
              (r) => false,
            ),
            child: Text('Back to Home'),
          ),
        ),
      ),
    );
  }
}
