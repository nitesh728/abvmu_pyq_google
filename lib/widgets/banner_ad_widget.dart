import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../services/ad_service.dart';

/// Displays one full-width anchored adaptive AdMob banner across all screens.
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
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hasStartedLoading) return;
    _hasStartedLoading = true;
    final width = MediaQuery.sizeOf(context).width;
    _loadBanner(width);
  }

  Future<void> _loadBanner(double width) async {
    final size = await AdService.getAdaptiveBannerSize(width);
    if (!mounted || size == null) return;

    final ad = AdService.createBanner(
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
                SizedBox(
                  width: double.infinity,
                  height: ad.size.height.toDouble(),
                  child: AdWidget(ad: ad),
                ),
              ],
            )
          : const SizedBox.shrink(),
    );
  }
}