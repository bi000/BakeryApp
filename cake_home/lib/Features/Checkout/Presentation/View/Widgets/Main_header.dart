import 'package:flutter/material.dart';

class MainHeader extends StatelessWidget {
  final String? txt;
  const MainHeader({required this.txt, super.key});
  @override
  Widget build(BuildContext context) {
    final Swidth = MediaQuery.of(context).size.width;
    final small = Swidth <= 360;
    final med = Swidth > 360 && Swidth <= 600;
    return Padding(
      padding: EdgeInsetsGeometry.all(8),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              textAlign: TextAlign.left,
              txt ?? 'no',
              style: small
                  ? Theme.of(context).textTheme.titleSmall!.copyWith(
                      fontWeight: FontWeight.bold,
                    )
                  : med
                  ? Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                    )
                  : Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
            ),
          ),
          const SizedBox(height: 5),
          Divider(
            thickness: 1.5,
            endIndent: 2.0,
            indent: 2.0,
            color: const Color(0xFF4A3A3A).withValues(alpha: 0.5),
          ),
        ],
      ),
    );
  }
}
