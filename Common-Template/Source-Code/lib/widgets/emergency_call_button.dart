import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyCallButton extends StatelessWidget {
  const EmergencyCallButton({
    this.expanded = true,
    super.key,
  });

  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final button = FilledButton.icon(
      onPressed: () => showEmergencyConfirmation(context),
      icon: const Icon(Icons.call_rounded),
      label: const Text('Call emergency services · 112'),
      style: FilledButton.styleFrom(
        backgroundColor: const Color(0xFFC93643),
        foregroundColor: Colors.white,
        minimumSize: const Size(0, 52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
    return expanded ? SizedBox(width: double.infinity, child: button) : button;
  }
}

Future<void> showEmergencyConfirmation(BuildContext context) async {
  final shouldCall = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      icon: const Icon(Icons.warning_amber_rounded, color: Color(0xFFC93643)),
      title: const Text('Call emergency services?'),
      content: const Text(
        'This will open your phone dialer for India’s emergency number 112. '
        'Call only if someone needs urgent help.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          style:
              FilledButton.styleFrom(backgroundColor: const Color(0xFFC93643)),
          onPressed: () => Navigator.pop(dialogContext, true),
          child: const Text('Continue to call'),
        ),
      ],
    ),
  );
  if (shouldCall != true || !context.mounted) return;

  try {
    final opened = await launchUrl(
      Uri(scheme: 'tel', path: '112'),
      mode: LaunchMode.externalApplication,
    );
    if (!opened && context.mounted) {
      _showDialerUnavailable(context);
    }
  } on PlatformException {
    if (context.mounted) _showDialerUnavailable(context);
  }
}

void _showDialerUnavailable(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text('Could not open the dialer. Please call 112 directly.'),
    ),
  );
}
