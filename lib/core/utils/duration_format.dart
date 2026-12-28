/// Countdown formatting, kept from the old app.
///
/// Digits are Latin for now; Phase 3 (focus timer) localizes them for Bangla.
extension DurationFormat on Duration {
  /// `01:30:05` for an hour or more, `30:05` otherwise. Negative is clamped.
  String toClockString() {
    final total = isNegative ? Duration.zero : this;
    String two(int value) => value.toString().padLeft(2, '0');
    final minutes = two(total.inMinutes.remainder(60));
    final seconds = two(total.inSeconds.remainder(60));
    return total.inHours > 0
        ? '${two(total.inHours)}:$minutes:$seconds'
        : '$minutes:$seconds';
  }
}
