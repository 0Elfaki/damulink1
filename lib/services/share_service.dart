import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/widgets.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Captures a widget (via its RepaintBoundary GlobalKey) as a PNG image
/// and opens the device's native share sheet with that image attached.
class ShareService {
  ShareService._();

  static Future<void> shareWidgetAsImage(
    GlobalKey boundaryKey, {
    String text = '',
    String fileName = 'damulink_share.png',
  }) async {
    final boundary =
        boundaryKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return;

    // Wait a frame in case the widget just became visible/laid out.
    await Future.delayed(const Duration(milliseconds: 20));

    final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
    final ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) return;
    final Uint8List pngBytes = byteData.buffer.asUint8List();

    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/$fileName');
    await file.writeAsBytes(pngBytes, flush: true);

    await Share.shareXFiles([XFile(file.path)], text: text);
  }
}
