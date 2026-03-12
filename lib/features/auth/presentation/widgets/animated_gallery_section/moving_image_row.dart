import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../models/gallery_image_item.dart';
import 'gallery_card.dart';

class MovingImageRow extends StatefulWidget {
  const MovingImageRow({super.key, required this.items, this.reverse = false});

  final List<GalleryImageItem> items;
  final bool reverse;

  @override
  State<MovingImageRow> createState() => _MovingImageRowState();
}

class _MovingImageRowState extends State<MovingImageRow>
    with SingleTickerProviderStateMixin {
  late final ScrollController _scrollController;
  late final Ticker _ticker;
  late List<GalleryImageItem> _displayItems;

  static const double _pixelsPerSecond = 25.0;
  Duration _lastElapsed = Duration.zero;
  static const int _trimThresholdMultiplier = 5;
  static const int _appendTriggerFromEnd = 1;
  double get _gap => 7.0.w;

  double get _setWidth {
    double total = 0;
    for (final item in widget.items) {
      total += item.width.w + _gap;
    }
    return total;
  }

  double _getHighestDisplayItem() {
    double highest = 0;
    for (final item in _displayItems) {
      if (item.height > highest) {
        highest = item.height;
      }
    }
    return highest;
  }

  int get _trimThreshold => (widget.items.length * _trimThresholdMultiplier);

  @override
  void initState() {
    super.initState();
    _displayItems = [...widget.items, ...widget.items];
    _scrollController = ScrollController();
    _ticker = createTicker(_tick);
    WidgetsBinding.instance.addPostFrameCallback((_) => _startScrolling());
  }

  void _startScrolling() {
    _ticker.start();
  }

  void _tick(Duration elapsed) {
    if (!_scrollController.hasClients) return;

    final delta = (elapsed - _lastElapsed).inMilliseconds;
    _lastElapsed = elapsed;

    final distance = (delta / 1000.0) * _pixelsPerSecond;

    _scrollController.jumpTo(_scrollController.offset + distance);
    _maybeTrimFront();
  }

  void _maybeTrimFront() {
    if (_displayItems.length <= _trimThreshold) return;
    _displayItems.removeRange(0, widget.items.length);
    _scrollController.jumpTo(_scrollController.offset - _setWidth);
  }

  void _appendSet() {
    setState(() => _displayItems.addAll(widget.items));
  }

  @override
  void dispose() {
    _ticker.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _getHighestDisplayItem().h,
      child: ListView.separated(
        reverse: widget.reverse,
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _displayItems.length,
        separatorBuilder: (context, index) => SizedBox(width: _gap),
        itemBuilder: (context, index) {
          final isLastItem =
              index == _displayItems.length - _appendTriggerFromEnd;
          if (isLastItem) {
            WidgetsBinding.instance.addPostFrameCallback((_) => _appendSet());
          }
          return GalleryCard(item: _displayItems[index]);
        },
      ),
    );
  }
}
