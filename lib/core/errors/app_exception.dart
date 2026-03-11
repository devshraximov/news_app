import 'package:equatable/equatable.dart';

class AppException extends Equatable implements Exception {
  const AppException({
    required this.message,
    required this.statusCode,
    required this.name,
  });

  final String message;
  final String name;
  final int statusCode;

  @override
  List<Object?> get props => [message, name, statusCode];
}
