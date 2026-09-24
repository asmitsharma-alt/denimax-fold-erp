import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class NewOrderIntent extends Intent {
  const NewOrderIntent();
}

class PrintIntent extends Intent {
  const PrintIntent();
}

class SearchIntent extends Intent {
  const SearchIntent();
}

class EscapeIntent extends Intent {
  const EscapeIntent();
}

class DeXKeyboardShortcuts extends StatelessWidget {
  final Widget child;
  final VoidCallback? onNewOrder;
  final VoidCallback? onPrint;
  final VoidCallback? onSearch;
  final VoidCallback? onEscape;

  const DeXKeyboardShortcuts({
    super.key,
    required this.child,
    this.onNewOrder,
    this.onPrint,
    this.onSearch,
    this.onEscape,
  });

  @override
  Widget build(BuildContext context) {
    return Shortcuts(
      shortcuts: <ShortcutActivator, Intent>{
        LogicalKeySet(LogicalKeyboardKey.control, LogicalKeyboardKey.keyN): const NewOrderIntent(),
        LogicalKeySet(LogicalKeyboardKey.control, LogicalKeyboardKey.keyP): const PrintIntent(),
        LogicalKeySet(LogicalKeyboardKey.control, LogicalKeyboardKey.keyF): const SearchIntent(),
        LogicalKeySet(LogicalKeyboardKey.escape): const EscapeIntent(),
      },
      child: Actions(
        actions: <Type, Action<Intent>>{
          NewOrderIntent: CallbackAction<NewOrderIntent>(
            onInvoke: (intent) => onNewOrder?.call(),
          ),
          PrintIntent: CallbackAction<PrintIntent>(
            onInvoke: (intent) => onPrint?.call(),
          ),
          SearchIntent: CallbackAction<SearchIntent>(
            onInvoke: (intent) => onSearch?.call(),
          ),
          EscapeIntent: CallbackAction<EscapeIntent>(
            onInvoke: (intent) => onEscape?.call(),
          ),
        },
        child: Focus(
          autofocus: true,
          child: child,
        ),
      ),
    );
  }
}
