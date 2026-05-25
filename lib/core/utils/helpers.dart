/// General-purpose helpers.
class Helpers {
  Helpers._();

  static String formatCurrency(double amount, {String symbol = '\$'}) {
    return '$symbol${amount.toStringAsFixed(0)}';
  }
}
