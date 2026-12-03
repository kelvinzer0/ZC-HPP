/// Printer service placeholder — not yet implemented.
/// Will use unified_esc_pos_printer when integrated.
class PrinterService {
  PrinterService._();

  static final PrinterService _instance = PrinterService._();
  factory PrinterService() => _instance;

  /// Print a simple receipt
  Future<void> printReceipt({
    required String title,
    required List<String> lines,
    String? footer,
  }) async {
    // TODO: implement when printer dependency is added
    throw UnimplementedError('Printer service not yet available');
  }
}