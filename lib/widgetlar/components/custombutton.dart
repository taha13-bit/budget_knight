import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String etiket;
  final VoidCallback? onTap;
  final IconData? ikon;
  final Color? renk;
  final bool aktif;

  const CustomButton({
    super.key,
    required this.etiket,
    this.onTap,
    this.ikon,
    this.renk,
    this.aktif = true,
  });

  @override
  Widget build(BuildContext context) {
    final etkin = aktif && onTap != null;
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: etkin ? onTap : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: renk,
          foregroundColor: renk != null ? Colors.white : null,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: ikon != null ? Icon(ikon, size: 20) : const SizedBox.shrink(),
        label: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            etiket,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
