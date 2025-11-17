import 'package:flutter/material.dart';
class CustomTitle extends StatelessWidget {
  const CustomTitle({
    super.key,
    required this.title, this.subtitle, required this.onTap, this.titlestyle, this.subtitlestyle
  });

  final String title;
  final String? subtitle;
  final Function()? onTap;
  final TextStyle? titlestyle;
  final TextStyle? subtitlestyle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: titlestyle??TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 17,
              ),
            ),
          ),
          InkWell(
            onTap: onTap,

            child: Text(
              subtitle??'',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
