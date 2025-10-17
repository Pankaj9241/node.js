import 'package:api_calling_new/provider_screen.dart';
import 'package:api_calling_new/show_data.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ProviderScreen>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("HomeScreen"),
        backgroundColor: Colors.greenAccent,
      ),
      body: Card(
        child: Container(
          height: 400,
          color: Colors.greenAccent,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: provider.userNAmeController,
                  decoration: InputDecoration(
                    labelText: "UserName",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: provider.emailController,
                  decoration: InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: provider.passwordController,
                  decoration: InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  provider.postToApi(context);
                },
                child: Text("submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
