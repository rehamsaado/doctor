import 'package:flutter/material.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  final Function(int index)? onTap;
  final int currentIndex;

  const CustomBottomNavigationBar({
    super.key,
    this.onTap,
    this.currentIndex = 0,
  });

  @override
  State<CustomBottomNavigationBar> createState() => _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.currentIndex;
  }

  @override
  Widget build(BuildContext context) {
    final navItems = [
      Icons.home_rounded,
      Icons.favorite_rounded,
      Icons.menu_book_rounded,
      Icons.chat_bubble_rounded,
    ];

    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(navItems.length, (index) {
          final isSelected = _selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() => _selectedIndex = index);
              if (widget.onTap != null) widget.onTap!(index);
            },
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 50,
              height: 50,
              alignment: Alignment.center,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: isSelected ? 48 : 24,
                height: isSelected ? 48 : 24,
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF00C853) : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  navItems[index],
                  size: isSelected ? 24 : 22,
                  color: isSelected ? Colors.white : const Color(0xFF8C98A8),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}