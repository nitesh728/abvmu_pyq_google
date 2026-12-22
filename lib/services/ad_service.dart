import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../utils/app_constants.dart';

class AdService {
  AdService._();

  static bool _isInitialized = false;

  /// Initializes the Google Mobile Ads SDK safely without blocking offline usage.
  static Future<void> initialize() async {
    if (_isInitialized) return;
    try {
      await MobileAds.instance.initialize();
      _isInitialized = true;
    } catch (_) {
      // App stays 100% functional even when offline or ads fail to initialize
    }
  }

  static Future<AnchoredAdaptiveBannerAdSize?> getAdaptiveBannerSize(
    double widthLogicalPixels,
  ) async {
    try {
      return await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(
        widthLogicalPixels.truncate(),
      );
    } catch (_) {
      return null;
    }
  }

  static BannerAd createAdaptiveBanner({
    required AnchoredAdaptiveBannerAdSize size,
    required BannerAdListener listener,
  }) {
    return BannerAd(
      adUnitId: AppConstants.bannerAdUnitId,
      size: size,
      request: const AdRequest(),
      listener: listener,
    );
  }
}
