import 'package:flutter/material.dart';

class OTPInputWidget extends StatefulWidget {
  final int fields;
  const OTPInputWidget({super.key, this.fields = 4});

  @override
  _OTPInputWidgetState createState() => _OTPInputWidgetState();
}

class _OTPInputWidgetState extends State<OTPInputWidget> {
  late final List<TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(widget.fields, (_) => TextEditingController());
  }

  String get otpCode => _controllers.map((c) => c.text).join();

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.fields, (index) {
        return Container(
          width: MediaQuery.of(context).size.width * 0.15,
          margin: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            controller: _controllers[index],
            keyboardType: TextInputType.number,
            maxLength: 4,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20),
            decoration: InputDecoration(
              counterText: "",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
            ),
            onChanged: (value) {
              if (value.length == 1 && index < widget.fields - 1) {
                FocusScope.of(context).nextFocus();
              } else if (value.isEmpty && index > 0) {
                FocusScope.of(context).previousFocus();
              }
              setState(() {});
            },
          ),
        );
      }),
    );
  }
}