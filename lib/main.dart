import 'package:crafty_bay/Services/network_caller/demo_client.dart';
import 'package:crafty_bay/app/app.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';

void main() {
  if (demoMode) {
    runWithClient(() => runApp(const CraftyBay()), () => demoClient);
  } else {
    runApp(const CraftyBay());
  }
}
