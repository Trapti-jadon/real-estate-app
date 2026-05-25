import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:real_estate_app/modules/client/controllers/client_property_detail_controller.dart';

class ClientPropertyDetailView extends GetView<ClientPropertyDetailController> {
  const ClientPropertyDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(title: Text('Property Detail')),
      body: Center(
        child: Text('Property ID: ${controller.propertyId}'),
      ),
    );
  }
}
