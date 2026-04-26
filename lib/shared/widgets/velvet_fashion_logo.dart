import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/colors.dart';

class VelvetFashionLogo extends StatelessWidget {
  final double scale;

  const VelvetFashionLogo({super.key, this.scale = 1.0});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: scale,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // "Velvet" Line
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                'V',
                style: GoogleFonts.berkshireSwash(
                  fontSize: 52,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryPink,
                ),
              ),
              Text(
                'elvet',
                style: GoogleFonts.berkshireSwash(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
          // "Fashion" Line (Staggered/Indented slightly)
          Transform.translate(
            offset: const Offset(20, -10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  'F',
                  style: GoogleFonts.berkshireSwash(
                    fontSize: 52,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  'ashion',
                  style: GoogleFonts.berkshireSwash(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryPink,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Tagline
          Text(
            'Elegance in Every Thread',
            style: GoogleFonts.bellefair(
              fontSize: 20,
              color: AppColors.textDark,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}
