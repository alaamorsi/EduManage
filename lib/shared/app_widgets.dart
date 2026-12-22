import 'package:flutter/material.dart';
import 'package:mr_mm/shared/app_colors.dart';

/// The app mark and name, used on home, opening and account screens.
class BrandMark extends StatelessWidget {
  final double size;

  const BrandMark({super.key, this.size = 24});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.fact_check_outlined,
            size: size * 1.15, color: context.colors.accent),
        SizedBox(width: size * 0.35),
        Flexible(
          child: Text(
            'EduManage',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.text.titleLarge!.copyWith(fontSize: size * 0.85),
          ),
        ),
      ],
    );
  }
}

/// A white (or raised) surface with a hairline edge. Ink effects stay inside.
class AppCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? color;

  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppRadius.card);
    return Material(
      color: color ?? context.colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: color == null
            ? BorderSide(color: context.colors.hairline)
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// "1 note", "4 notes"
String countOf(int count, String noun) =>
    '$count $noun${count == 1 ? '' : 's'}';

/// Up to two initials: "Student A" gives "SA".
String initialsOf(String name) {
  final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
  if (words.isEmpty) return '?';
  final first = words.first.characters.first;
  final last = words.length > 1 ? words.last.characters.first : '';
  return (first + last).toUpperCase();
}

/// Initials on a tint that gets deeper from primary to secondary stage.
class InitialsAvatar extends StatelessWidget {
  final String name;
  final String stage;
  final double size;

  const InitialsAvatar({
    super.key,
    required this.name,
    required this.stage,
    this.size = 44,
  });

  @override
  Widget build(BuildContext context) {
    final lower = stage.toLowerCase();
    final tone = lower.startsWith('secondary')
        ? 2
        : lower.startsWith('middle')
            ? 1
            : 0;
    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: context.colors.avatarFill[tone],
        ),
        child: Text(
          initialsOf(name),
          textScaler: TextScaler.noScaling,
          style: context.text.titleSmall!.copyWith(
            fontSize: size * 0.34,
            height: 1,
            color: context.colors.avatarInk[tone],
          ),
        ),
      ),
    );
  }
}

/// An icon on one of the avatar tints, for things that have no initials.
class IconBadge extends StatelessWidget {
  final IconData icon;
  final int tone;
  final double size;

  const IconBadge(
      {super.key, required this.icon, required this.tone, this.size = 40});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: context.colors.avatarFill[tone],
        borderRadius: BorderRadius.circular(AppRadius.small),
      ),
      child: Icon(icon,
          size: size * 0.48, color: context.colors.avatarInk[tone]),
    );
  }
}
