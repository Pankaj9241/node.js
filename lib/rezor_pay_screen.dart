import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class RazorPayScreen extends StatefulWidget {
  const RazorPayScreen({super.key});

  @override
  State<RazorPayScreen> createState() => _RazorPayScreenState();
}

class _RazorPayScreenState extends State<RazorPayScreen> {
Razorpay? razorpay;
TextEditingController idController=TextEditingController();
  @override
  void initState() {
    super.initState();
      razorpay =Razorpay();
      razorpay?.on(Razorpay.EVENT_PAYMENT_SUCCESS,(PaymentSuccessResponse successful){
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Payment Successfully")));
      });
      razorpay?.on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse error){
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Payment error")));
      });
      razorpay?.on(Razorpay.EVENT_EXTERNAL_WALLET, (ExternalWalletResponse wallet){
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("payment wallet")));
      });

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("RazorPayScreen",style: TextStyle(color: Colors.white),),backgroundColor: Colors.greenAccent,),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(controller: idController,decoration: InputDecoration(labelText: "Add Amount",border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
          ),
          ElevatedButton(onPressed: () {
            var amount=int.parse(idController.text)*100;
            var options = {
              'key': 'rzp_test_RD0BiIvkAPO6jt',
              'amount': amount,
              'name': 'Acme Corp.',
              'description': 'Fine T-Shirt',
              'prefill': {
                'contact': '8888888888',
                'email': 'test@razorpay.com'
              }
            };
            razorpay?.open(options);
         }, child: Text("submit")
          ),
        ],
      ),
    );
  }
}
