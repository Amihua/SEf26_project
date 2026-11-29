import 'dart:convert';
import 'dart:io';

void main(List<String> arguments) {
  final source = File(
    arguments.isEmpty ? 'WolfGuard_Project3_Poster.svg' : arguments.first,
  ).absolute;
  final output = File(
    arguments.length < 2
        ? '/tmp/WolfGuard_Project3_Poster.embedded.svg'
        : arguments[1],
  ).absolute;
  final assetPattern = RegExp(r'xlink:href="([^"#]+\.(?:png|svg))"');
  final embedded = source.readAsStringSync().replaceAllMapped(assetPattern, (
    match,
  ) {
    final relativePath = match.group(1)!;
    final asset = File.fromUri(source.parent.uri.resolve(relativePath));
    final mime = relativePath.endsWith('.svg') ? 'image/svg+xml' : 'image/png';
    final encoded = base64Encode(asset.readAsBytesSync());
    return 'xlink:href="data:$mime;base64,$encoded"';
  });
  output.writeAsStringSync(embedded);
  stdout.writeln(output.path);
}
