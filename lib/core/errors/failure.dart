import 'package:equatable/equatable.dart';
import 'package:news_app/news_app.dart';

abstract class Failure extends Equatable {
  final String message;
  final String name;
  final int statusCode;

  const Failure({
    required this.message,
    required this.statusCode,
    required this.name,
  });

  Map<String, dynamic> toJson() {
    DataMap map = {};
    map['message'] = message;
    map['status_code'] = statusCode;
    map['name'] = name;
    return map;
  }

  @override
  List<Object?> get props => [message, statusCode, name];
}

class AppFailure extends Failure {
  const AppFailure({
    required super.message,
    required super.statusCode,
    required super.name,
  });

  AppFailure.fromException(AppException exception)
    : this(
        message: exception.message,
        statusCode: exception.statusCode,
        name: exception.name,
      );
}
