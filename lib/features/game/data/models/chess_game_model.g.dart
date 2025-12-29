// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chess_game_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetChessGameModelCollection on Isar {
  IsarCollection<ChessGameModel> get chessGameModels => this.collection();
}

const ChessGameModelSchema = CollectionSchema(
  name: r'ChessGameModel',
  id: -3234508631666705561,
  properties: {
    r'blackTimeRemaining': PropertySchema(
      id: 0,
      name: r'blackTimeRemaining',
      type: IsarType.long,
    ),
    r'createdAt': PropertySchema(
      id: 1,
      name: r'createdAt',
      type: IsarType.dateTime,
    ),
    r'fen': PropertySchema(
      id: 2,
      name: r'fen',
      type: IsarType.string,
    ),
    r'incrementSeconds': PropertySchema(
      id: 3,
      name: r'incrementSeconds',
      type: IsarType.long,
    ),
    r'initialSeconds': PropertySchema(
      id: 4,
      name: r'initialSeconds',
      type: IsarType.long,
    ),
    r'isWhiteTurn': PropertySchema(
      id: 5,
      name: r'isWhiteTurn',
      type: IsarType.bool,
    ),
    r'pgn': PropertySchema(
      id: 6,
      name: r'pgn',
      type: IsarType.stringList,
    ),
    r'whiteTimeRemaining': PropertySchema(
      id: 7,
      name: r'whiteTimeRemaining',
      type: IsarType.long,
    ),
    r'winner': PropertySchema(
      id: 8,
      name: r'winner',
      type: IsarType.string,
    )
  },
  estimateSize: _chessGameModelEstimateSize,
  serialize: _chessGameModelSerialize,
  deserialize: _chessGameModelDeserialize,
  deserializeProp: _chessGameModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _chessGameModelGetId,
  getLinks: _chessGameModelGetLinks,
  attach: _chessGameModelAttach,
  version: '3.1.0+1',
);

int _chessGameModelEstimateSize(
  ChessGameModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.fen.length * 3;
  bytesCount += 3 + object.pgn.length * 3;
  {
    for (var i = 0; i < object.pgn.length; i++) {
      final value = object.pgn[i];
      bytesCount += value.length * 3;
    }
  }
  {
    final value = object.winner;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _chessGameModelSerialize(
  ChessGameModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.blackTimeRemaining);
  writer.writeDateTime(offsets[1], object.createdAt);
  writer.writeString(offsets[2], object.fen);
  writer.writeLong(offsets[3], object.incrementSeconds);
  writer.writeLong(offsets[4], object.initialSeconds);
  writer.writeBool(offsets[5], object.isWhiteTurn);
  writer.writeStringList(offsets[6], object.pgn);
  writer.writeLong(offsets[7], object.whiteTimeRemaining);
  writer.writeString(offsets[8], object.winner);
}

ChessGameModel _chessGameModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = ChessGameModel();
  object.blackTimeRemaining = reader.readLong(offsets[0]);
  object.createdAt = reader.readDateTime(offsets[1]);
  object.fen = reader.readString(offsets[2]);
  object.id = id;
  object.incrementSeconds = reader.readLong(offsets[3]);
  object.initialSeconds = reader.readLong(offsets[4]);
  object.isWhiteTurn = reader.readBool(offsets[5]);
  object.pgn = reader.readStringList(offsets[6]) ?? [];
  object.whiteTimeRemaining = reader.readLong(offsets[7]);
  object.winner = reader.readStringOrNull(offsets[8]);
  return object;
}

P _chessGameModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readBool(offset)) as P;
    case 6:
      return (reader.readStringList(offset) ?? []) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    case 8:
      return (reader.readStringOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _chessGameModelGetId(ChessGameModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _chessGameModelGetLinks(ChessGameModel object) {
  return [];
}

void _chessGameModelAttach(
    IsarCollection<dynamic> col, Id id, ChessGameModel object) {
  object.id = id;
}

extension ChessGameModelQueryWhereSort
    on QueryBuilder<ChessGameModel, ChessGameModel, QWhere> {
  QueryBuilder<ChessGameModel, ChessGameModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension ChessGameModelQueryWhere
    on QueryBuilder<ChessGameModel, ChessGameModel, QWhereClause> {
  QueryBuilder<ChessGameModel, ChessGameModel, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterWhereClause> idNotEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension ChessGameModelQueryFilter
    on QueryBuilder<ChessGameModel, ChessGameModel, QFilterCondition> {
  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      blackTimeRemainingEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'blackTimeRemaining',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      blackTimeRemainingGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'blackTimeRemaining',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      blackTimeRemainingLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'blackTimeRemaining',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      blackTimeRemainingBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'blackTimeRemaining',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      createdAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      createdAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      createdAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'createdAt',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      createdAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'createdAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      fenEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fen',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      fenGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fen',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      fenLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fen',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      fenBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fen',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      fenStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'fen',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      fenEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'fen',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      fenContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'fen',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      fenMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'fen',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      fenIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fen',
        value: '',
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      fenIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'fen',
        value: '',
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      incrementSecondsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'incrementSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      incrementSecondsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'incrementSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      incrementSecondsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'incrementSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      incrementSecondsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'incrementSeconds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      initialSecondsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'initialSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      initialSecondsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'initialSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      initialSecondsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'initialSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      initialSecondsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'initialSeconds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      isWhiteTurnEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isWhiteTurn',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pgn',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'pgn',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'pgn',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'pgn',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'pgn',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'pgn',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'pgn',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'pgn',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'pgn',
        value: '',
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'pgn',
        value: '',
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'pgn',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'pgn',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'pgn',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'pgn',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'pgn',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      pgnLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'pgn',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      whiteTimeRemainingEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'whiteTimeRemaining',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      whiteTimeRemainingGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'whiteTimeRemaining',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      whiteTimeRemainingLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'whiteTimeRemaining',
        value: value,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      whiteTimeRemainingBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'whiteTimeRemaining',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      winnerIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'winner',
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      winnerIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'winner',
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      winnerEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'winner',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      winnerGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'winner',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      winnerLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'winner',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      winnerBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'winner',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      winnerStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'winner',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      winnerEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'winner',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      winnerContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'winner',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      winnerMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'winner',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      winnerIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'winner',
        value: '',
      ));
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterFilterCondition>
      winnerIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'winner',
        value: '',
      ));
    });
  }
}

extension ChessGameModelQueryObject
    on QueryBuilder<ChessGameModel, ChessGameModel, QFilterCondition> {}

extension ChessGameModelQueryLinks
    on QueryBuilder<ChessGameModel, ChessGameModel, QFilterCondition> {}

extension ChessGameModelQuerySortBy
    on QueryBuilder<ChessGameModel, ChessGameModel, QSortBy> {
  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      sortByBlackTimeRemaining() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'blackTimeRemaining', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      sortByBlackTimeRemainingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'blackTimeRemaining', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy> sortByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      sortByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy> sortByFen() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fen', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy> sortByFenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fen', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      sortByIncrementSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'incrementSeconds', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      sortByIncrementSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'incrementSeconds', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      sortByInitialSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'initialSeconds', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      sortByInitialSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'initialSeconds', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      sortByIsWhiteTurn() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isWhiteTurn', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      sortByIsWhiteTurnDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isWhiteTurn', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      sortByWhiteTimeRemaining() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'whiteTimeRemaining', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      sortByWhiteTimeRemainingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'whiteTimeRemaining', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy> sortByWinner() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'winner', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      sortByWinnerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'winner', Sort.desc);
    });
  }
}

extension ChessGameModelQuerySortThenBy
    on QueryBuilder<ChessGameModel, ChessGameModel, QSortThenBy> {
  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      thenByBlackTimeRemaining() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'blackTimeRemaining', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      thenByBlackTimeRemainingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'blackTimeRemaining', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy> thenByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      thenByCreatedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'createdAt', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy> thenByFen() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fen', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy> thenByFenDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fen', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      thenByIncrementSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'incrementSeconds', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      thenByIncrementSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'incrementSeconds', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      thenByInitialSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'initialSeconds', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      thenByInitialSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'initialSeconds', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      thenByIsWhiteTurn() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isWhiteTurn', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      thenByIsWhiteTurnDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isWhiteTurn', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      thenByWhiteTimeRemaining() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'whiteTimeRemaining', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      thenByWhiteTimeRemainingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'whiteTimeRemaining', Sort.desc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy> thenByWinner() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'winner', Sort.asc);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QAfterSortBy>
      thenByWinnerDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'winner', Sort.desc);
    });
  }
}

extension ChessGameModelQueryWhereDistinct
    on QueryBuilder<ChessGameModel, ChessGameModel, QDistinct> {
  QueryBuilder<ChessGameModel, ChessGameModel, QDistinct>
      distinctByBlackTimeRemaining() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'blackTimeRemaining');
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QDistinct>
      distinctByCreatedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'createdAt');
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QDistinct> distinctByFen(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fen', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QDistinct>
      distinctByIncrementSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'incrementSeconds');
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QDistinct>
      distinctByInitialSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'initialSeconds');
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QDistinct>
      distinctByIsWhiteTurn() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isWhiteTurn');
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QDistinct> distinctByPgn() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'pgn');
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QDistinct>
      distinctByWhiteTimeRemaining() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'whiteTimeRemaining');
    });
  }

  QueryBuilder<ChessGameModel, ChessGameModel, QDistinct> distinctByWinner(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'winner', caseSensitive: caseSensitive);
    });
  }
}

extension ChessGameModelQueryProperty
    on QueryBuilder<ChessGameModel, ChessGameModel, QQueryProperty> {
  QueryBuilder<ChessGameModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<ChessGameModel, int, QQueryOperations>
      blackTimeRemainingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'blackTimeRemaining');
    });
  }

  QueryBuilder<ChessGameModel, DateTime, QQueryOperations> createdAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'createdAt');
    });
  }

  QueryBuilder<ChessGameModel, String, QQueryOperations> fenProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fen');
    });
  }

  QueryBuilder<ChessGameModel, int, QQueryOperations>
      incrementSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'incrementSeconds');
    });
  }

  QueryBuilder<ChessGameModel, int, QQueryOperations> initialSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'initialSeconds');
    });
  }

  QueryBuilder<ChessGameModel, bool, QQueryOperations> isWhiteTurnProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isWhiteTurn');
    });
  }

  QueryBuilder<ChessGameModel, List<String>, QQueryOperations> pgnProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'pgn');
    });
  }

  QueryBuilder<ChessGameModel, int, QQueryOperations>
      whiteTimeRemainingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'whiteTimeRemaining');
    });
  }

  QueryBuilder<ChessGameModel, String?, QQueryOperations> winnerProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'winner');
    });
  }
}
