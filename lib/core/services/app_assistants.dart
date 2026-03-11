import 'dart:developer';

import 'package:flutter/foundation.dart';

void setLogFunction(String message) {
  if (kDebugMode) {
    log(message);
  }
}
