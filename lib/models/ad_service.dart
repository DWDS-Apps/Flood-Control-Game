import 'package:flutter/foundation.dart';

enum AdStatus { initializing, ready, failed, notAvailable }

typedef AdCallback = void Function(bool success);

class AdService {
  AdStatus _status = AdStatus.notAvailable;

  AdStatus get status => _status;

  void initialize() {
    _status = AdStatus.ready;
    debugPrint('AdService: initialized (simulated mode — no real ads)');
  }

  void showRewardedAd({required AdCallback onComplete}) {
    if (_status != AdStatus.ready) {
      onComplete(false);
      return;
    }
    onComplete(true);
  }
}
