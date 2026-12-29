/// Keeps at most [budget] of [sorted], spread evenly across the whole list
/// (always the first and the last), so a tight budget stretches the
/// cadence instead of ending the day early.
List<int> thinEvenly(List<int> sorted, int budget) {
  if (sorted.length <= budget) return sorted;
  if (budget <= 0) return const [];
  if (budget == 1) return [sorted.first];
  final last = sorted.length - 1;
  return [
    for (var i = 0; i < budget; i++) sorted[(i * last / (budget - 1)).round()],
  ];
}
