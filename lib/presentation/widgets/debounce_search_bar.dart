import 'dart:async';
import 'package:flutter/material.dart';

/// A reusable search bar widget with debounce functionality.
/// 
/// Delays search execution until the user stops typing for the specified
/// [debounceDuration], reducing unnecessary API calls.
class DebounceSearchBar extends StatefulWidget {
  /// Callback triggered when search query changes (after debounce delay)
  final ValueChanged<String> onSearch;

  /// Callback triggered when the search is cleared
  final VoidCallback? onClear;

  /// Duration to wait after user stops typing before triggering search
  final Duration debounceDuration;

  /// Hint text displayed in the search field
  final String hintText;

  /// Whether the search bar is expanded (visible) or collapsed
  final bool isExpanded;

  /// Callback triggered when expand/collapse state changes
  final ValueChanged<bool>? onExpandChanged;

  const DebounceSearchBar({
    super.key,
    required this.onSearch,
    this.onClear,
    this.debounceDuration = const Duration(milliseconds: 500),
    this.hintText = 'Search movies...',
    this.isExpanded = false,
    this.onExpandChanged,
  });

  @override
  State<DebounceSearchBar> createState() => _DebounceSearchBarState();
}

class _DebounceSearchBarState extends State<DebounceSearchBar> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounceTimer;
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.isExpanded;
  }

  @override
  void didUpdateWidget(DebounceSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isExpanded != widget.isExpanded) {
      _isExpanded = widget.isExpanded;
    }
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(widget.debounceDuration, () {
      if (query.trim().isNotEmpty) {
        widget.onSearch(query.trim());
      }
    });
  }

  void _clearSearch() {
    _controller.clear();
    _debounceTimer?.cancel();
    widget.onClear?.call();
  }

  void _toggleExpanded() {
    setState(() {
      _isExpanded = !_isExpanded;
      if (!_isExpanded) {
        _clearSearch();
      }
    });
    widget.onExpandChanged?.call(_isExpanded);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      width: _isExpanded ? 250 : 48,
      height: 48,
      decoration: BoxDecoration(
        color: _isExpanded 
            ? Colors.white.withValues(alpha: 0.1) 
            : Colors.transparent,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          // Search icon / toggle button
          IconButton(
            icon: Icon(
              _isExpanded ? Icons.close : Icons.search,
              color: Colors.white,
            ),
            onPressed: _toggleExpanded,
          ),
          // Expandable search field
          if (_isExpanded)
            Expanded(
              child: TextField(
                controller: _controller,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: widget.hintText,
                  hintStyle: TextStyle(
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  suffixIcon: _controller.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, color: Colors.white70),
                          onPressed: _clearSearch,
                        )
                      : null,
                ),
                onChanged: _onSearchChanged,
                onSubmitted: (query) {
                  if (query.trim().isNotEmpty) {
                    _debounceTimer?.cancel();
                    widget.onSearch(query.trim());
                  }
                },
              ),
            ),
        ],
      ),
    );
  }
}
