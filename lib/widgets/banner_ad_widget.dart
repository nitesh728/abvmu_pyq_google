import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../services/ad_service.dart';

/// Displays an anchored adaptive AdMob banner at the bottom of the screen.
/// Hides gracefully when offline or if loading fails.
class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({super.key});

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isLoaded = false;
  bool _isLoading = false;
  double? _lastWidth;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final width = MediaQuery.sizeOf(context).width;
    if (_lastWidth == width || _isLoading) return;
    _lastWidth = width;
    _loadBanner(width);
  }

  Future<void> _loadBanner(double width) async {
    _isLoading = true;
    final size = await AdService.getAdaptiveBannerSize(width);
    if (!mounted || size == null) {
      _isLoading = false;
      return;
    }

    _bannerAd?.dispose();
    final ad = AdService.createAdaptiveBanner(
      size: size,
      listener: BannerAdListener(
        onAdLoaded: (loadedAd) {
          if (!mounted) {
            loadedAd.dispose();
            return;
          }
          setState(() {
            _bannerAd = loadedAd as BannerAd;
            _isLoaded = true;
            _isLoading = false;
          });
        },
        onAdFailedToLoad: (failedAd, _) {
          failedAd.dispose();
          if (!mounted) return;
          setState(() {
            _bannerAd = null;
            _isLoaded = false;
            _isLoading = false;
          });
        },
      ),
    );
    await ad.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ad = _bannerAd;
    final hasAd = _isLoaded && ad != null;

    // Occupies strictly ZERO space until an ad actually loads.
    // As soon as onAdLoaded fires, it expands smoothly to the exact adaptive banner height.
    return AnimatedSize(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      alignment: Alignment.bottomCenter,
      child: hasAd
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Divider(height: 1, thickness: 1),
                Container(
                  width: double.infinity,
                  height: ad.size.height.toDouble(),
                  alignment: Alignment.center,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFF030612)
                      : Colors.white,
                  child: SizedBox(
                    width: ad.size.width.toDouble(),
                    height: ad.size.height.toDouble(),
                    child: AdWidget(ad: ad),
                  ),
                ),
              ],
            )
          : const SizedBox.shrink(),
    );
  }
}
