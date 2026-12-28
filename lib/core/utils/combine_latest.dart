import 'dart:async';

/// Emits [combine] of the latest values once both streams have emitted, and
/// again whenever either emits. Errors from either stream pass through.
Stream<R> combineLatest2<A, B, R>(
  Stream<A> a,
  Stream<B> b,
  R Function(A a, B b) combine,
) {
  late StreamController<R> controller;
  StreamSubscription<A>? subA;
  StreamSubscription<B>? subB;
  A? lastA;
  B? lastB;
  var hasA = false;
  var hasB = false;

  void emit() {
    if (hasA && hasB) controller.add(combine(lastA as A, lastB as B));
  }

  controller = StreamController<R>(
    onListen: () {
      subA = a.listen((value) {
        lastA = value;
        hasA = true;
        emit();
      }, onError: controller.addError);
      subB = b.listen((value) {
        lastB = value;
        hasB = true;
        emit();
      }, onError: controller.addError);
    },
    // Cancel both at once, so neither waits on the other's cleanup.
    onCancel: () => Future.wait([
      if (subA case final sub?) sub.cancel(),
      if (subB case final sub?) sub.cancel(),
    ]),
  );
  return controller.stream;
}
