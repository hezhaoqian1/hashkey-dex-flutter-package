import 'package:flutter/material.dart';

class DexBackAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DexBackAppBar({
    this.title,
    this.onBack,
    this.toolbarHeight = 54,
    super.key,
  });

  final String? title;
  final VoidCallback? onBack;
  final double toolbarHeight;

  @override
  Size get preferredSize => Size.fromHeight(toolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.white,
      automaticallyImplyLeading: false,
      elevation: 0,
      toolbarHeight: toolbarHeight,
      leadingWidth: 58,
      leading: Padding(
        padding: const EdgeInsets.only(left: 14),
        child: SizedBox(
          width: 40,
          height: 40,
          child: Material(
            color: Colors.white.withValues(alpha: 0.9),
            shape: const CircleBorder(),
            shadowColor: const Color(0xFF18181B).withValues(alpha: 0.08),
            elevation: 2,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onBack ?? () => Navigator.of(context).maybePop(),
              child: const Center(
                child: Icon(Icons.arrow_back_ios_new, size: 18),
              ),
            ),
          ),
        ),
      ),
      title: title == null
          ? null
          : Text(
              title!,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF18181B),
              ),
            ),
      centerTitle: false,
      titleSpacing: title == null ? 0 : 6,
    );
  }
}
