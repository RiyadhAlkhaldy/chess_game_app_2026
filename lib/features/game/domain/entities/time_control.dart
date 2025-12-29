import 'package:equatable/equatable.dart';

class TimeControl extends Equatable {
  final int initialSeconds;
  final int incrementSeconds;

  const TimeControl({
    required this.initialSeconds,
    required this.incrementSeconds,
  });

  @override
  List<Object?> get props => [initialSeconds, incrementSeconds];

  static const bullet = TimeControl(initialSeconds: 60, incrementSeconds: 0);
  static const blitz = TimeControl(initialSeconds: 180, incrementSeconds: 2);
  static const rapid = TimeControl(initialSeconds: 600, incrementSeconds: 5);
  static const classical = TimeControl(initialSeconds: 1800, incrementSeconds: 30);
  static const unlimited = TimeControl(initialSeconds: 0, incrementSeconds: 0);
}
