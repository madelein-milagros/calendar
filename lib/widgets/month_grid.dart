import 'package:flutter/material.dart';

import '../app_colors.dart';

class MonthGrid extends StatelessWidget {
  final DateTime selectedDate;
  final ValueChanged<DateTime> onDayTap;

  const MonthGrid({
    super.key,
    required this.selectedDate,
    required this.onDayTap,
  });

  @override
  Widget build(BuildContext context) {
    final year = selectedDate.year;
    final month = selectedDate.month;
    final firstOfMonth = DateTime(year, month, 1);
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final leadingEmpty = firstOfMonth.weekday - 1;

    final today = DateTime.now();

    return Column(
      children: List.generate(6, (row) {
        return SizedBox(
          height: 44,
          child: Row(
            children: List.generate(7, (col) {
              final cellIndex = row * 7 + col;
              final dayOffset = cellIndex - leadingEmpty + 1;

              late final DateTime cellDate;
              late final int displayNumber;
              late final bool isCurrentMonth;

              if (dayOffset < 1) {
                final prev = DateTime(year, month, 0);
                displayNumber = prev.day + dayOffset;
                cellDate = DateTime(prev.year, prev.month, displayNumber);
                isCurrentMonth = false;
              } else if (dayOffset > daysInMonth) {
                displayNumber = dayOffset - daysInMonth;
                cellDate = DateTime(year, month + 1, displayNumber);
                isCurrentMonth = false;
              } else {
                displayNumber = dayOffset;
                cellDate = DateTime(year, month, dayOffset);
                isCurrentMonth = true;
              }

              final isSelected = cellDate.year == selectedDate.year &&
                  cellDate.month == selectedDate.month &&
                  cellDate.day == selectedDate.day;
              final isToday = cellDate.year == today.year &&
                  cellDate.month == today.month &&
                  cellDate.day == today.day;

              return Expanded(
                child: _DayCell(
                  number: displayNumber,
                  isCurrentMonth: isCurrentMonth,
                  isSelected: isSelected,
                  isToday: isToday,
                  onTap: () => onDayTap(cellDate),
                ),
              );
            }),
          ),
        );
      }),
    );
  }
}

class _DayCell extends StatelessWidget {
  final int number;
  final bool isCurrentMonth;
  final bool isSelected;
  final bool isToday;
  final VoidCallback onTap;

  const _DayCell({
    required this.number,
    required this.isCurrentMonth,
    required this.isSelected,
    required this.isToday,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color textColor;
    if (isSelected) {
      textColor = AppColors.textDark;
    } else if (!isCurrentMonth) {
      textColor = Colors.white.withOpacity(0.25);
    } else if (isToday) {
      textColor = AppColors.primary;
    } else {
      textColor = Colors.white;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Center(
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isSelected ? AppColors.primary : Colors.transparent,
            border: !isSelected && isToday
                ? Border.all(color: AppColors.primary, width: 1.5)
                : null,
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.4),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            '$number',
            style: TextStyle(
              color: textColor,
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}