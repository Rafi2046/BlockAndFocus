import '../error/failure.dart';
import '../error/result.dart';
import 'l10n.dart';

/// User-facing text for a [Failure]. Lives on the view side so domain code
/// never depends on localization.
extension FailureMessage on Failure {
  String message(AppLocalizations l10n) => switch (this) {
    StorageFailure() => l10n.errorStorage,
    ValidationFailure() => l10n.errorValidation,
    NotFoundFailure() => l10n.errorNotFound,
    SessionActiveFailure() => l10n.errorSessionActive,
    UnexpectedFailure() => l10n.errorUnexpected,
  };
}

/// The [Failure] inside any error caught by `AsyncValue`.
Failure failureFrom(Object error) => switch (error) {
  FailureException(:final failure) => failure,
  Failure() => error,
  _ => UnexpectedFailure(cause: error),
};
