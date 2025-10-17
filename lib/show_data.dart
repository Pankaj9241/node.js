import 'package:api_calling_new/provider_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ShowData extends StatefulWidget {
  const ShowData({super.key});

  @override
  State<ShowData> createState() => _ShowDataState();
}

class _ShowDataState extends State<ShowData> {
  @override
  void initState() {
    super.initState();
    var provider=Provider.of<ProviderScreen>(context,listen: false).getToApi();
    provider;
  }
  @override
  Widget build(BuildContext context) {
    var provider=Provider.of<ProviderScreen>(context);
    return Consumer<ProviderScreen>(builder: (context, value, child) {
      return ListView.builder(
        itemCount: value.add.length,
        itemBuilder: (context, index) {
          var indexBase=value.add[index];
          return ListTile(
            title: Column(
              children: [
                Text(indexBase.userName),
                Text(indexBase.email),
                Text(indexBase.password),
              ],
            ),
          );


        },);
    },);
  }
}
