import 'package:flutter/material.dart';

class CrabMascot extends StatelessWidget {
  final double size;
  final bool waving;
  final bool celebrating;
  
  const CrabMascot({
    super.key,
    this.size = 100,
    this.waving = false,
    this.celebrating = false,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/grub.png',
      width: size,
      height: size,
      errorBuilder: (context, error, stackTrace) {
        // Fallback to network image if asset is not found
        return Image.network(
          'https://hebbkx1anhila5yf.public.blob.vercel-storage.com/grub-qpY55KVpB9bx9OWSbzsAXqWQzLCLaD.png',
          width: size,
          height: size,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                color: const Color(0xFFFF5400).withOpacity(0.1),
                borderRadius: BorderRadius.circular(size / 2),
              ),
              child: Icon(
                Icons.emoji_emotions,
                size: size * 0.6,
                color: const Color(0xFFFF5400),
              ),
            );
          },
        );
      },
    );
  }
}
