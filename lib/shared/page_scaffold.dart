import 'package:flutter/material.dart';
import 'package:mr_mm/shared/app_colors.dart';

const double _maxWidth = 640;

/// Keeps lines readable on tablets and in the browser.
class PageWidth extends StatelessWidget {
  final Widget child;

  const PageWidth({super.key, required this.child});

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxWidth),
          child: child,
        ),
      );
}

/// Every screen below home. [onBack] runs for the back button in the app bar
/// and for the system back gesture.
class PageScaffold extends StatelessWidget {
  final String title;
  final VoidCallback onBack;
  final Widget body;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  const PageScaffold({
    super.key,
    required this.title,
    required this.onBack,
    required this.body,
    this.actions,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: IconButton(
          tooltip: 'Back',
          icon: const Icon(Icons.arrow_back),
          onPressed: onBack,
        ),
        title: Text(title),
        actions: actions,
      ),
      body: WillPopScope(
        onWillPop: () async {
          onBack();
          return true;
        },
        child: SafeArea(child: PageWidth(child: body)),
      ),
      floatingActionButton: floatingActionButton,
    );
  }
}

/// The add button of the list screens.
class AddButton extends StatelessWidget {
  final String tooltip;
  final VoidCallback onPressed;
  final bool loading;

  const AddButton({
    super.key,
    required this.tooltip,
    required this.onPressed,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      tooltip: tooltip,
      child: loading
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(
                  strokeWidth: 2.5, color: AppColors.onAccent),
            )
          : const Icon(Icons.add, size: 28),
    );
  }
}
