import 'package:drift/drift.dart';

import '../time/local_date.dart';

/// Stores a [LocalDate] as `yyyy-MM-dd`, so dates sort and compare as text.
class LocalDateConverter extends TypeConverter<LocalDate, String> {
  const LocalDateConverter();

  @override
  LocalDate fromSql(String fromDb) => LocalDate.parse(fromDb);

  @override
  String toSql(LocalDate value) => value.toIsoString();
}
