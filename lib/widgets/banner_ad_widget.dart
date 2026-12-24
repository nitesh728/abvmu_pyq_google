import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../services/ad_service.dart';

/// Displays one consistent large AdMob banner (320 x 100 dp) at the bottom.
/// Occupies zero space until loaded and collapses cleanly if offline.
class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({super.key});

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isLoaded = false;
  bool _hasStartedLoading = false;

  @override
  void initState() {
    super.initState();
    _loadBanner();
  }

  Future<void> _loadBanner() async {
    if (_hasStartedLoading) return;
    _hasStartedLoading = true;

    final ad = AdService.createBanner(
      size: AdSize.largeBanner, // 320 x 100 dp
      listener: BannerAdListener(
        onAdLoaded: (loadedAd) {
          if (!mounted) {
            loadedAd.dispose();
            return;
          }
          setState(() {
            _bannerAd = loadedAd as BannerAd;
            _isLoaded = true;
          });
        },
        onAdFailedToLoad: (failedAd, _) {
          failedAd.dispose();
          if (!mounted) return;
          setState(() {
            _bannerAd = null;
            _isLoaded = false;
          });
        },
      ),
    );

    try {
      await ad.load();
    } catch (_) {
      ad.dispose();
      if (!mounted) return;
      setState(() {
        _bannerAd = null;
        _isLoaded = false;
      });
    }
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