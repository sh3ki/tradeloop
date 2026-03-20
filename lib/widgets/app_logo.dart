import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final bool showText;
  final bool lightText;
  final bool whiteBackground;

  const AppLogo({
    super.key,
    this.size = 48,
    this.showText = true,
    this.lightText = false,
    this.whiteBackground = true,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: whiteBackground ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(size * 0.28),
            boxShadow: whiteBackground
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : null,
          ),
          padding: EdgeInsets.all(size * 0.15),
          child: Image.asset('assets/images/tradeloop logo.png',
              fit: BoxFit.contain),
        ),
        if (showText) ...[
          SizedBox(width: size * 0.25),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('TradeLoop',
                  style: TextStyle(
                      color: lightText ? Colors.white : AppTheme.textPrimary,
                      fontSize: size * 0.31,
                      fontWeight: FontWeight.w800,
                      height: 1.1)),
              Text('Swap. Sell. Upgrade.',
                  style: TextStyle(
                      color:
                          lightText ? Colors.white70 : AppTheme.textSecondary,
                      fontSize: size * 0.2,
                      fontWeight: FontWeight.w500,
                      height: 1.15)),
            ],
          ),
        ],
      ],
    );
  }
}
