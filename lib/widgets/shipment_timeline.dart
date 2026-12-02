import 'package:flutter/material.dart';

/// One step of a shipment timeline.
class TimelineStep {
  final IconData icon;
  final String label;
  final String date;
  final bool completed;

  const TimelineStep({
    required this.icon,
    required this.label,
    required this.date,
    required this.completed,
  });
}

/// Horizontal icon timeline shared by incoming and outgoing order cards.
class ShipmentTimeline extends StatelessWidget {
  final List<TimelineStep> steps;

  const ShipmentTimeline({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < steps.length; i++)
          Expanded(
            child: _Step(
              step: steps[i],
              isFirst: i == 0,
              isLast: i == steps.length - 1,
            ),
          ),
      ],
    );
  }
}

class _Step extends StatelessWidget {
  final TimelineStep step;
  final bool isFirst;
  final bool isLast;

  const _Step({
    required this.step,
    required this.isFirst,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final active = step.completed ? Colors.black : Colors.grey;
    final line = step.completed ? active : Colors.grey.withValues(alpha: 0.5);

    Widget segment(bool show) => Expanded(
      child: show ? Container(height: 2, color: line) : const SizedBox(),
    );

    return Column(
      children: [
        Row(
          children: [
            segment(!isFirst),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: active, width: 2),
              ),
              child: Icon(step.icon, color: active),
            ),
            segment(!isLast),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          step.label,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 10, color: active),
        ),
        Text(
          step.date,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 10, color: active),
        ),
      ],
    );
  }
}
