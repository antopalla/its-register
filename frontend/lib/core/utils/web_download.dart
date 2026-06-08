// ignore: avoid_web_libraries_in_flutter
// ignore: deprecated_member_use
import 'dart:html' as html;
import 'dart:typed_data';

/// Innesca il download di un file nel browser.
///
/// Crea un Blob dall'array di byte, genera un object URL temporaneo,
/// simula il click di un AnchorElement con l'attributo `download` e
/// poi revoca l'URL per liberare memoria.
void downloadFileBrowser(List<int> bytes, String filename) {
  final uint8 = Uint8List.fromList(bytes);
  final blob = html.Blob([uint8]);
  final url = html.Url.createObjectUrlFromBlob(blob);
  html.AnchorElement(href: url)
    ..setAttribute('download', filename)
    ..click();
  html.Url.revokeObjectUrl(url);
}
