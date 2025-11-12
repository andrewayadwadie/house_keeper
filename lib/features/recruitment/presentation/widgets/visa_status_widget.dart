import 'package:flutter/material.dart';

class VisaStatusBottomSheet extends StatelessWidget {
  const VisaStatusBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "حالة التأشيرة",
              style: TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Divider(),
          ListTile(
            title: const Text(
              "صادرة",
              textDirection: TextDirection.rtl,
              style: TextStyle(fontSize: 16.0),
            ),
            onTap: () {
              Navigator.pop(context, true);
            },
          ),
          ListTile(
            title: const Text(
              "غير صادرة",
              textDirection: TextDirection.rtl,
              style: TextStyle(fontSize: 16.0),
            ),
            onTap: () {
              Navigator.pop(context, false);
            },
          ),
        ],
      ),
    );
  }
}
