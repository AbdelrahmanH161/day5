import 'package:day5/model/prouduct_model.dart';
import 'package:flutter/material.dart';

class ProudectDetails extends StatelessWidget {
  const ProudectDetails({super.key});

  @override
  Widget build(BuildContext context) {
    ProuductModel _prouductModel =
        ModalRoute.of(context)!.settings.arguments as ProuductModel;

    return Scaffold(
      appBar: AppBar(title: Text(_prouductModel.name)),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 100,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(_prouductModel.imageurl),
              ),
            ),
          ),

          Column(
            children: [
              Text(_prouductModel.name),
              SizedBox(height: 5),
              Text(_prouductModel.dis),
              Text("${_prouductModel.price}"),
            ],
          ),
        ],
      ),
    );
  }
}
