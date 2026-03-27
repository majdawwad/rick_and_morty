import 'package:flutter/material.dart';

/// Small coloured dot + label that reflects a character's alive/dead/unknown status.
class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({super.key, required this.status});

  Color _dotColor() {
    switch (status.toLowerCase()) {
      case 'alive':
        return const Color(0xFF97CE4C); // Slime green
      case 'dead':
        return const Color(0xFFE74C3C); // Red
      default:
        return const Color(0xFF9E9E9E); // Grey for "unknown"
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _dotColor();
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          status,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
              ),
        ),
      ],
    );
  }
}
