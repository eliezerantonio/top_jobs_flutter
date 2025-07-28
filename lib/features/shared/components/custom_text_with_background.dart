import 'package:flutter/material.dart';
import 'package:top_jobs_flutter/features/shared/components/custom_text.dart';

class CustomTextWithBackground extends StatelessWidget {
  const CustomTextWithBackground({
    required this.description,
    this.color,
    super.key,
  });

  final String description;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: EdgeInsets.all(10),
      padding: EdgeInsets.all(6),

      decoration: BoxDecoration(
        color: color ?? Color(0xff2d2f32),

        borderRadius: BorderRadius.circular(8),
      ),
      child: CustomText(description),
    );
  }
}
