import 'package:flutter/foundation.dart';

/// An expected, recoverable problem, returned through [Result] instead of
/// thrown. Views turn it into a localized message; see `failure_messages.dart`.
@immutable
sealed class Failure {
  const Failure({this.cause, this.stackTrace});

  /// The underlying error, kept for logging. Never shown to the user.
  final Object? cause;
  final StackTrace? stackTrace;
}

/// Reading or writing local storage failed.
final class StorageFailure extends Failure {
  const StorageFailure({super.cause, super.stackTrace});
}

/// Input broke a rule, e.g. an empty goal title.
final class ValidationFailure extends Failure {
  const ValidationFailure(this.field, {super.cause, super.stackTrace});

  final String field;
}

/// The record no longer exists, or is not in a state that allows the action
/// (e.g. undoing a timer completion).
final class NotFoundFailure extends Failure {
  const NotFoundFailure({super.cause, super.stackTrace});
}

/// A focus session is active, so the action must wait: editing, archiving
/// or deleting its goal, or starting another session.
final class SessionActiveFailure extends Failure {
  const SessionActiveFailure(this.goalId, {super.cause, super.stackTrace});

  /// The goal the active session belongs to.
  final int goalId;
}

/// Anything not anticipated above.
final class UnexpectedFailure extends Failure {
  const UnexpectedFailure({super.cause, super.stackTrace});
}
