import 'package:flutter/material.dart';

class NavigatorTypeAuthWidget extends StatelessWidget {
  const NavigatorTypeAuthWidget({
    super.key,
    required this.title,
    required this.subTittle,
    this.onTap,
  });

  final String title;
  final String subTittle;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Color(0xff000000),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            subTittle,
            style: TextStyle(
              color: Color(0xff5F33E1),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
