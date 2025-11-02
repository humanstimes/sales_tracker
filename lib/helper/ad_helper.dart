import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

String getRewardedAdUnitId() {
  if (TargetPlatform.android == defaultTargetPlatform) {
    return 'ca-app-pub-3940256099942544/5224354917'; // ✅ Android test ad unit ID
  } else if (TargetPlatform.iOS == defaultTargetPlatform) {
    return 'ca-app-pub-9137033803796920/9755465502'; // ✅ iOS test ad unit ID
  } else {
    throw UnsupportedError('Unsupported platform');
  }
}
