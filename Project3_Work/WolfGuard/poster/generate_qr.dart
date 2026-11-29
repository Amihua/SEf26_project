import 'dart:io';
import 'dart:typed_data';

import 'package:qr/qr.dart';

const links = <String, String>{
  'repo': 'https://github.com/Amihua/SEf26_project',
  'forum': 'https://github.com/Amihua/SEf26_project/issues',
  'walkthrough': 'https://github.com/Amihua/SEf26_project/blob/main/Project2/docs/videos/WolfGuard%20Project3%20Walkthrough.webm',
};

void main() {
  final assetDirectory = Directory.fromUri(Platform.script.resolve('assets/'))
    ..createSync(recursive: true);
  final rawDirectory = Directory.fromUri(
    Directory.systemTemp.uri.resolve('wolfguard_qr_raw/'),
  )..createSync(recursive: true);

  for (final entry in links.entries) {
    final code = QrCode.fromData(
      data: entry.value,
      errorCorrectLevel: QrErrorCorrectLevel.M,
    );
    final image = QrImage(code);
    final quietModules = 4;
    final fullSize = image.moduleCount + quietModules * 2;
    final buffer = StringBuffer()
      ..writeln('<?xml version="1.0" encoding="UTF-8"?>')
      ..writeln(
        '<svg xmlns="http://www.w3.org/2000/svg" '
        'width="${fullSize * 10}" height="${fullSize * 10}" '
        'viewBox="0 0 $fullSize $fullSize" shape-rendering="crispEdges">',
      )
      ..writeln('<rect width="100%" height="100%" fill="#ffffff"/>')
      ..writeln('<g fill="#07111f">');

    for (var row = 0; row < image.moduleCount; row++) {
      for (var column = 0; column < image.moduleCount; column++) {
        if (image.isDark(row, column)) {
          buffer.writeln(
            '<rect x="${column + quietModules}" '
            'y="${row + quietModules}" width="1" height="1"/>',
          );
        }
      }
    }
    buffer
      ..writeln('</g>')
      ..writeln('</svg>');

    File.fromUri(assetDirectory.uri.resolve('qr_${entry.key}.svg'))
        .writeAsStringSync(buffer.toString());

    const pixelsPerModule = 12;
    final pixelSize = fullSize * pixelsPerModule;
    final pixels = Uint8List(pixelSize * pixelSize)
      ..fillRange(0, pixelSize * pixelSize, 255);
    for (var row = 0; row < image.moduleCount; row++) {
      for (var column = 0; column < image.moduleCount; column++) {
        if (!image.isDark(row, column)) continue;
        final firstY = (row + quietModules) * pixelsPerModule;
        final firstX = (column + quietModules) * pixelsPerModule;
        for (var y = firstY; y < firstY + pixelsPerModule; y++) {
          final offset = y * pixelSize + firstX;
          pixels.fillRange(offset, offset + pixelsPerModule, 0);
        }
      }
    }
    File.fromUri(rawDirectory.uri.resolve('qr_${entry.key}.gray'))
        .writeAsBytesSync(pixels);
  }
}
