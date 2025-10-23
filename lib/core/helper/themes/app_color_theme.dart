import 'package:flutter/material.dart';

/// Defines the custom color palette for the Light Theme.
class AppColors extends ThemeExtension<AppColors> {
  // --- CTA & Action Colors ---
  final Color primaryInactiveCTA;
  final Color primaryActiveCTA;
  final Color primaryWhiteSecondaryCTA;

  // --- Text Colors ---
  final Color solidDarkText;
  final Color descriptionMidDark;
  final Color greySubText;

  // --- Background & Surface Colors ---
  final Color mainBackgroundGrey;
  final Color lightGreyComponent;
  final Color tabMidBrown;

  // --- Brand & Accent Colors ---
  final Color brandColor1;
  final Color brandColor2;
  final Color forumGreen;
  final Color plainBlue;
  final Color blue;
  final Color lightestBlue;

  // --- Status & Gradient Colors ---
  final Gradient blueGradient;
  final Gradient primaryGradient;
  final Gradient errorGradient;
  final Gradient primaryGradientReverse;
  final Gradient bluePurpleGradient;

  const AppColors({
    // CTA & Action
    this.primaryInactiveCTA = const Color(0xFFCBCBCB),
    this.primaryActiveCTA = const Color(0xFFFC4F4F),
    this.primaryWhiteSecondaryCTA = Colors.white,
    // Text
    this.solidDarkText = Colors.black,
    this.descriptionMidDark = const Color(0xFF676767),
    this.greySubText = const Color(0xFFAFAFAF),
    // Background & Surface
    this.mainBackgroundGrey = const Color(0xFFEFEFEF),
    this.lightGreyComponent = const Color(0xFFF4F4F4),
    this.tabMidBrown = const Color(0xFF4A403A),
    // Brand & Accent
    this.brandColor1 = const Color(0xFFFEB045),
    this.brandColor2 = const Color(0xFFFFD191),
    this.forumGreen = const Color(0xFF1E8F73),
    this.plainBlue = const Color(0xFFCDEDFF),
    this.blue = const Color(0xFF1767A0),
    this.lightestBlue = const Color(0xFFF2FAFF),
    // Status & Gradient
    this.blueGradient = const LinearGradient(
      colors: [Color(0xFFACDEFB), Color(0xFFE1F0F8)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
    this.primaryGradient = const LinearGradient(
      colors: [Color(0xFFFD8D4C), Color(0xFFF8C17A)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
    this.errorGradient = const LinearGradient(
      colors: [Color(0xFFF8C17A), Color(0xFFFC4F4F)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
    this.primaryGradientReverse = const LinearGradient(
      colors: [Color(0xFFF8C17A), Color(0xFFFD8D4C)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
    this.bluePurpleGradient = const LinearGradient(
      colors: [Color(0xFF026BB5), Color(0xFFDF3465)],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ),
  });

  // The copyWith method is required to create a copy of the extension,
  // typically used to modify one or two properties in the Theme.
  @override
  AppColors copyWith({
    Color? primaryInactiveCTA,
    Color? primaryActiveCTA,
    Color? primaryWhiteSecondaryCTA,
    Color? solidDarkText,
    Color? descriptionMidDark,
    Color? greySubText,
    Color? mainBackgroundGrey,
    Color? lightGreyComponent,
    Color? tabMidBrown,
    Color? brandColor1,
    Color? brandColor2,
    Color? forumGreen,
    Color? plainBlue,
    Color? blue,
    Color? lightestBlue,
    Gradient? blueGradient,
    Gradient? primaryGradient,
    Gradient? errorGradient,
    Gradient? primaryGradientReverse,
  }) {
    return AppColors(
      primaryInactiveCTA: primaryInactiveCTA ?? this.primaryInactiveCTA,
      primaryActiveCTA: primaryActiveCTA ?? this.primaryActiveCTA,
      primaryWhiteSecondaryCTA:
          primaryWhiteSecondaryCTA ?? this.primaryWhiteSecondaryCTA,
      solidDarkText: solidDarkText ?? this.solidDarkText,
      descriptionMidDark: descriptionMidDark ?? this.descriptionMidDark,
      greySubText: greySubText ?? this.greySubText,
      mainBackgroundGrey: mainBackgroundGrey ?? this.mainBackgroundGrey,
      lightGreyComponent: lightGreyComponent ?? this.lightGreyComponent,
      tabMidBrown: tabMidBrown ?? this.tabMidBrown,
      brandColor1: brandColor1 ?? this.brandColor1,
      brandColor2: brandColor2 ?? this.brandColor2,
      forumGreen: forumGreen ?? this.forumGreen,
      plainBlue: plainBlue ?? this.plainBlue,
      blue: blue ?? this.blue,
      lightestBlue: lightestBlue ?? this.lightestBlue,
      blueGradient: blueGradient ?? this.blueGradient,
      primaryGradient: primaryGradient ?? this.primaryGradient,
      errorGradient: errorGradient ?? this.errorGradient,
      primaryGradientReverse:
          primaryGradientReverse ?? this.primaryGradientReverse,
      bluePurpleGradient: bluePurpleGradient ?? this.bluePurpleGradient,
    );
  }

  // The lerp method is required for interpolating colors between themes (e.g., during theme transitions).
  @override
  AppColors lerp(covariant ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) {
      return this;
    }
    return AppColors(
      primaryInactiveCTA: Color.lerp(
        primaryInactiveCTA,
        other.primaryInactiveCTA,
        t,
      )!,
      primaryActiveCTA: Color.lerp(
        primaryActiveCTA,
        other.primaryActiveCTA,
        t,
      )!,
      primaryWhiteSecondaryCTA: Color.lerp(
        primaryWhiteSecondaryCTA,
        other.primaryWhiteSecondaryCTA,
        t,
      )!,
      solidDarkText: Color.lerp(solidDarkText, other.solidDarkText, t)!,
      descriptionMidDark: Color.lerp(
        descriptionMidDark,
        other.descriptionMidDark,
        t,
      )!,
      greySubText: Color.lerp(greySubText, other.greySubText, t)!,
      mainBackgroundGrey: Color.lerp(
        mainBackgroundGrey,
        other.mainBackgroundGrey,
        t,
      )!,
      lightGreyComponent: Color.lerp(
        lightGreyComponent,
        other.lightGreyComponent,
        t,
      )!,
      tabMidBrown: Color.lerp(tabMidBrown, other.tabMidBrown, t)!,
      brandColor1: Color.lerp(brandColor1, other.brandColor1, t)!,
      brandColor2: Color.lerp(brandColor2, other.brandColor2, t)!,
      forumGreen: Color.lerp(forumGreen, other.forumGreen, t)!,
      plainBlue: Color.lerp(plainBlue, other.plainBlue, t)!,
      blue: Color.lerp(blue, other.blue, t)!,
      lightestBlue: Color.lerp(lightestBlue, other.lightestBlue, t)!,
      blueGradient: Gradient.lerp(blueGradient, other.blueGradient, t)!,
      primaryGradient: Gradient.lerp(
        primaryGradient,
        other.primaryGradient,
        t,
      )!,
      errorGradient: Gradient.lerp(errorGradient, other.errorGradient, t)!,
      primaryGradientReverse: Gradient.lerp(
        primaryGradientReverse,
        other.primaryGradientReverse,
        t,
      )!,
      bluePurpleGradient: Gradient.lerp(
        bluePurpleGradient,
        other.bluePurpleGradient,
        t,
      )!,
    );
  }
}

AppColors appColorExtensionDark = AppColors();
AppColors appColorExtensionLight = AppColors();
