import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController amountController = TextEditingController();
  Razorpay? razorpay;
  @override
  void initState() {
    super.initState();
    razorpay = Razorpay();
    razorpay?.on(Razorpay.EVENT_PAYMENT_SUCCESS, (PaymentSuccessResponse success,) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Payment done successfully ${success.paymentId}"),),
      );
    });
    razorpay?.on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse fail,) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("successfully error"),),
      );
    });
    razorpay?.on(Razorpay.EVENT_EXTERNAL_WALLET, (ExternalWalletResponse wallet,) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("successfully Wallet"),),
      );
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("RazorPay", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: amountController,
              decoration: InputDecoration(
                labelText: "Enter amount",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          ElevatedButton(onPressed: () {
            var amount=int.parse(amountController.text)*100;
            var options={
              'key': 'rzp_test_RD0BiIvkAPO6jt',
              'amount': "$amount",
              'name': 'Acme Corp.',
              'description': 'Fine T-Shirt',
              'prefill': {
                'contact': '8888888888',
                'email': 'test@razorpay.com'
              }
            };razorpay?.open(options);
          }, child: Text("pay now"),
          ),
        ]
      ),
    );
  }
}
