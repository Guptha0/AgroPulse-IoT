// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get appTitle => 'ಆಗ್ರೋಪಲ್ಸ್ IoT';

  @override
  String get langEnglish => 'English';

  @override
  String get langKannada => 'ಕನ್ನಡ';

  @override
  String get langHindi => 'हिन्दी';

  @override
  String get langTelugu => 'తెలుగు';

  @override
  String get selectLanguage => 'ಭಾಷೆ ಆಯ್ಕೆಮಾಡಿ';

  @override
  String get navHome => 'ಮುಖಪುಟ';

  @override
  String get navGuide => 'ಬೆಳೆ ಮಾರ್ಗದರ್ಶಿ';

  @override
  String get navSettings => 'ಸೆಟ್ಟಿಂಗ್ಸ್';

  @override
  String get navActivityHelp => 'ಚಟುವಟಿಕೆ ಮತ್ತು ಸಹಾಯ';

  @override
  String get statusConnected => 'ಸಂಪರ್ಕಗೊಂಡಿದೆ';

  @override
  String get statusDemo => 'ಡೆಮೋ ಮೋಡ್';

  @override
  String get statusScanning => 'ಹುಡುಕುತ್ತಿದೆ';

  @override
  String get statusConnecting => 'ಸಂಪರ್ಕಿಸಲಾಗುತ್ತಿದೆ';

  @override
  String get statusDisconnected => 'ಆಫ್‌ಲೈನ್';

  @override
  String get statusError => 'ದೋಷ';

  @override
  String get demoToggle => 'ಡೆಮೋ';

  @override
  String get connectBtn => 'ಸಂಪರ್ಕಿಸಿ';

  @override
  String get disconnectBtn => 'ಕಡಿತಗೊಳಿಸಿ';

  @override
  String get btConnectChipTitle => 'ಬ್ಲೂಟೂತ್';

  @override
  String get btConnectChipSub => 'BLE / HC-05';

  @override
  String get wifiConnectChipTitle => 'ವೈ-ಫೈ';

  @override
  String get wifiConnectChipSub => 'ESP32 ಹಾಟ್‌ಸ್ಪಾಟ್ / IP';

  @override
  String connectedViaWifi(String address) {
    return 'ವೈ-ಫೈ ಮೂಲಕ ಸಂಪರ್ಕ • $address';
  }

  @override
  String connectedViaBluetooth(String name) {
    return 'ಬ್ಲೂಟೂತ್ ಮೂಲಕ ಸಂಪರ್ಕ • $name';
  }

  @override
  String get noTelemetryYet => 'ಸೆನ್ಸಾರ್ ಮಾಹಿತಿಗಾಗಿ ಕಾಯುತ್ತಿದೆ...';

  @override
  String updatedLive(String time) {
    return 'ನವೀಕರಿಸಿದ ಸಮಯ $time (ನೇರ)';
  }

  @override
  String updatedSecondsAgo(String time, int seconds) {
    return 'ನವೀಕರಿಸಿದ ಸಮಯ $time ($seconds ಸೆ. ಹಿಂದೆ)';
  }

  @override
  String staleDataWarning(int seconds) {
    return 'ಸಂಕೇತ ವಿಳಂಬ (>$seconds ಸೆ.) — ಹೊಸ ಮಾಹಿತಿಗಾಗಿ ಕಾಯುತ್ತಿದೆ';
  }

  @override
  String get simPresetLabel => 'ಪರೀಕ್ಷಾ ಸ್ಥಿತಿ:';

  @override
  String get presetBalanced => 'ಆರೋಗ್ಯಕರ ತೋಟ';

  @override
  String get presetDrySoil => 'ಒಣ ಮಣ್ಣು';

  @override
  String get presetEmptyTank => 'ಖಾಲಿ ಟ್ಯಾಂಕ್';

  @override
  String get presetWetSoil => 'ತೇವ ಮಣ್ಣು';

  @override
  String get btSheetTitle => 'ಬ್ಲೂಟೂತ್ ಮೂಲಕ ಸಂಪರ್ಕಿಸಿ';

  @override
  String get btSheetSubtitle =>
      'ESP32 BLE (AgroPulse-ESP32) ಮತ್ತು HC-05 / HC-06 (9600 baud) ಬೆಂಬಲಿಸುತ್ತದೆ.';

  @override
  String get wifiSheetTitle => 'ವೈ-ಫೈ ಮೂಲಕ ಸಂಪರ್ಕಿಸಿ (ESP32)';

  @override
  String get wifiSheetSubtitle =>
      'ಹಸಿರುಮನೆ ವೈ-ಫೈ ಹಾಟ್‌ಸ್ಪಾಟ್ ಸೇರಿ ಅಥವಾ ರೂಟರ್ IP ನಮೂದಿಸಿ \"ಈಗಲೇ ಸಂಪರ್ಕಿಸಿ\" ಒತ್ತಿರಿ.';

  @override
  String get wifiHotspotCardTitle => 'ESP32 ಹಾಟ್‌ಸ್ಪಾಟ್ ವಿವರಗಳು';

  @override
  String get wifiSsidHint => 'ವೈ-ಫೈ ಹೆಸರು (SSID): AgroPulse-AP';

  @override
  String get wifiPasswordHint => 'ಪಾಸ್‌ವರ್ಡ್: 12345678';

  @override
  String get wifiConnectNowBtn => 'ಈಗಲೇ ಸಂಪರ್ಕಿಸಿ';

  @override
  String get recentWifiLabel => 'ಇತ್ತೀಚಿನ ವೈ-ಫೈ ವಿಳಾಸಗಳು';

  @override
  String get scanBtBtn => 'ಬ್ಲೂಟೂತ್ ಹುಡುಕಿ';

  @override
  String get stopScanBtn => 'ನಿಲ್ಲಿಸಿ';

  @override
  String get lastPairedLabel => 'ಕೊನೆಯ ಬ್ಲೂಟೂತ್ ಸಾಧನ';

  @override
  String bluetoothDevicesCount(int count) {
    return 'ಬ್ಲೂಟೂತ್ ಸಾಧನಗಳು ($count)';
  }

  @override
  String get noDevicesFoundHint =>
      'AgroPulse-ESP32 ಅಥವಾ HC-05 ಹುಡುಕಲು \"ಬ್ಲೂಟೂತ್ ಹುಡುಕಿ\" ಒತ್ತಿರಿ.';

  @override
  String get bridgeIpLabel => 'ಹೋಸ್ಟ್ / IP ವಿಳಾಸ';

  @override
  String get bridgePortLabel => 'ಪೋರ್ಟ್';

  @override
  String get runOfflineDemoBtn => 'ಸಾಧನವಿಲ್ಲದೆ ಡೆಮೋ ಮೋಡ್ ಪ್ರಯತ್ನಿಸಿ';

  @override
  String get pairedBadge => 'ಜೋಡಿಸಲಾಗಿದೆ';

  @override
  String get invalidHostPort =>
      'ಸರಿಯಾದ IP ವಿಳಾಸ ಮತ್ತು ಪೋರ್ಟ್ (1–65535) ನಮೂದಿಸಿ.';

  @override
  String get connectSubtitleDemo => 'ಅಭ್ಯಾಸ ಮೋಡ್ · ಹಾರ್ಡ್‌ವೇರ್ ಅಗತ್ಯವಿಲ್ಲ';

  @override
  String connectSubtitleConnecting(String name) {
    return '$name ಗೆ ಸಂಪರ್ಕಿಸುತ್ತಿದೆ...';
  }

  @override
  String get connectSubtitleScanning =>
      'ಸಮೀಪದ ಬ್ಲೂಟೂತ್ ಸಾಧನಗಳನ್ನು ಹುಡುಕುತ್ತಿದೆ...';

  @override
  String get connectSubtitleOffline =>
      'ಮೇಲೆ ಬ್ಲೂಟೂತ್ ಅಥವಾ ವೈ-ಫೈ ಆಯ್ಕೆಮಾಡಿ, ಅಥವಾ ಡೆಮೋ ಆನ್ ಮಾಡಿ';

  @override
  String get awaitingTitle => 'ನಿಮ್ಮ ತೋಟವನ್ನು ಮೇಲ್ವಿಚಾರಣೆ ಮಾಡಲು ಸಿದ್ಧ';

  @override
  String get awaitingBody =>
      'ಮೇಲೆ ಬ್ಲೂಟೂತ್ ಅಥವಾ ವೈ-ಫೈ ಮೂಲಕ ಸಂಪರ್ಕಿಸಿ, ಅಥವಾ ಪಂಪ್‌ಗಳನ್ನು ಪರೀಕ್ಷಿಸಲು ಡೆಮೋ ಆನ್ ಮಾಡಿ.';

  @override
  String get startDemoBtn => 'ಡೆಮೋ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get heroOfflineTitle => 'ನಿಯಂತ್ರಕ ಸಂಪರ್ಕಗೊಂಡಿಲ್ಲ';

  @override
  String get heroOfflineSubtitle =>
      'ಮಣ್ಣು ಮತ್ತು ನೀರಿನ ಮಟ್ಟ ನೋಡಲು ಮೇಲೆ \"ಬ್ಲೂಟೂತ್\" ಅಥವಾ \"ವೈ-ಫೈ\" ಆಯ್ಕೆಮಾಡಿ, ಅಥವಾ \"ಡೆಮೋ\" ಆನ್ ಮಾಡಿ.';

  @override
  String get heroTankEmptyTitle =>
      'ನೀರಿನ ಟ್ಯಾಂಕ್ ಖಾಲಿಯಾಗಿದೆ — ಮೊದಲು ಟ್ಯಾಂಕ್ ತುಂಬಿಸಿ';

  @override
  String get heroTankEmptySubtitle =>
      'ಮೋಟಾರ್ ಒಣಗಿ ಸುಟ್ಟುಹೋಗದಂತೆ ನೀರಾವರಿ ಪಂಪ್ ಸುರಕ್ಷಿತವಾಗಿ ಲಾಕ್ ಆಗಿದೆ.';

  @override
  String get heroIrrigatingTitle => 'ಮಣ್ಣು ಒಣಗಿದೆ — ಈಗ ಬೆಳೆಗೆ ನೀರು ಹರಿಯುತ್ತಿದೆ';

  @override
  String heroIrrigatingSubtitle(int stopPct) {
    return 'ಮಣ್ಣಿನ ತೇವಾಂಶ $stopPct% ತಲುಪುವವರೆಗೆ ನೀರಾವರಿ ಪಂಪ್ ಚಾಲನೆಯಲ್ಲಿರುತ್ತದೆ.';
  }

  @override
  String get heroDryPausedTitle => 'ಮಣ್ಣಿಗೆ ನೀರು ಬೇಕಾಗಿದೆ — ನೀರು ಹರಿಸಲು ಸಿದ್ಧ';

  @override
  String heroDryPausedSubtitle(int startPct) {
    return 'ತೇವಾಂಶ $startPct% ಕ್ಕಿಂತ ಕಡಿಮೆಯಿದೆ. ಆಟೋ ಮೋಡ್ ಇರಿಸಿ ಅಥವಾ ಕೆಳಗೆ ಪಂಪ್ ಆನ್ ಮಾಡಿ.';
  }

  @override
  String get heroTankRefillingTitle =>
      'ಟ್ಯಾಂಕ್ ನೀರು ಕಡಿಮೆಯಿದೆ — ಈಗ ಟ್ಯಾಂಕ್ ತುಂಬುತ್ತಿದೆ';

  @override
  String get heroTankRefillingSubtitle =>
      'ನೀರಾವರಿಗೆ ಸಾಕಷ್ಟು ನೀರು ಇರಲು ಟ್ಯಾಂಕ್ ಮರುಪೂರಣ ಪಂಪ್ ಚಾಲನೆಯಲ್ಲಿದೆ.';

  @override
  String get heroHealthyTitle => 'ಮಣ್ಣು ಆರೋಗ್ಯವಾಗಿದೆ — ನೀರಿನ ಅಗತ್ಯವಿಲ್ಲ';

  @override
  String get heroHealthySubtitle =>
      'ನಿಮ್ಮ ಬೆಳೆಗಳಿಗೆ ಮಣ್ಣಿನ ತೇವಾಂಶ ಮತ್ತು ಟ್ಯಾಂಕ್ ನೀರು ಎರಡೂ ಸುರಕ್ಷಿತ ಮಟ್ಟದಲ್ಲಿದೆ.';

  @override
  String get soilMoistureTitle => 'ಮಣ್ಣಿನ ತೇವಾಂಶ';

  @override
  String get tankLevelTitle => 'ನೀರಿನ ಟ್ಯಾಂಕ್ ಮಟ್ಟ';

  @override
  String get soilBadgeDry => 'ಒಣಗಿದೆ · ನೀರು ಬೇಕು';

  @override
  String get soilBadgeOptimal => 'ಆರೋಗ್ಯಕರ';

  @override
  String get soilBadgeWet => 'ಹೆಚ್ಚು ತೇವ';

  @override
  String get badgeOffline => 'ಆಫ್‌ಲೈನ್';

  @override
  String get tankBadgeEmpty => 'ಖಾಲಿ';

  @override
  String get tankBadgeLow => 'ಕಡಿಮೆ';

  @override
  String get tankBadgeMedium => 'ಮಧ್ಯಮ';

  @override
  String get tankBadgeFull => 'ಪೂರ್ಣ';

  @override
  String idealRangeLabel(int start, int stop) {
    return 'ಗುರಿ: $start%–$stop%';
  }

  @override
  String refillTriggerLabel(int low) {
    return 'ಸ್ವಯಂ ತುಂಬುವಿಕೆ < $low';
  }

  @override
  String get refillingBadge => 'ತುಂಬುತ್ತಿದೆ';

  @override
  String get calibratedSoilLabel => 'ಮಣ್ಣಿನ ನೀರಿನ %';

  @override
  String get technicalDetailsTitle =>
      'ತಾಂತ್ರಿಕ ವಿವರಗಳು (ಸೆನ್ಸಾರ್ ಕಚ್ಚಾ ಮೌಲ್ಯಗಳು)';

  @override
  String get soilRawLabel => 'ಮಣ್ಣಿನ ಸೆನ್ಸಾರ್ ಕಚ್ಚಾ (A0)';

  @override
  String get tankRawLabel => 'ಟ್ಯಾಂಕ್ ಸೆನ್ಸಾರ್ ಕಚ್ಚಾ (A1)';

  @override
  String get hysteresisBandLabel => 'ಸ್ವಯಂ ನೀರಾವರಿ ವ್ಯಾಪ್ತಿ';

  @override
  String get dryRunFloorLabel => 'ಡ್ರೈ-ರನ್ ಸುರಕ್ಷತಾ ಮಿತಿ';

  @override
  String get relayPin1Label => 'ನೀರಾವರಿ ರಿಲೇ ಪಿನ್';

  @override
  String get relayPin2Label => 'ಟ್ಯಾಂಕ್ ತುಂಬುವ ರಿಲೇ ಪಿನ್';

  @override
  String get pumpControlTitle => 'ನೀರಿನ ಪಂಪ್ ನಿಯಂತ್ರಣ';

  @override
  String get modeAutoLabel => 'ಸ್ವಯಂಚಾಲಿತ (AUTO)';

  @override
  String get modeAutoSub => 'ಸೆನ್ಸಾರ್ ಮೂಲಕ ಸ್ವಯಂ ನೀರು';

  @override
  String get modeManualLabel => 'ಕೈಯಾರೆ (MANUAL)';

  @override
  String get modeManualSub => 'ನೀವೇ ಆನ್ / ಆಫ್ ಮಾಡಿ';

  @override
  String get modeBadgeAuto => 'ಸ್ವಯಂಚಾಲಿತ';

  @override
  String get modeBadgeManual => 'ಕೈಯಾರೆ ನಿಯಂತ್ರಣ';

  @override
  String get pump1Title => 'ತೋಟದ ನೀರಾವರಿ ಪಂಪ್';

  @override
  String pump1SubAuto(int start, int stop) {
    return '$start% ಕೆಳಗೆ ಆನ್ · $stop% ನಲ್ಲಿ ಆಫ್';
  }

  @override
  String get pump1SubManual => 'ಈಗ ಬೆಳೆಗೆ ನೀರು ಹಾಕಲು ಕೆಳಗಿನ ಬಟನ್ ಒತ್ತಿರಿ';

  @override
  String get pump1SubLocked =>
      'ಲಾಕ್ ಆಗಿದೆ: ಟ್ಯಾಂಕ್ ಖಾಲಿಯಿದೆ — ಮೊದಲು ಟ್ಯಾಂಕ್ ತುಂಬಿಸಿ';

  @override
  String get pump2Title => 'ಟ್ಯಾಂಕ್ ತುಂಬುವ ಪಂಪ್';

  @override
  String get pump2SubAuto => 'ಟ್ಯಾಂಕ್ ನೀರು ಕಡಿಮೆಯಾದಾಗ ಸ್ವಯಂ ತುಂಬುತ್ತದೆ';

  @override
  String get pump2SubManual => 'ನೀರಿನ ಟ್ಯಾಂಕ್ ತುಂಬಲು ಕೆಳಗಿನ ಬಟನ್ ಒತ್ತಿರಿ';

  @override
  String get turnOnWatering => 'ನೀರು ಹರಿಸುವಿಕೆ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get turnOffWatering => 'ನೀರು ಹರಿಸುವಿಕೆ ನಿಲ್ಲಿಸಿ';

  @override
  String get turnOnRefill => 'ಟ್ಯಾಂಕ್ ತುಂಬಲು ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get turnOffRefill => 'ಟ್ಯಾಂಕ್ ತುಂಬುವಿಕೆ ನಿಲ್ಲಿಸಿ';

  @override
  String get pumpRunning => 'ಚಾಲೂ (ON)';

  @override
  String get pumpStopped => 'ಬಂದ್ (OFF)';

  @override
  String get pumpLocked => 'ಲಾಕ್';

  @override
  String get dryRunBannerTitle => 'ಡ್ರೈ-ರನ್ ಸುರಕ್ಷತೆ ಸಕ್ರಿಯವಾಗಿದೆ';

  @override
  String dryRunBannerBody(int raw) {
    return 'ನೀರಿನ ಟ್ಯಾಂಕ್ ಖಾಲಿಯಾಗಿದೆ (Raw: $raw <= 100). ಮೋಟಾರ್ ಹಾನಿ ತಡೆಯಲು ನೀರಾವರಿ ಪಂಪ್ ಲಾಕ್ ಆಗಿದೆ.';
  }

  @override
  String get toastConnectFirst =>
      'ಮೊದಲು ನಿಮ್ಮ ಸಾಧನವನ್ನು ಸಂಪರ್ಕಿಸಿ ಅಥವಾ ಡೆಮೋ ಮೋಡ್ ಆನ್ ಮಾಡಿ.';

  @override
  String get toastDryRunLocked =>
      'ಸುರಕ್ಷತಾ ಲಾಕ್: ನೀರಿನ ಟ್ಯಾಂಕ್ ಖಾಲಿಯಿದೆ! ಪಂಪ್ ಆನ್ ಮಾಡುವ ಮೊದಲು ಟ್ಯಾಂಕ್ ತುಂಬಿಸಿ.';

  @override
  String get toastSwitchToManual =>
      'ಪಂಪ್‌ಗಳನ್ನು ನೀವೇ ಆನ್/ಆಫ್ ಮಾಡಲು ಮೇಲೆ ಕೈಯಾರೆ (MANUAL) ಮೋಡ್ ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get guideTitle => 'ನೀರಾವರಿ ಬೆಳೆ ಮಾರ್ಗದರ್ಶಿ';

  @override
  String get guideSubtitle =>
      'ಪೂರ್ಣ ನೀರಾವರಿ ವೇಳಾಪಟ್ಟಿ, ಮಣ್ಣಿನ ಆರೈಕೆ ಮತ್ತು ರೋಗ ತಡೆಗಟ್ಟುವಿಕೆ ನೋಡಲು ಯಾವುದೇ ಬೆಳೆಯನ್ನು ಒತ್ತಿರಿ.';

  @override
  String get searchCropHint => 'ನೀರಾವರಿ ಬೆಳೆ ಅಥವಾ ರೋಗ ಹುಡುಕಿ...';

  @override
  String get catAll => 'ಎಲ್ಲಾ ಬೆಳೆಗಳು';

  @override
  String get catVegetables => 'ತರಕಾರಿಗಳು';

  @override
  String get catLeafy => 'ಸೊಪ್ಪು ತರಕಾರಿ';

  @override
  String get catFruits => 'ಹಣ್ಣು / ತೋಟಗಾರಿಕೆ ಬೆಳೆಗಳು';

  @override
  String get waterNeedHigh => 'ಹೆಚ್ಚು ನೀರು';

  @override
  String get waterNeedModerate => 'ಮಧ್ಯಮ ನೀರು';

  @override
  String get noCropsMatched => 'ನಿಮ್ಮ ಹುಡುಕಾಟಕ್ಕೆ ಯಾವುದೇ ಬೆಳೆ ಕಂಡುಬಂದಿಲ್ಲ.';

  @override
  String cropThresholdsApplied(String crop, int start, int stop) {
    return '$crop ತೇವಾಂಶ ಮಿತಿ ($start%–$stop%) ಅನ್ವಯಿಸಲಾಗಿದೆ.';
  }

  @override
  String get detailAutoApplyTitle => 'ಗುರಿ ಮಣ್ಣಿನ ತೇವಾಂಶ ಮತ್ತು ಸ್ವಯಂ ಅನ್ವಯ';

  @override
  String get detailCriticalDryLabel => 'ಪಂಪ್ ಆನ್ ಮಟ್ಟ (ಕೆಳಗೆ)';

  @override
  String get detailStopTargetLabel => 'ಪಂಪ್ ಆಫ್ ಮಟ್ಟ (ತಲುಪಿದಾಗ)';

  @override
  String get applyToControllerBtn => 'ನನ್ನ ನಿಯಂತ್ರಕಕ್ಕೆ ಅನ್ವಯಿಸಿ';

  @override
  String get detailScheduleTitle => 'ನೀರಾವರಿ ವೇಳಾಪಟ್ಟಿ ಮತ್ತು ವಿಧಾನ';

  @override
  String get detailBestTimeLabel => 'ನೀರು ಹಾಕಲು ಉತ್ತಮ ಸಮಯ';

  @override
  String get detailSeedlingStage => 'ಸಸಿ ಹಂತ';

  @override
  String get detailFloweringStage => 'ಹೂವು ಬಿಡುವ ಹಂತ';

  @override
  String get detailFruitingStage => 'ಕಾಯಿ / ಕೊಯ್ಲು ಹಂತ';

  @override
  String get detailMethodLabel => 'ಸೂಕ್ತ ನೀರಾವರಿ ವಿಧಾನ';

  @override
  String get detailSoilCareTitle => 'ಮಣ್ಣು ಮತ್ತು ಪೋಷಕಾಂಶ ಆರೈಕೆ';

  @override
  String get detailSoilDrainageLabel => 'ಮಣ್ಣು ಮತ್ತು ನೀರು ಬಸಿದುಹೋಗುವಿಕೆ';

  @override
  String get detailMulchLabel => 'ತೇವಾಂಶ ಉಳಿಸಲು ಮಲ್ಚಿಂಗ್';

  @override
  String get detailNutrientsLabel => 'ಸಾವಯವ ಮತ್ತು NPK ಪೋಷಣೆ';

  @override
  String get detailDiseasesTitle => 'ಸಾಮಾನ್ಯ ರೋಗಗಳು ಮತ್ತು ತಡೆಗಟ್ಟುವಿಕೆ';

  @override
  String get symptomsLabel => 'ಆರಂಭಿಕ ಲಕ್ಷಣಗಳು';

  @override
  String get detailCauseLabel => 'ತೇವಾಂಶ / ನೀರಿನ ಕಾರಣ';

  @override
  String get detailPreventionLabel => 'ತಡೆಗಟ್ಟುವಿಕೆ ಮತ್ತು ಚಿಕಿತ್ಸೆ';

  @override
  String get cropTomatoName => 'ಟೊಮೇಟೊ';

  @override
  String get cropTomatoBestTime => 'ಮುಂಜಾನೆ (6:00–8:30 AM) ಎಲೆಗಳು ಬೇಗ ಒಣಗಲು';

  @override
  String get cropTomatoSeedling => 'ಪ್ರತಿ 1–2 ದಿನಕ್ಕೆ ಬೇರಿನ ಬಳಿ ಹಗುರ ನೀರಾವರಿ';

  @override
  String get cropTomatoFlowering =>
      'ಪ್ರತಿ 2 ದಿನಕ್ಕೆ ಸ್ಥಿರ ನೀರು; ತೇವಾಂಶ ಕೊರತೆಯಾಗದಿರಲಿ';

  @override
  String get cropTomatoFruiting =>
      'ಹಣ್ಣು ಬಿರಿಯದಂತೆ ಪ್ರತಿ 1–2 ದಿನಕ್ಕೆ ನಿಯಮಿತ ನೀರು';

  @override
  String get cropTomatoMethod =>
      'ಬೇರಿನ ಭಾಗಕ್ಕೆ ಇನ್‌ಲೈನ್ ಹನಿ ನೀರಾವರಿ; ಮೇಲಿನಿಂದ ಸಿಂಪಡಿಸಬೇಡಿ';

  @override
  String get cropTomatoSoil =>
      'ನೀರು ಚೆನ್ನಾಗಿ ಬಸಿದುಹೋಗುವ ಲೋಮಿ ಮಣ್ಣು (pH 6.0–6.8); ಎತ್ತರದ ಮಡಿಗಳು ಉತ್ತಮ';

  @override
  String get cropTomatoMulch =>
      '5 ಸೆಂ.ಮೀ ಒಣ ಹುಲ್ಲು ಅಥವಾ ಮಲ್ಚ್ ಶೀಟ್ ಆವಿಯಾಗುವಿಕೆಯನ್ನು 40% ಕಡಿಮೆ ಮಾಡುತ್ತದೆ';

  @override
  String get cropTomatoNutrients =>
      'ನಾಟಿ ವೇಳೆ ಎರೆಹುಳು ಗೊಬ್ಬರ + ಕಾಯಿ ಕಟ್ಟುವಾಗ ಕ್ಯಾಲ್ಸಿಯಂ/ಪೊಟ್ಯಾಶ್ ನೀಡಿ';

  @override
  String get cropTomatoD1Name => 'ಆರಂಭಿಕ ಅಂಗಮಾರಿ (ಅಲ್ಟರ್ನೇರಿಯಾ)';

  @override
  String get cropTomatoD1Symptoms =>
      'ಕೆಳಗಿನ ಹಳೆಯ ಎಲೆಗಳ ಮೇಲೆ ಕಪ್ಪು ವೃತ್ತಾಕಾರದ ಚುಕ್ಕೆಗಳು ಮತ್ತು ಹಳದಿ ಬಣ್ಣ';

  @override
  String get cropTomatoD1Cause =>
      'ಸಂಜೆ ಎಲೆಗಳು ಒದ್ದೆಯಾಗುವುದು ಮತ್ತು ಮಣ್ಣಿನ ಸಿಂಚನ';

  @override
  String get cropTomatoD1Remedy =>
      'ಕೆಳಗಿನ ಎಲೆ ಕತ್ತರಿಸಿ, ಮುಂಜಾನೆ ಮಾತ್ರ ಹನಿ ನೀರು ಕೊಡಿ, ಬೇವಿನ ಎಣ್ಣೆ (3 ml/L) ಸಿಂಪಡಿಸಿ';

  @override
  String get cropTomatoD2Name => 'ಹಣ್ಣಿನ ಬುಡ ಕೊಳೆತ (ಬ್ಲಾಸಮ್ ಎಂಡ್ ರಾಟ್)';

  @override
  String get cropTomatoD2Symptoms =>
      'ಹಸಿ ಅಥವಾ ಮಾಗುತ್ತಿರುವ ಹಣ್ಣಿನ ಕೆಳತುದಿಯಲ್ಲಿ ಕಪ್ಪು ಗುಳಿ ಬಿದ್ದ ಕೊಳೆತ';

  @override
  String get cropTomatoD2Cause =>
      'ಮಣ್ಣು ಒಣಗಿ ಒಮ್ಮೆಲೆ ಹೆಚ್ಚು ನೀರು ಬೀಳುವುದರಿಂದ ಕ್ಯಾಲ್ಸಿಯಂ ಕೊರತೆ';

  @override
  String get cropTomatoD2Remedy =>
      'ಆಟೋ ಸೆನ್ಸಾರ್ ಮೂಲಕ ಸ್ಥಿರ 45–75% ತೇವಾಂಶ ಕಾಯ್ದುಕೊಳ್ಳಿ ಮತ್ತು ಕ್ಯಾಲ್ಸಿಯಂ ನೈಟ್ರೇಟ್ ನೀಡಿ';

  @override
  String get cropChiliName => 'ಮೆಣಸಿನಕಾಯಿ / ಕ್ಯಾಪ್ಸಿಕಂ';

  @override
  String get cropChiliBestTime => 'ಬೆಳಿಗ್ಗೆ (6:30–9:00 AM)';

  @override
  String get cropChiliSeedling =>
      'ಪ್ರತಿ 2 ದಿನಕ್ಕೆ ಹಗುರ ನೀರು; ಮೇಲ್ಮಣ್ಣು ತೇವವಿರಲಿ ಆದರೆ ಕೆಸರಾಗಬಾರದು';

  @override
  String get cropChiliFlowering =>
      'ಪ್ರತಿ 2–3 ದಿನಕ್ಕೆ ಮಧ್ಯಮ ನೀರು; ಹೂವು ಗಟ್ಟಿಯಾಗಲು ನೆರವಾಗುತ್ತದೆ';

  @override
  String get cropChiliFruiting =>
      'ಕಾಯಿ ಬೆಳೆಯುವಾಗ ಪ್ರತಿ 2 ದಿನಕ್ಕೆ ನಿಯಮಿತ ಹನಿ ನೀರಾವರಿ';

  @override
  String get cropChiliMethod =>
      'ಸಾಲಿನ ಬದಿಗೆ ಹನಿ ನೀರಾವರಿ ಅಥವಾ ಆಳವಿಲ್ಲದ ಕಾಲುವೆ (ಕಾಂಡಕ್ಕೆ ನೀರು ತಾಗದಿರಲಿ)';

  @override
  String get cropChiliSoil =>
      'ವೇಗವಾಗಿ ನೀರು ಬಸಿದುಹೋಗುವ ಮರಳು ಮಿಶ್ರಿತ ಎತ್ತರದ ಮಡಿಗಳು';

  @override
  String get cropChiliMulch =>
      'ಬೇಸಿಗೆಯಲ್ಲಿ ಬೇರು ತಂಪಾಗಿಡಲು ಒಣ ಎಲೆ ಅಥವಾ ಭತ್ತದ ಹುಲ್ಲಿನ ಮಲ್ಚ್ ಹಾಕಿ';

  @override
  String get cropChiliNutrients =>
      'ಕೊಟ್ಟಿಗೆ ಗೊಬ್ಬರ + ಬೇವಿನ ಹಿಂಡಿ; ವಾರಕ್ಕೊಮ್ಮೆ NPK 19:19:19 ನೀಡಿ';

  @override
  String get cropChiliD1Name => 'ಫೈಟೋಫ್ಥೋರಾ ಬೇರು ಮತ್ತು ಕಾಂಡ ಕೊಳೆತ';

  @override
  String get cropChiliD1Symptoms =>
      'ಹಸಿರು ಎಲೆಗಳಿದ್ದಾಗಲೇ ಗಿಡ ದಿಢೀರ್ ಬಾಡುವುದು ಮತ್ತು ಬುಡ ಕಪ್ಪಾಗುವುದು';

  @override
  String get cropChiliD1Cause =>
      '75% ಕ್ಕಿಂತ ಹೆಚ್ಚಿನ ತೇವಾಂಶ ಮತ್ತು ಕಾಂಡದ ಸುತ್ತ ನೀರು ನಿಲ್ಲುವುದು';

  @override
  String get cropChiliD1Remedy =>
      '38–70% ಮಿತಿ ಪಾಲಿಸಿ, ನೀರು ಬಸಿದುಹೋಗುವಂತೆ ಮಾಡಿ, ಬೇರಿಗೆ ಟ್ರೈಕೋಡರ್ಮಾ ದ್ರಾವಣ ಸುರಿಯಿರಿ';

  @override
  String get cropChiliD2Name => 'ಎಲೆ ಸುರುಳಿ ಮತ್ತು ನುಸಿ/ಥ್ರಿಪ್ಸ್ ಬಾಧೆ';

  @override
  String get cropChiliD2Symptoms =>
      'ಮೇಲಿನ ಎಳೆಯ ಎಲೆಗಳು ದೋಣಿಯಂತೆ ಮೇಲ್ಮುಖವಾಗಿ ಸುರುಳಿಯಾಗಿ ಕುಂಠಿತವಾಗುವುದು';

  @override
  String get cropChiliD2Cause =>
      'ಮಣ್ಣು ಅತಿಯಾಗಿ ಒಣಗುವುದರಿಂದ (<30%) ಗಿಡ ದುರ್ಬಲವಾಗಿ ನುಸಿ ಹೆಚ್ಚಾಗುತ್ತದೆ';

  @override
  String get cropChiliD2Remedy =>
      'ನಿಯಮಿತ ತೇವಾಂಶ ಕಾಪಾಡಿ, ಬೇವಿನ ಬೀಜದ ಕಷಾಯ (5%) ಅಥವಾ ಗಂಧಕ ಸಿಂಪಡಿಸಿ';

  @override
  String get cropOkraName => 'ಬೆಂಡೆಕಾಯಿ';

  @override
  String get cropOkraBestTime => 'ಮುಂಜಾನೆ (6:00–8:30 AM)';

  @override
  String get cropOkraSeedling =>
      'ಸಸಿ 15 ಸೆಂ.ಮೀ ಎತ್ತರ ಬರುವವರೆಗೆ ಪ್ರತಿ 3 ದಿನಕ್ಕೊಮ್ಮೆ';

  @override
  String get cropOkraFlowering => 'ಹೂವಿನ ಮೊಗ್ಗು ಅರಳುವಾಗ ಪ್ರತಿ 2–3 ದಿನಕ್ಕೊಮ್ಮೆ';

  @override
  String get cropOkraFruiting => 'ನಿರಂತರ ಕಾಯಿ ಕೊಯ್ಲಿನ ವೇಳೆ ಪ್ರತಿ 2 ದಿನಕ್ಕೊಮ್ಮೆ';

  @override
  String get cropOkraMethod =>
      'ಬೆಳೆ ಸಾಲಿನ ಉದ್ದಕ್ಕೂ ಹನಿ ನೀರಾವರಿ ಅಥವಾ ಪರ್ಯಾಯ ಸಾಲು ನೀರಾವರಿ';

  @override
  String get cropOkraSoil =>
      'ನೀರು ಚೆನ್ನಾಗಿ ಬಸಿಯುವ ಫಲವತ್ತಾದ ಮರಳು-ಲೋಮ್ ಮಣ್ಣು (pH 6.0–7.5)';

  @override
  String get cropOkraMulch =>
      'ಸಾಲುಗಳ ನಡುವೆ ಭತ್ತದ ಹೊಟ್ಟು ಅಥವಾ ಒಣ ಹುಲ್ಲು ಮಣ್ಣಿನ ತೇವ ಉಳಿಸುತ್ತದೆ';

  @override
  String get cropOkraNutrients =>
      'ಬಿತ್ತನೆ ವೇಳೆ ಕಾಂಪೋಸ್ಟ್ + ಅಜೋಸ್ಪಿರಿಲಮ್; 30 ದಿನಕ್ಕೆ ಸಾರಜನಕ ಮೇಲುಗೊಬ್ಬರ';

  @override
  String get cropOkraD1Name => 'ಬೂದಿ ರೋಗ (ಪೌಡರಿ ಮಿಲ್ಡ್ಯೂ)';

  @override
  String get cropOkraD1Symptoms =>
      'ಹಳೆಯ ಎಲೆಗಳ ಮೇಲ್ಭಾಗ ಮತ್ತು ಕೆಳಭಾಗದಲ್ಲಿ ಬಿಳಿ ಹಿಟ್ಟಿನಂತಹ ಪದರ';

  @override
  String get cropOkraD1Cause =>
      'ಹಸಿರುಮನೆಯಲ್ಲಿ ಹೆಚ್ಚಿನ ಆರ್ದ್ರತೆ ಮತ್ತು ತೇವದ ಮಣ್ಣು';

  @override
  String get cropOkraD1Remedy =>
      '40–70% ತೇವಾಂಶವಿರಲಿ, ಗಾಳಿಯಾಡಲು ಅಂತರವಿಡಿ, ಹುಳಿ ಮಜ್ಜಿಗೆ ಅಥವಾ ಗಂಧಕ (2 g/L) ಸಿಂಪಡಿಸಿ';

  @override
  String get cropOkraD2Name => 'ಹಳದಿ ನರ ಮೊಸಾಯಿಕ್ ರೋಗ';

  @override
  String get cropOkraD2Symptoms =>
      'ಎಲೆಯ ನರಗಳು ಹಳದಿಯಾಗಿ ಕಾಯಿಗಳು ಸಣ್ಣದಾಗಿ ಬಿಳಿ ಬಣ್ಣಕ್ಕೆ ತಿರುಗುವುದು';

  @override
  String get cropOkraD2Cause =>
      'ನೀರಿನ ಏರುಪೇರು ಮತ್ತು ಬಿಸಿಲಿನಲ್ಲಿ ಬಿಳಿನೊಣ ಹರಡುವಿಕೆ';

  @override
  String get cropOkraD2Remedy =>
      'ರೋಗಗ್ರಸ್ತ ಗಿಡ ತಕ್ಷಣ ತೆಗೆದುಹಾಕಿ, ಸ್ಥಿರ ನೀರಾವರಿ ಮತ್ತು ಹಳದಿ ಅಂಟು ಬಲೆ/ಬೇವಿನ ಎಣ್ಣೆ ಬಳಸಿ';

  @override
  String get cropBrinjalName => 'ಬದನೆಕಾಯಿ';

  @override
  String get cropBrinjalBestTime => 'ಬೆಳಿಗ್ಗೆ (6:00–9:00 AM)';

  @override
  String get cropBrinjalSeedling =>
      'ನಾಟಿ ಮಾಡಿದ 2 ವಾರಗಳವರೆಗೆ ಪ್ರತಿ 2–3 ದಿನಕ್ಕೊಮ್ಮೆ';

  @override
  String get cropBrinjalFlowering => 'ಹೂವು ಉದುರದಂತೆ ಪ್ರತಿ 2 ದಿನಕ್ಕೊಮ್ಮೆ';

  @override
  String get cropBrinjalFruiting =>
      'ಹೊಳಪಿನ ಕಾಯಿಗಳಿಗಾಗಿ ಪ್ರತಿ 2 ದಿನಕ್ಕೊಮ್ಮೆ ಸ್ಥಿರ ನೀರು';

  @override
  String get cropBrinjalMethod =>
      'ಗಿಡದ ಬುಡಕ್ಕೆ ಹನಿ ನೀರಾವರಿ ಅಥವಾ ಬೋದು-ಕಾಲುವೆ ವಿಧಾನ';

  @override
  String get cropBrinjalSoil =>
      'ಆಳವಾದ, ನೀರು ಬಸಿದುಹೋಗುವ ಲೋಮಿ ಮಣ್ಣು; ನೀರು ನಿಲ್ಲುವ ಜೇಡಿ ಮಣ್ಣು ಬೇಡ';

  @override
  String get cropBrinjalMulch =>
      'ಒಣ ಹುಲ್ಲಿನ ಮಲ್ಚ್ ಮಣ್ಣಿನ ಸಿಂಚನ ತಡೆಯುತ್ತದೆ ಮತ್ತು ತಾಪಮಾನ ಸಮತೋಲನಗೊಳಿಸುತ್ತದೆ';

  @override
  String get cropBrinjalNutrients =>
      'ಚೆನ್ನಾಗಿ ಕಳಿತ ಕೊಟ್ಟಿಗೆ ಗೊಬ್ಬರ + ಕಾಯಿ ಹಂತದಲ್ಲಿ ಬೂದಿ/ಪೊಟ್ಯಾಶ್';

  @override
  String get cropBrinjalD1Name => 'ಬ್ಯಾಕ್ಟೀರಿಯಾ ಬಾಡು ರೋಗ';

  @override
  String get cropBrinjalD1Symptoms =>
      'ಎಲೆ ಹಳದಿಯಾಗದೆ ದಿಢೀರ್ ಬಾಡುವುದು; ಕಾಂಡ ನೀರಿನಲ್ಲಿಟ್ಟರೆ ಬಿಳಿ ರಸ ಬರುವುದು';

  @override
  String get cropBrinjalD1Cause =>
      'ಬಿಸಿ ಮಣ್ಣಿನಲ್ಲಿ ನೀರು ನಿಂತರೆ (>75%) ಬ್ಯಾಕ್ಟೀರಿಯಾ ಬೇರು ಪ್ರವೇಶಿಸುತ್ತದೆ';

  @override
  String get cropBrinjalD1Remedy =>
      '42–72% ತೇವಾಂಶ ಕಾಯ್ದುಕೊಳ್ಳಿ, ಟ್ರೈಕೋಡರ್ಮಾ/ಸ್ಯೂಡೋಮೊನಾಸ್ ಹಾಕಿ, ಬಾಡಿದ ಗಿಡ ತೆಗೆಯಿರಿ';

  @override
  String get cropBrinjalD2Name => 'ಫೋಮೋಪ್ಸಿಸ್ ಎಲೆ ಮಚ್ಚೆ ಮತ್ತು ಕಾಯಿ ಕೊಳೆತ';

  @override
  String get cropBrinjalD2Symptoms =>
      'ಎಲೆಗಳ ಮೇಲೆ ಬೂದು-ಕಂದು ವೃತ್ತಾಕಾರದ ಮಚ್ಚೆ ಮತ್ತು ಕಾಯಿಯ ಮೇಲೆ ಮೃದು ಕೊಳೆತ';

  @override
  String get cropBrinjalD2Cause => 'ಕೆಳಗಿನ ಕಾಯಿಗಳಿಗೆ ಮಣ್ಣಿನ ನೀರು ಸಿಡಿಯುವುದು';

  @override
  String get cropBrinjalD2Remedy =>
      'ಹನಿ ನೀರಾವರಿ ಮಾತ್ರ ಬಳಸಿ, ಭಾರವಾದ ಕೊಂಬೆಗಳಿಗೆ ಆಧಾರ ಕೊಡಿ, ಜೈವಿಕ ಶಿಲೀಂಧ್ರನಾಶಕ ಸಿಂಪಡಿಸಿ';

  @override
  String get cropCucumberName => 'ಸೌತೆಕಾಯಿ';

  @override
  String get cropCucumberBestTime => 'ಮುಂಜಾನೆ (ರಾತ್ರಿ ಎಲೆಗಳು ಒದ್ದೆಯಾಗಿರಬಾರದು)';

  @override
  String get cropCucumberSeedling =>
      'ಮೇಲ್ಮಟ್ಟದ ಬೇರುಗಳಿಗೆ ಪ್ರತಿದಿನ ಅಥವಾ ದಿನಬಿಟ್ಟು ಹಗುರ ಹನಿ ನೀರು';

  @override
  String get cropCucumberFlowering =>
      'ಪ್ರತಿದಿನ ಮಧ್ಯಮ ನೀರು; ಒಣಗಿದರೆ ಪರಾಗಸ್ಪರ್ಶಕ್ಕೆ ತೊಂದರೆ';

  @override
  String get cropCucumberFruiting =>
      'ಕಾಯಿ ಕಹಿಯಾಗದಂತೆ ಪ್ರತಿದಿನ ನಿಯಮಿತ ನೀರು ಅಗತ್ಯ';

  @override
  String get cropCucumberMethod =>
      'ಚಪ್ಪರದ ಸಾಲುಗಳ ಬುಡದಲ್ಲಿ ನಿಧಾನ ಹರಿವಿನ ಹನಿ ನೀರಾವರಿ ಟೇಪ್';

  @override
  String get cropCucumberSoil =>
      'ಸಾವಯವ ಅಂಶ ಹೆಚ್ಚಿರುವ, ಬೇಗ ನೀರು ಬಸಿಯುವ ಎತ್ತರದ ಮಡಿಗಳು';

  @override
  String get cropCucumberMulch =>
      'ಬೆಳ್ಳಿ-ಕಪ್ಪು ಪ್ಲಾಸ್ಟಿಕ್ ಅಥವಾ ಸ್ವಚ್ಛ ಹುಲ್ಲಿನ ಮಲ್ಚ್ ಹಣ್ಣು ಕೊಳೆಯುವುದನ್ನು ತಡೆಯುತ್ತದೆ';

  @override
  String get cropCucumberNutrients =>
      'ಸಮೃದ್ಧ ಕಾಂಪೋಸ್ಟ್ + ವಾರಕ್ಕೊಮ್ಮೆ ಪೊಟ್ಯಾಶಿಯಂ ಮಿಶ್ರಿತ ದ್ರವ ಗೊಬ್ಬರ';

  @override
  String get cropCucumberD1Name => 'ತುಪ್ಪಳ ಬೂದಿ ರೋಗ (ಡೌನಿ ಮಿಲ್ಡ್ಯೂ)';

  @override
  String get cropCucumberD1Symptoms =>
      'ಎಲೆಯ ಮೇಲ್ಭಾಗದಲ್ಲಿ ಚೌಕಾಕಾರದ ಹಳದಿ ಮಚ್ಚೆ ಮತ್ತು ಕೆಳಭಾಗದಲ್ಲಿ ಬೂದು ಪದರ';

  @override
  String get cropCucumberD1Cause =>
      'ರಾತ್ರಿ ಎಲೆಗಳ ಮೇಲಿನ ತೇವಾಂಶ ಮತ್ತು 80% ಕ್ಕಿಂತ ಹೆಚ್ಚಿನ ಆರ್ದ್ರತೆ';

  @override
  String get cropCucumberD1Remedy =>
      'ಮುಂಜಾನೆ ಮಾತ್ರ ನೀರು ಕೊಡಿ (50–80%), ಗಾಳಿಯಾಡುವಂತೆ ಮಾಡಿ, ಬೇವಿನ ಎಣ್ಣೆ ಸಿಂಪಡಿಸಿ';

  @override
  String get cropCucumberD2Name => 'ಪಿಥಿಯಂ ಬೇರು ಮತ್ತು ಹತ್ತಿ ಕೊಳೆತ';

  @override
  String get cropCucumberD2Symptoms =>
      'ಮಣ್ಣಿನ ಮಟ್ಟದಲ್ಲಿ ಬಳ್ಳಿ ಮೆತ್ತಗಾಗಿ ಬೀಳುವುದು ಅಥವಾ ನೆಲ ತಾಗಿದ ಕಾಯಿಗೆ ಬಿಳಿ ಬೂಷ್ಟು';

  @override
  String get cropCucumberD2Cause =>
      'ನೀರು ಬಸಿಯದೆ ಮಡಿ ಅತಿಯಾಗಿ ತೇವವಾಗುವುದು (>85%)';

  @override
  String get cropCucumberD2Remedy =>
      'ಬಳ್ಳಿಯನ್ನು ಚಪ್ಪರಕ್ಕೆ ಹಬ್ಬಿಸಿ, ತೇವಾಂಶ 80% ಮೀರದಂತೆ ನೋಡಿಕೊಳ್ಳಿ, ಟ್ರೈಕೋಡರ್ಮಾ ಬಳಸಿ';

  @override
  String get cropSpinachName => 'ಪಾಲಕ್ ಮತ್ತು ಸೊಪ್ಪು';

  @override
  String get cropSpinachBestTime => 'ಮುಂಜಾನೆ (6:00–8:00 AM)';

  @override
  String get cropSpinachSeedling =>
      'ಮಣ್ಣು ಗಟ್ಟಿಯಾಗದಂತೆ ಪ್ರತಿದಿನ ಹಗುರ ತುಂತುರು ಅಥವಾ ಹನಿ ನೀರು';

  @override
  String get cropSpinachFlowering =>
      'ಬೇಗ ಹೂ ಬಿಡದಂತೆ ಪ್ರತಿ 1–2 ದಿನಕ್ಕೆ ಸ್ಥಿರ ಹಗುರ ನೀರು';

  @override
  String get cropSpinachFruiting =>
      'ಕೊಯ್ಲಿಗೆ ಮುನ್ನ ಮುಂಜಾನೆ ಹಗುರ ನೀರು ಕೊಟ್ಟರೆ ಸೊಪ್ಪು ತಾಜಾವಾಗಿರುತ್ತದೆ';

  @override
  String get cropSpinachMethod =>
      'ಬೆಳಿಗ್ಗೆ ಮೈಕ್ರೋ-ಸ್ಪ್ರಿಂಕ್ಲರ್ ಅಥವಾ ಹತ್ತಿರದ ಹನಿ ನೀರಾವರಿ';

  @override
  String get cropSpinachSoil => 'ಮೇಲ್ಮೈಯಲ್ಲಿ ನೀರು ನಿಲ್ಲದ ಸಡಿಲ ಫಲವತ್ತಾದ ಮಣ್ಣು';

  @override
  String get cropSpinachMulch =>
      'ಸಣ್ಣ ಕಾಂಪೋಸ್ಟ್ ಪದರ ಮೇಲ್ಮಟ್ಟದ ತೇವಾಂಶವನ್ನು ಕಾಪಾಡುತ್ತದೆ';

  @override
  String get cropSpinachNutrients =>
      'ಪ್ರತಿ 15 ದಿನಕ್ಕೆ ಸಾರಜನಕಯುಕ್ತ ಎರೆಹುಳು ಗೊಬ್ಬರ ಅಥವಾ ಜೀವಾಮೃತ';

  @override
  String get cropSpinachD1Name => 'ಸಸಿ ಕೊಳೆತ (ಡ್ಯಾಂಪಿಂಗ್ ಆಫ್)';

  @override
  String get cropSpinachD1Symptoms =>
      'ಎಳೆಯ ಸಸಿಗಳು ಮಣ್ಣಿನ ಬಳಿ ಕಾಂಡ ಕೊಳೆತು ಬೀಳುವುದು';

  @override
  String get cropSpinachD1Cause =>
      'ಮೇಲ್ಮೈಯಲ್ಲಿ ನೀರು ನಿಲ್ಲುವುದು ಮತ್ತು ಅತಿಯಾದ ತೇವ (>85%)';

  @override
  String get cropSpinachD1Remedy =>
      '80% ನಲ್ಲಿ ನೀರು ನಿಲ್ಲಿಸಿ, ದಟ್ಟ ಸಸಿ ತೆಳುವಾಗಿಸಿ, ಟ್ರೈಕೋಡರ್ಮಾ ಜೈವಿಕ ಏಜೆಂಟ್ ಹಾಕಿ';

  @override
  String get cropSpinachD2Name => 'ಸರ್ಕೋಸ್ಪೋರಾ ಎಲೆ ಚುಕ್ಕೆ';

  @override
  String get cropSpinachD2Symptoms =>
      'ಎಲೆಗಳ ಮೇಲೆ ಕಂದು ಅಂಚಿನ ಸಣ್ಣ ತಿಳಿ ಚುಕ್ಕೆಗಳು';

  @override
  String get cropSpinachD2Cause =>
      'ಸಂಜೆ ಸಿಂಪಡಣೆಯಿಂದ ರಾತ್ರಿಯಿಡೀ ಎಲೆ ಒದ್ದೆಯಾಗಿರುವುದು';

  @override
  String get cropSpinachD2Remedy =>
      'ಮುಂಜಾನೆ ಮಾತ್ರ 55–80% ಮಟ್ಟಕ್ಕೆ ನೀರು ಹಾಕಿ, ಬೇವಿನ ದ್ರಾವಣ ಸಿಂಪಡಿಸಿ';

  @override
  String get cropOnionName => 'ಈರುಳ್ಳಿ';

  @override
  String get cropOnionBestTime => 'ಬೆಳಿಗ್ಗೆ (6:30–9:00 AM)';

  @override
  String get cropOnionSeedling =>
      'ಮೇಲ್ಮಟ್ಟದ ಬೇರುಗಳಿಗೆ ಪ್ರತಿ 2–3 ದಿನಕ್ಕೆ ಹಗುರ ನೀರು';

  @override
  String get cropOnionFlowering =>
      'ಎಲೆ ಮತ್ತು ಗಡ್ಡೆ ಬೆಳವಣಿಗೆ ವೇಳೆ ಪ್ರತಿ 3 ದಿನಕ್ಕೆ ಸ್ಥಿರ ನೀರು';

  @override
  String get cropOnionFruiting =>
      'ಎಲೆ ಬಾಗಿದಾಗ ನೀರು ಕಡಿಮೆ ಮಾಡಿ (ಕೊಯ್ಲಿಗೆ 10 ದಿನ ಮೊದಲು ನಿಲ್ಲಿಸಿ)';

  @override
  String get cropOnionMethod => 'ಎತ್ತರದ ಮಡಿಗಳಲ್ಲಿ ಹನಿ ನೀರಾವರಿ ಟೇಪ್';

  @override
  String get cropOnionSoil =>
      'ಗಟ್ಟಿಯಾಗದ ಸಡಿಲ ಮರಳು-ಲೋಮ್ ಮಣ್ಣು; ನೀರು ನಿಂತರೆ ಗಡ್ಡೆ ಕೊಳೆಯುತ್ತದೆ';

  @override
  String get cropOnionMulch =>
      'ಕತ್ತರಿಸಿದ ಒಣ ಹುಲ್ಲು ಬೇರು ತಂಪಾಗಿಡುತ್ತದೆ ಮತ್ತು ಕಳೆ ತಡೆಯುತ್ತದೆ';

  @override
  String get cropOnionNutrients =>
      'ಗಂಧಕಯುಕ್ತ ಕಾಂಪೋಸ್ಟ್ + ಆರಂಭದಲ್ಲಿ ಸಮತೋಲಿತ NPK; ಕೊನೆಯಲ್ಲಿ ಸಾರಜನಕ ಬೇಡ';

  @override
  String get cropOnionD1Name => 'ನೇರಳೆ ಮಚ್ಚೆ ರೋಗ (ಪರ್ಪಲ್ ಬ್ಲಾಚ್)';

  @override
  String get cropOnionD1Symptoms =>
      'ಎಲೆಗಳ ಮೇಲೆ ಹಳದಿ ಅಂಚಿನ ನೇರಳೆ ಬಣ್ಣದ ಆಳವಾದ ಮಚ್ಚೆಗಳು';

  @override
  String get cropOnionD1Cause =>
      'ರಾತ್ರಿ ಮಂಜು/ಮೇಲಿನ ನೀರಿನ ಜೊತೆ ಅತಿಯಾದ ಮಣ್ಣಿನ ತೇವ (>75%)';

  @override
  String get cropOnionD1Remedy =>
      'ಹನಿ ನೀರಾವರಿಯಲ್ಲಿ 45–70% ಕಾಯ್ದುಕೊಳ್ಳಿ, ಸಂಜೆ ನೀರು ಬೇಡ, ಬೇವಿನ ಎಣ್ಣೆ/ತಾಮ್ರ ಸಿಂಪಡಿಸಿ';

  @override
  String get cropOnionD2Name => 'ಗಡ್ಡೆ ಬುಡ ಕೊಳೆತ';

  @override
  String get cropOnionD2Symptoms =>
      'ಎಲೆಯ ತುದಿ ಹಳದಿಯಾಗಿ ಒಣಗಿ ಗಡ್ಡೆಯ ಬುಡ ಮೃದುವಾಗಿ ಕೊಳೆಯುವುದು';

  @override
  String get cropOnionD2Cause =>
      'ಗಡ್ಡೆ ಬಲಿಯುವ ಕೊನೆಯ ಹಂತದಲ್ಲಿ ಹೆಚ್ಚು ತೇವಾಂಶ (>70%)';

  @override
  String get cropOnionD2Remedy =>
      'ಗಡ್ಡೆ ಬಲಿಯುವಾಗ ನೀರಿನ ಮಿತಿ ಕಡಿಮೆ ಮಾಡಿ, ಬಸಿಗಾಲುವೆ ಸರಿಪಡಿಸಿ ಮತ್ತು ಟ್ರೈಕೋಡರ್ಮಾ ಬಳಸಿ';

  @override
  String get cropBananaName => 'ಬಾಳೆ';

  @override
  String get cropBananaBestTime => 'ಬೆಳಿಗ್ಗೆ (6:00–10:00 AM)';

  @override
  String get cropBananaSeedling =>
      'ಗಿಡ ನೆಟ್ಟ ನಂತರ ಬೇರು ಹಿಡಿಯುವವರೆಗೆ ಪ್ರತಿ 2 ದಿನಕ್ಕೊಮ್ಮೆ';

  @override
  String get cropBananaFlowering =>
      'ಗೊನೆ ಬಿಡುವ ಹಂತದಲ್ಲಿ ಪ್ರತಿದಿನ/ದಿನಬಿಟ್ಟು ಸ್ಥಿರ ಹನಿ ನೀರು';

  @override
  String get cropBananaFruiting =>
      'ಕಾಯಿ ತುಂಬಿಕೊಳ್ಳಲು ಪ್ರತಿ 1–2 ದಿನಕ್ಕೆ ನಿಯಮಿತ ನೀರು';

  @override
  String get cropBananaMethod =>
      'ಗಿಡದ ಸುತ್ತ ಎರಡು ಡ್ರಿಪ್ಪರ್‌ಗಳೊಂದಿಗೆ ವೃತ್ತಾಕಾರದ ಹನಿ ನೀರಾವರಿ';

  @override
  String get cropBananaSoil =>
      '1 ಮೀಟರ್ ಆಳದವರೆಗೆ ನೀರು ಬಸಿಯುವ ಫಲವತ್ತಾದ ಲೋಮಿ ಮಣ್ಣು';

  @override
  String get cropBananaMulch =>
      'ಬಾಳೆಯ ಒಣ ಎಲೆಗಳ ಮಲ್ಚ್ ಮಣ್ಣಿನಲ್ಲಿ ಹೆಚ್ಚಿನ ತೇವಾಂಶ ಉಳಿಸುತ್ತದೆ';

  @override
  String get cropBananaNutrients =>
      'ಅಧಿಕ ಪೋಷಣೆ ಬೇಕು: ಕೊಟ್ಟಿಗೆ ಗೊಬ್ಬರ + ಪೊಟ್ಯಾಶ್ (ಬೂದಿ/MOP) ಮತ್ತು ಜೀವಾಣು ಗೊಬ್ಬರ';

  @override
  String get cropBananaD1Name => 'ಪನಾಮಾ ಬಾಡು ರೋಗ';

  @override
  String get cropBananaD1Symptoms =>
      'ಹಳೆಯ ಕೆಳಗಿನ ಎಲೆಗಳು ಅಂಚಿನಿಂದ ಹಳದಿಯಾಗಿ ಕಾಂಡದ ಬಳಿ ಮುರಿದು ಬೀಳುವುದು';

  @override
  String get cropBananaD1Cause => 'ನೀರು ನಿಲ್ಲುವ ಆಮ್ಲೀಯ ಗುಂಡಿಗಳು (>85% ತೇವಾಂಶ)';

  @override
  String get cropBananaD1Remedy =>
      'ಪ್ರವಾಹ ನೀರಾವರಿ ತಪ್ಪಿಸಿ 55–80% ಹನಿ ನೀರು ಕೊಡಿ, ಸುಣ್ಣ + ಟ್ರೈಕೋಡರ್ಮಾ ಬಳಸಿ';

  @override
  String get cropBananaD2Name => 'ಸಿಗಟೋಕಾ ಎಲೆ ಚುಕ್ಕೆ';

  @override
  String get cropBananaD2Symptoms =>
      'ಎಲೆಯ ಮೇಲೆ ತಿಳಿ ಹಳದಿ ಗೆರೆಗಳು ಕಪ್ಪು-ಕಂದು ಒಣ ಮಚ್ಚೆಗಳಾಗುವುದು';

  @override
  String get cropBananaD2Cause =>
      'ಹೆಚ್ಚಿನ ಆರ್ದ್ರತೆ ಮತ್ತು ಹೆಚ್ಚುವರಿ ಕಂದುಗಳನ್ನು ಕತ್ತರಿಸದಿರುವುದು';

  @override
  String get cropBananaD2Remedy =>
      'ಅನಗತ್ಯ ಕಂದುಗಳನ್ನು ತೆಗೆಯಿರಿ, ರೋಗಗ್ರಸ್ತ ಎಲೆ ಕತ್ತರಿಸಿ, ನೀರು ಬಸಿಯುವಂತೆ ಮಾಡಿ';

  @override
  String get cropPapayaName => 'ಪಪ್ಪಾಯಿ';

  @override
  String get cropPapayaBestTime => 'ಮುಂಜಾನೆ (6:00–8:30 AM)';

  @override
  String get cropPapayaSeedling =>
      'ಮುಖ್ಯ ಕಾಂಡದಿಂದ ದೂರದಲ್ಲಿ ಪ್ರತಿ 2–3 ದಿನಕ್ಕೊಮ್ಮೆ ಹಗುರ ನೀರು';

  @override
  String get cropPapayaFlowering =>
      'ಹೂವು ಉದುರದಂತೆ ಪ್ರತಿ 2–3 ದಿನಕ್ಕೆ ಮಧ್ಯಮ ಹನಿ ನೀರು';

  @override
  String get cropPapayaFruiting =>
      'ಬೇಸಿಗೆಯಲ್ಲಿ ಪ್ರತಿ 2 ದಿನಕ್ಕೆ; ಮಳೆ/ಚಳಿಗಾಲದಲ್ಲಿ ಅರ್ಧಕ್ಕೆ ಇಳಿಸಿ';

  @override
  String get cropPapayaMethod =>
      'ಕಾಂಡದಿಂದ 30–45 ಸೆಂ.ಮೀ ದೂರದಲ್ಲಿ ಡಬಲ್-ರಿಂಗ್ ಹನಿ ನೀರಾವರಿ';

  @override
  String get cropPapayaSoil =>
      'ಬೇಗ ನೀರು ಬಸಿಯುವ ಮರಳು-ಲೋಮ್ ಮಣ್ಣು; 24 ಗಂಟೆ ನೀರು ನಿಂತರೂ ಬೇರು ಸಾಯುತ್ತದೆ';

  @override
  String get cropPapayaMulch =>
      'ಕಾಂಡದಿಂದ 15 ಸೆಂ.ಮೀ ಹೊರಗೆ ಮಲ್ಚ್ ಹಾಕಿ (ಕಾಂಡಕ್ಕೆ ತೇವ ತಾಗದಿರಲಿ)';

  @override
  String get cropPapayaNutrients =>
      'ಕಾಂಪೋಸ್ಟ್ + ಬೋರಾನ್/ಜಿಂಕ್ ಲಘು ಪೋಷಕಾಂಶಗಳು + ಸಿಹಿ ಹಣ್ಣಿಗೆ ಪೊಟ್ಯಾಶ್';

  @override
  String get cropPapayaD1Name => 'ಕಾಂಡ ಬುಡ ಮತ್ತು ಬೇರು ಕೊಳೆತ (ಪಿಥಿಯಂ)';

  @override
  String get cropPapayaD1Symptoms =>
      'ಮಣ್ಣಿನ ಬಳಿ ತೊಗಟೆ ಮೆತ್ತಗಾಗಿ ಕೊಳೆಯುವುದು, ಎಲೆ ಹಳದಿಯಾಗಿ ಮರ ಬೀಳುವುದು';

  @override
  String get cropPapayaD1Cause => 'ಕಾಂಡದ ಸುತ್ತ ನೀರು ನಿಲ್ಲುವುದು (>72% ತೇವಾಂಶ)';

  @override
  String get cropPapayaD1Remedy =>
      'ಕಾಂಡದಿಂದ 30 ಸೆಂ.ಮೀ ದೂರ 45–70% ಹನಿ ನೀರು ಕೊಡಿ, ಬುಡಕ್ಕೆ ಮಣ್ಣು ಏರಿಸಿ ಟ್ರೈಕೋಡರ್ಮಾ ಸುರಿಯಿರಿ';

  @override
  String get cropPapayaD2Name => 'ಬೂದಿ ರೋಗ (ಪೌಡರಿ ಮಿಲ್ಡ್ಯೂ)';

  @override
  String get cropPapayaD2Symptoms =>
      'ಎಲೆಯ ಕೆಳಭಾಗದಲ್ಲಿ ಬಿಳಿ ಪುಡಿ ಕಾಣಿಸಿ ಎಲೆ ಬೇಗ ಉದುರುವುದು';

  @override
  String get cropPapayaD2Cause =>
      'ದಟ್ಟ ಎಲೆಗಳ ಕೆಳಗೆ ಆರ್ದ್ರತೆ ಮತ್ತು ಮೇಲಿನಿಂದ ನೀರು ಸಿಂಪಡಣೆ';

  @override
  String get cropPapayaD2Remedy =>
      'ಬೇರಿಗೆ ಮಾತ್ರ ನೀರು ಹಾಕಿ, ಒಣ ಎಲೆ ತೊಟ್ಟು ತೆಗೆಯಿರಿ, ಗಂಧಕ (2 g/L) ಅಥವಾ ಬೇವಿನ ಎಣ್ಣೆ ಸಿಂಪಡಿಸಿ';

  @override
  String get settingsCropPresetsTitle => 'ತ್ವರಿತ ಬೆಳೆ ಆಯ್ಕೆಗಳು';

  @override
  String get settingsCropPresetsSub =>
      'ಸೂಕ್ತ ನೀರು ಪ್ರಾರಂಭ ಮತ್ತು ನಿಲುಗಡೆ ಮಿತಿಗಳನ್ನು ಹೊಂದಿಸಲು ಬೆಳೆಯನ್ನು ಒತ್ತಿರಿ.';

  @override
  String get settingsIrrigationTitle => 'ಸ್ವಯಂಚಾಲಿತ ನೀರಾವರಿ ಮಿತಿಗಳು';

  @override
  String get settingsIrrigationSub =>
      'ತೋಟದ ಪಂಪ್ ಯಾವಾಗ ಆನ್ ಮತ್ತು ಆಫ್ ಆಗಬೇಕೆಂದು ಹೊಂದಿಸಿ.';

  @override
  String get soilStartLabel => 'ಇದಕ್ಕಿಂತ ಕಡಿಮೆಯಾದರೆ ನೀರು ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get soilStopLabel => 'ಇಲ್ಲಿ ತಲುಪಿದಾಗ ನೀರು ನಿಲ್ಲಿಸಿ';

  @override
  String get settingsTankTitle => 'ಟ್ಯಾಂಕ್ ನೀರು ತುಂಬುವ ಮಿತಿಗಳು';

  @override
  String get settingsTankSub =>
      'ಟ್ಯಾಂಕ್ ಮರುಪೂರಣ ಪಂಪ್ ಯಾವಾಗ ಆನ್ ಮತ್ತು ಆಫ್ ಆಗಬೇಕೆಂದು ನಿಯಂತ್ರಿಸುತ್ತದೆ.';

  @override
  String get tankLowLabel => 'ಇದಕ್ಕಿಂತ ಕಡಿಮೆಯಾದರೆ ಟ್ಯಾಂಕ್ ತುಂಬಿಸಿ';

  @override
  String get tankFullLabel => 'ಇಲ್ಲಿ ತಲುಪಿದಾಗ ಟ್ಯಾಂಕ್ ತುಂಬುವಿಕೆ ನಿಲ್ಲಿಸಿ';

  @override
  String get safetyFloorNote =>
      'ಸುರಕ್ಷತಾ ನಿಯಮ: ಟ್ಯಾಂಕ್ ಕಚ್ಚಾ ಮೌಲ್ಯ <= 100 ಇದ್ದರೆ ನೀರಾವರಿ ಪಂಪ್ ಯಾವಾಗಲೂ ಲಾಕ್ ಆಗಿರುತ್ತದೆ.';

  @override
  String get settingsCalibrationTitle =>
      'ಸೆನ್ಸಾರ್ ಕ್ಯಾಲಿಬ್ರೇಶನ್ (ಕಚ್ಚಾ ಮೌಲ್ಯಗಳು)';

  @override
  String get settingsCalibrationSub =>
      'ತಾಂತ್ರಿಕ ವಿಭಾಗ: ಹೊಸ ಮಣ್ಣಿನ ಸೆನ್ಸಾರ್ ಹಾಕಿದಾಗ ಮಾತ್ರ ಕಚ್ಚಾ ಮೌಲ್ಯಗಳನ್ನು ಬದಲಾಯಿಸಿ.';

  @override
  String get dryRawLabel => 'ಒಣ ಗಾಳಿ ಮೌಲ್ಯ (0%)';

  @override
  String get wetRawLabel => 'ನೀರಿನಲ್ಲಿ ಮುಳುಗಿಸಿದ ಮೌಲ್ಯ (100%)';

  @override
  String liveCalPreview(int raw, int pct) {
    return 'ಪ್ರಸ್ತುತ ಸೆನ್ಸಾರ್ ಕಚ್ಚಾ $raw = ಈ ಸೆಟ್ಟಿಂಗ್‌ನಲ್ಲಿ $pct%';
  }

  @override
  String get serialPayloadPreview => 'ಸಾಧನಕ್ಕೆ ಕಳುಹಿಸುವ ಆಜ್ಞೆ';

  @override
  String get resetDefaultsBtn => 'ಮೂಲ ಸೆಟ್ಟಿಂಗ್ಸ್';

  @override
  String get saveAndSyncBtn => 'ಉಳಿಸಿ ಮತ್ತು ಸಾಧನಕ್ಕೆ ಕಳುಹಿಸಿ';

  @override
  String get saveAndSyncUnsavedBtn => 'ಉಳಿಸಿ ಮತ್ತು ಸಾಧನಕ್ಕೆ ಕಳುಹಿಸಿ *';

  @override
  String get savedLocallyNote =>
      'ಫೋನ್‌ನಲ್ಲಿ ಉಳಿಸಲಾಗಿದೆ. ಸಾಧನಕ್ಕೆ ಕಳುಹಿಸಲು ಸಂಪರ್ಕಿಸಿ.';

  @override
  String get syncedSuccessNote =>
      'ಸೆಟ್ಟಿಂಗ್ಸ್ ಉಳಿಸಲಾಗಿದೆ ಮತ್ತು ನಿಮ್ಮ ಸಾಧನಕ್ಕೆ ಕಳುಹಿಸಲಾಗಿದೆ!';

  @override
  String get defaultsRestoredNote =>
      'ಮೂಲ ಮೌಲ್ಯಗಳು ಮರಳಿವೆ. ಅನ್ವಯಿಸಲು \"ಉಳಿಸಿ ಮತ್ತು ಸಾಧನಕ್ಕೆ ಕಳುಹಿಸಿ\" ಒತ್ತಿರಿ.';

  @override
  String get errSoilStartRange => 'ನೀರು ಪ್ರಾರಂಭ % 5% ರಿಂದ 90% ಒಳಗಿರಬೇಕು.';

  @override
  String get errSoilStopRange => 'ನೀರು ನಿಲುಗಡೆ % 10% ರಿಂದ 98% ಒಳಗಿರಬೇಕು.';

  @override
  String get errSoilHysteresis =>
      'ನೀರು ನಿಲುಗಡೆ % ಪ್ರಾರಂಭ % ಕ್ಕಿಂತ ಕನಿಷ್ಠ 5% ಹೆಚ್ಚಿರಬೇಕು.';

  @override
  String get errDryRawRange => 'ಒಣ ಕಚ್ಚಾ ಮೌಲ್ಯ 100 ರಿಂದ 1023 ಒಳಗಿರಬೇಕು.';

  @override
  String get errWetRawRange => 'ತೇವ ಕಚ್ಚಾ ಮೌಲ್ಯ 0 ರಿಂದ 900 ಒಳಗಿರಬೇಕು.';

  @override
  String get errCalSpan =>
      'ಒಣ ಮತ್ತು ತೇವ ಕಚ್ಚಾ ಮೌಲ್ಯಗಳ ನಡುವೆ ಕನಿಷ್ಠ 50 ವ್ಯತ್ಯಾಸವಿರಬೇಕು.';

  @override
  String get errTankLowRange =>
      'ಟ್ಯಾಂಕ್ ಕಡಿಮೆ ಮಿತಿ 100 ಕ್ಕಿಂತ ಹೆಚ್ಚಿರಬೇಕು (101–850).';

  @override
  String get errTankFullGap =>
      'ಟ್ಯಾಂಕ್ ಪೂರ್ಣ ಮಿತಿ ಕಡಿಮೆ ಮಿತಿಗಿಂತ ಕನಿಷ್ಠ 40 ಹೆಚ್ಚಿರಬೇಕು.';

  @override
  String get activityTabLabel => 'ಇತಿಹಾಸ';

  @override
  String get checklistTabLabel => 'ಹಾರ್ಡ್‌ವೇರ್ ಪಟ್ಟಿ';

  @override
  String get clearBtn => 'ಅಳಿಸಿ';

  @override
  String get noActivityYet => 'ಇನ್ನೂ ಯಾವುದೇ ಪಂಪ್ ಘಟನೆಗಳು ದಾಖಲಾಗಿಲ್ಲ.';

  @override
  String get waitingSerialFrames =>
      '9600-baud ಸೀರಿಯಲ್ ಸಂದೇಶಗಳಿಗಾಗಿ ಕಾಯುತ್ತಿದೆ...';

  @override
  String get sendSerialHint => 'ಆಜ್ಞೆ ಟೈಪ್ ಮಾಡಿ (ಉದಾ. MODE:MANUAL)';

  @override
  String get txBtn => 'ಕಳುಹಿಸಿ';

  @override
  String get filterAll => 'ಎಲ್ಲಾ';

  @override
  String get filterRx => 'ಬಂದದ್ದು';

  @override
  String get filterTx => 'ಕಳುಹಿಸಿದ್ದು';

  @override
  String get liveScroll => 'ನೇರ';

  @override
  String get pausedScroll => 'ವಿರಾಮ';

  @override
  String get serialMonitorTitle => 'ಕಚ್ಚಾ ಸೀರಿಯಲ್ ಮಾನಿಟರ್ (ತಾಂತ್ರಿಕ ಪರೀಕ್ಷೆ)';

  @override
  String get checklistHeader => 'ಹಾರ್ಡ್‌ವೇರ್ ಮತ್ತು ಸುರಕ್ಷತಾ ಪರಿಶೀಲನಾ ಪಟ್ಟಿ';

  @override
  String get checklistSub =>
      'ಪಂಪ್‌ಗಳಿಗೆ ವಿದ್ಯುತ್ ನೀಡುವ ಮೊದಲು ಪ್ರತಿಯೊಂದು ಸುರಕ್ಷತಾ ಅಂಶವನ್ನು ಪರಿಶೀಲಿಸಿ.';

  @override
  String checklistProgress(int done, int total) {
    return '$total ರಲ್ಲಿ $done ಸುರಕ್ಷತಾ ಅಂಶಗಳು ದೃಢೀಕರಿಸಲ್ಪಟ್ಟಿವೆ';
  }

  @override
  String get wiringDiagramTitle => 'ಪಿನ್ ಮತ್ತು ವಿದ್ಯುತ್ ಸಂಪರ್ಕ ಸಾರಾಂಶ';

  @override
  String get wiringUnoToEsp =>
      'Uno D11 (TX, 5V) -> 1kΩ -> ESP32 GPIO16 (RX2) -> 2kΩ -> GND | Uno D10 <- ESP32 GPIO17';

  @override
  String get wiringRelays =>
      'ರಿಲೇ 1 (ನೀರಾವರಿ): Uno D7 (Active-LOW) | ರಿಲೇ 2 (ಟ್ಯಾಂಕ್): Uno D8 (Active-LOW)';

  @override
  String get wiringSensors =>
      'ಮಣ್ಣಿನ ಸೆನ್ಸಾರ್: A0 | ಟ್ಯಾಂಕ್ ಸೆನ್ಸಾರ್: A1 | OLED (0x3C): A4/A5 | ಬಟನ್‌ಗಳು: D2, D3';

  @override
  String get chkLevelShifterTitle =>
      'Uno TX -> ESP32 RX2 ನಡುವೆ 1kΩ + 2kΩ ವೋಲ್ಟೇಜ್ ಡಿವೈಡರ್';

  @override
  String get chkLevelShifterDesc =>
      'ESP32 GPIO16 ಹಾನಿಯಾಗದಂತೆ Uno ದ 5V TX (D11) ಸಂಕೇತವನ್ನು 3.3V ಗೆ ಇಳಿಸುತ್ತದೆ.';

  @override
  String get chkFlybackTitle =>
      '1N4007 ಫ್ಲೈಬ್ಯಾಕ್ ಡಯೋಡ್ ಮತ್ತು ಪಂಪ್ ಕೆಪಾಸಿಟರ್‌ಗಳು';

  @override
  String get chkFlybackDesc =>
      'Uno ರೀಸೆಟ್ ಆಗುವುದನ್ನು ತಡೆಯಲು ಪ್ರತಿ DC ಪಂಪ್‌ಗೆ 1N4007 ಡಯೋಡ್ ಮತ್ತು 100–470µF + 0.1µF ಕೆಪಾಸಿಟರ್ ಜೋಡಿಸಿ.';

  @override
  String get chkExternalPowerTitle =>
      'ಪ್ರತ್ಯೇಕ ಪಂಪ್ ವಿದ್ಯುತ್ ಮತ್ತು ರಿಲೇ JD-VCC ಪ್ರತ್ಯೇಕತೆ';

  @override
  String get chkExternalPowerDesc =>
      'ಪಂಪ್ ಮತ್ತು ರಿಲೇ ಕಾಯಿಲ್‌ಗಳಿಗೆ ಪ್ರತ್ಯೇಕ 5V–12V ಸರಬರಾಜು ಬಳಸಿ (Uno 5V ಪಿನ್‌ನಿಂದಲ್ಲ), JD-VCC ಜಂಪರ್ ತೆಗೆಯಿರಿ ಮತ್ತು GND ಜೋಡಿಸಿ.';

  @override
  String get chkWaterproofTitle => 'ಸೆನ್ಸಾರ್ ಎಲೆಕ್ಟ್ರಾನಿಕ್ಸ್ ಜಲನಿರೋಧಕ ರಕ್ಷಣೆ';

  @override
  String get chkWaterproofDesc =>
      'ತೇವಾಂಶದಿಂದ ಹಾನಿಯಾಗದಂತೆ ಮಣ್ಣಿನ ಸೆನ್ಸಾರ್ (A0) ಮೇಲ್ಭಾಗದ ಸರ್ಕ್ಯೂಟ್‌ಗೆ ಹೀಟ್-ಶ್ರಿಂಕ್ ಅಥವಾ ಕೋಟಿಂಗ್ ಹಾಕಿ.';

  @override
  String get chkManualButtonsTitle =>
      'ಭೌತಿಕ ತುರ್ತು ಬಟನ್‌ಗಳು (D2 ಮತ್ತು D3) ಪರಿಶೀಲಿಸಲಾಗಿದೆ';

  @override
  String get chkManualButtonsDesc =>
      'D2 (ಪಂಪ್ 1) ಮತ್ತು D3 (ಒತ್ತಿ: ಪಂಪ್ 2, 1.5 ಸೆ. ಹಿಡಿದಿರಿ: AUTO) ಬಟನ್‌ಗಳು ಫೋನ್ ಇಲ್ಲದಿದ್ದರೂ ನೇರ ನಿಯಂತ್ರಣ ನೀಡುತ್ತವೆ.';

  @override
  String get actInitialized =>
      'ಆ್ಯಪ್ ಸಿದ್ಧವಾಗಿದೆ. ಬ್ಲೂಟೂತ್/ವೈ-ಫೈ ಸಂಪರ್ಕಿಸಿ ಅಥವಾ ಡೆಮೋ ಆನ್ ಮಾಡಿ.';

  @override
  String get actDemoStarted =>
      'ಡೆಮೋ ಮೋಡ್ ಪ್ರಾರಂಭವಾಗಿದೆ (ಪ್ರಾಯೋಗಿಕ ಹಾರ್ಡ್‌ವೇರ್).';

  @override
  String get actDemoStopped => 'ಡೆಮೋ ಮೋಡ್ ನಿಲ್ಲಿಸಲಾಗಿದೆ.';

  @override
  String actConnected(String name, int baud) {
    return '$name ಗೆ ಸಂಪರ್ಕಗೊಂಡಿದೆ ($baud baud).';
  }

  @override
  String actConnecting(String name) {
    return '$name ಗೆ ಸಂಪರ್ಕಿಸುತ್ತಿದೆ...';
  }

  @override
  String get actDisconnected => 'ನಿಯಂತ್ರಕದಿಂದ ಸಂಪರ್ಕ ಕಡಿತಗೊಂಡಿದೆ.';

  @override
  String actPump1On(int soilPct) {
    return 'ತೋಟದ ನೀರಾವರಿ ಪಂಪ್ ಆನ್ ಆಗಿದೆ (ಮಣ್ಣು: $soilPct%)';
  }

  @override
  String actPump1Off(int soilPct) {
    return 'ತೋಟದ ನೀರಾವರಿ ಪಂಪ್ ಆಫ್ ಆಗಿದೆ (ಮಣ್ಣು: $soilPct%)';
  }

  @override
  String actPump2On(int tankRaw) {
    return 'ಟ್ಯಾಂಕ್ ತುಂಬುವ ಪಂಪ್ ಆನ್ ಆಗಿದೆ (ಟ್ಯಾಂಕ್ Raw: $tankRaw)';
  }

  @override
  String actPump2Off(int tankRaw) {
    return 'ಟ್ಯಾಂಕ್ ತುಂಬುವ ಪಂಪ್ ಆಫ್ ಆಗಿದೆ (ಟ್ಯಾಂಕ್ Raw: $tankRaw)';
  }

  @override
  String actDryRunLocked(int tankRaw) {
    return 'ಸುರಕ್ಷತಾ ಲಾಕ್: ನೀರಿನ ಟ್ಯಾಂಕ್ ಖಾಲಿ (Raw: $tankRaw) — ನೀರಾವರಿ ಪಂಪ್ ನಿಲ್ಲಿಸಲಾಗಿದೆ.';
  }

  @override
  String actDryRunCleared(int tankRaw) {
    return 'ಟ್ಯಾಂಕ್ ನೀರು ತುಂಬಿದೆ (Raw: $tankRaw) — ಡ್ರೈ-ರನ್ ಲಾಕ್ ತೆಗೆಯಲಾಗಿದೆ.';
  }

  @override
  String actModeChanged(String mode) {
    return 'ನಿಯಂತ್ರಣ ಮೋಡ್ $mode ಗೆ ಬದಲಾಗಿದೆ.';
  }

  @override
  String actThresholdsSynced(int start, int stop, int low, int full) {
    return 'ನೀರಾವರಿ ಮಿತಿಗಳು ಕಳುಹಿಸಲಾಗಿದೆ (ಮಣ್ಣು $start%–$stop%, ಟ್ಯಾಂಕ್ $low–$full).';
  }

  @override
  String get actThresholdsSavedLocal =>
      'ಮಿತಿಗಳನ್ನು ಫೋನ್‌ನಲ್ಲಿ ಉಳಿಸಲಾಗಿದೆ (ಕಳುಹಿಸಲು ಸಾಧನ ಸಂಪರ್ಕಿಸಿ).';

  @override
  String get actBlockedPump1 =>
      'ನೀರಾವರಿ ತಡೆಯಲಾಗಿದೆ: ಟ್ಯಾಂಕ್ ಖಾಲಿಯಿದೆ (<= 100).';

  @override
  String get actAckCfg =>
      'ಸಾಧನ ದೃಢೀಕರಿಸಿದೆ: ನೀರಾವರಿ ಮಿತಿಗಳು ಮೆಮೊರಿಯಲ್ಲಿ ಉಳಿದಿವೆ.';

  @override
  String get actAckCal =>
      'ಸಾಧನ ದೃಢೀಕರಿಸಿದೆ: ಸೆನ್ಸಾರ್ ಕ್ಯಾಲಿಬ್ರೇಶನ್ ಮೆಮೊರಿಯಲ್ಲಿ ಉಳಿದಿದೆ.';

  @override
  String actAckMode(String mode) {
    return 'ಸಾಧನ ದೃಢೀಕರಿಸಿದೆ: $mode ಮೋಡ್ ಸಕ್ರಿಯವಾಗಿದೆ.';
  }

  @override
  String actAckPump(String detail) {
    return 'ಸಾಧನ ದೃಢೀಕರಿಸಿದೆ: $detail';
  }

  @override
  String actControllerErr(String code) {
    return 'ಸಾಧನ ಎಚ್ಚರಿಕೆ: $code';
  }

  @override
  String get actStaleCleared =>
      '4 ಸೆಕೆಂಡುಗಳಿಂದ ಹೊಸ ಮಾಹಿತಿ ಬಂದಿಲ್ಲ — ಹಳೆಯ ಮೌಲ್ಯಗಳನ್ನು ತೆರವುಗೊಳಿಸಲಾಗಿದೆ.';

  @override
  String actScenarioApplied(String label) {
    return 'ಪರೀಕ್ಷಾ ಸ್ಥಿತಿ ಅನ್ವಯಿಸಲಾಗಿದೆ: $label';
  }

  @override
  String get detailBotanicalTitle => 'ಸಸ್ಯಶಾಸ್ತ್ರ ಮತ್ತು ಮಣ್ಣಿನ ವಿವರ';

  @override
  String get detailScientificLabel => 'ವೈಜ್ಞಾನಿಕ ಹೆಸರು';

  @override
  String get detailFamilyLabel => 'ಸಸ್ಯ ಕುಟುಂಬ';

  @override
  String get detailLifeCycleLabel => 'ಜೀವನಚಕ್ರ';

  @override
  String get detailHarvestLabel => 'ಕೊಯ್ಲು ಅವಧಿ';

  @override
  String get lifeCycleAnnual => 'ವಾರ್ಷಿಕ ಬೆಳೆ';

  @override
  String get lifeCycleBiennial => 'ದ್ವೈವಾರ್ಷಿಕ ಬೆಳೆ';

  @override
  String get lifeCyclePerennial => 'ಬಹುವಾರ್ಷಿಕ';

  @override
  String harvestDaysFormat(String days) {
    return '$days ದಿನಗಳು';
  }

  @override
  String get detailEnvSoilTitle => 'ವಾತಾವರಣ ಮತ್ತು ಮಣ್ಣಿನ ಸೆನ್ಸಾರ್ ಮಾರ್ಗದರ್ಶಿ';

  @override
  String get detailMoistureTargetMetric => 'ಮಣ್ಣಿನ ತೇವಾಂಶ';

  @override
  String get detailProbeDepthMetric => 'ಸೆನ್ಸಾರ್ ಆಳ';

  @override
  String get detailTempRangeMetric => 'ಸೂಕ್ತ ತಾಪಮಾನ';

  @override
  String get detailAirHumidityMetric => 'ಗಾಳಿಯ ತೇವಾಂಶ';

  @override
  String get detailIdealPhMetric => 'ಆದರ್ಶ ಮಣ್ಣಿನ pH';

  @override
  String get detailTextureSalinityMetric => 'ಮಣ್ಣು ಮತ್ತು ಲವಣಾಂಶ';

  @override
  String get detailSunlightMetric => 'ದೈನಂದಿನ ಬಿಸಿಲು';

  @override
  String sunlightHoursFormat(String hours) {
    return '$hours ಗಂಟೆ/ದಿನ';
  }

  @override
  String get salinityLow => 'ಕಡಿಮೆ ಲವಣ ಸಹಿಷ್ಣುತೆ';

  @override
  String get salinityModerate => 'ಮಧ್ಯಮ ಲವಣ ಸಹಿಷ್ಣುತೆ';

  @override
  String get salinityHigh => 'ಹೆಚ್ಚು ಲವಣ ಸಹಿಷ್ಣುತೆ';

  @override
  String get detailFaoScheduleTitle => 'FAO-56 ಹಂತವಾರು ನೀರಾವರಿ ಪಟ್ಟಿ';

  @override
  String get detailSeasonalWaterLabel => 'ಋತುಮಾನದ ನೀರು';

  @override
  String get detailDepletionFactorLabel => 'ನೀರಿನ ಕೊರತೆ ಮಿತಿ (p)';

  @override
  String depletionTriggerValue(int pct) {
    return '$pct% ನೀರಿನ ಕೊರತೆ ಮಿತಿ';
  }

  @override
  String get stageInitialTitle => 'ಆರಂಭಿಕ / ಸಸಿ ಹಂತ';

  @override
  String get stageMidTitle => 'ಮಧ್ಯಂತರ (ಹೂವು ಮತ್ತು ಕಾಯಿ)';

  @override
  String get stageLateTitle => 'ಕೊನೆಯ / ಮಾಗುವ ಹಂತ';

  @override
  String get kcFactorLabel => 'Kc';

  @override
  String get stageTargetMoistureLabel => 'ಗುರಿ ತೇವಾಂಶ';

  @override
  String get riskOverWatering => 'ಅತಿಯಾದ ನೀರಿನ ಅಪಾಯ';

  @override
  String get riskIrregularMoisture => 'ಅಸಮತೋಲಿತ ತೇವಾಂಶ';

  @override
  String get riskFungalBacterial => 'ಶಿಲೀಂಧ್ರ / ಬ್ಯಾಕ್ಟೀರಿಯಾ';

  @override
  String get cropTomatoTexture => 'ಬಸಿದುಹೋಗುವ ಗೋಡು ಮಣ್ಣು';

  @override
  String get cropChiliTexture => 'ಮರಳು ಮಿಶ್ರಿತ ಗೋಡು ಮಣ್ಣು';

  @override
  String get cropOkraTexture => 'ಆಳವಾದ ಗೋಡು ಮಣ್ಣು';

  @override
  String get cropBrinjalTexture => 'ಫಲವತ್ತಾದ ಮೆಕ್ಕಲು ಮಣ್ಣು';

  @override
  String get cropCucumberTexture => 'ಸಾವಯವ ಗೋಡು ಮಣ್ಣು';

  @override
  String get cropSpinachTexture => 'ತೇವಾಂಶಯುಕ್ತ ಫಲವತ್ತಾದ ಮಣ್ಣು';

  @override
  String get cropOnionTexture => 'ಸಡಿಲ ಮರಳು ಗೋಡು ಮಣ್ಣು';

  @override
  String get cropBananaTexture => 'ಆಳವಾದ ಮೆಕ್ಕಲು ಮಣ್ಣು';

  @override
  String get cropPapayaTexture => 'ಬಸಿದುಹೋಗುವ ಕೆಂಪು ಮಣ್ಣು';

  @override
  String get cropTomatoD3Name => 'ಫ್ಯುಸೇರಿಯಂ ಬಾಡು ರೋಗ';

  @override
  String get cropTomatoD3Symptoms =>
      'ಕೆಳಗಿನ ಎಲೆಗಳು ಒಂದು ಬದಿಯಲ್ಲಿ ಹಳದಿಯಾಗಿ ಮಧ್ಯಾಹ್ನ ಗಿಡ ಬಾಡುತ್ತದೆ';

  @override
  String get cropTomatoD3Cause =>
      'ಬೆಚ್ಚಗಿನ ನೀರು ನಿಂತ ಬೇರಿನ ವಲಯ (>80% ತೇವಾಂಶ) ಶಿಲೀಂಧ್ರ ಪ್ರವೇಶಕ್ಕೆ ದಾರಿ ಮಾಡುತ್ತದೆ';

  @override
  String get cropTomatoD3Remedy =>
      '45–75% ಹನಿ ನೀರಾವರಿ ಕಾಯ್ದುಕೊಳ್ಳಿ, ನೀರು ನಿಲ್ಲದಂತೆ ಮಾಡಿ, ಟ್ರೈಕೋಡರ್ಮಾ ಸುರಿಯಿರಿ';

  @override
  String get cropChiliD3Name => 'ಆಂಥ್ರಾಕ್ನೋಸ್ (ಕಾಯಿ ಕೊಳೆ)';

  @override
  String get cropChiliD3Symptoms =>
      'ಹಸಿರು ಅಥವಾ ಕೆಂಪು ಮೆಣಸಿನಕಾಯಿಯ ಮೇಲೆ ಕಪ್ಪು ಗುಂಡಾಕಾರದ ಗುಳಿ ಕಲೆಗಳು';

  @override
  String get cropChiliD3Cause =>
      'ಹೆಚ್ಚು ಆರ್ದ್ರತೆಯಲ್ಲಿ ಮೇಲಿನಿಂದ ಸಿಂಪಡಿಸುವ ನೀರಿನಿಂದ ಶಿಲೀಂಧ್ರ ಹರಡುವಿಕೆ';

  @override
  String get cropChiliD3Remedy =>
      'ಬೆಳಿಗ್ಗೆ ಮಾತ್ರ ಬೇರಿಗೆ ನೀರು ಕೊಡಿ, ಕೊಳೆತ ಕಾಯಿ ತೆಗೆದು ಬೇವಿನ ಎಣ್ಣೆ ಸಿಂಪಡಿಸಿ';

  @override
  String get cropOkraD3Name => 'ಬೇರು ಗಂಟು ಮತ್ತು ಕೊಳೆ';

  @override
  String get cropOkraD3Symptoms =>
      'ಗಿಡಗಳು ಕುಂಠಿತಗೊಂಡು ಹಳದಿಯಾಗುವುದು ಹಾಗೂ ಬೇರಿನಲ್ಲಿ ಗಂಟು ಕಾಣಿಸಿಕೊಳ್ಳುವುದು';

  @override
  String get cropOkraD3Cause =>
      'ನಿರಂತರವಾಗಿ ಒದ್ದೆಯಾದ ಮಣ್ಣು (>80%) ಬೇರುಗಳಿಗೆ ಹಾನಿ ಮಾಡಿ ರೋಗ ಹೆಚ್ಚಿಸುತ್ತದೆ';

  @override
  String get cropOkraD3Remedy =>
      'ಏರುಮಡಿ ಮಾಡಿ, 45–75% ತೇವಾಂಶ ಕಾಪಾಡಿ, ಬೇವಿನ ಹಿಂಡಿ ಮತ್ತು ಟ್ರೈಕೋಡರ್ಮಾ ಬಳಸಿ';

  @override
  String get cropBrinjalD3Name => 'ಹೂವು ಉದುರುವಿಕೆ ಮತ್ತು ಕುರುಡು ಎಲೆ';

  @override
  String get cropBrinjalD3Symptoms =>
      'ಮೊಗ್ಗು ಮತ್ತು ಹೂವುಗಳು ಬೇಗ ಉದುರುವುದು ಅಥವಾ ಚಿಕ್ಕ ಹಳದಿ ಎಲೆಗಳ ಗುಂಪು';

  @override
  String get cropBrinjalD3Cause =>
      'ಬಿಸಿಲಿನ ಹೂವಿನ ಹಂತದಲ್ಲಿ ಅಸಮತೋಲಿತ ಒಣ ಮತ್ತು ಹೆಚ್ಚು ನೀರಿನ ಆಘಾತ';

  @override
  String get cropBrinjalD3Remedy =>
      'ನಿಯಮಿತ 45–75% ಹನಿ ನೀರಾವರಿ ಹಾಗೂ ಹುಲ್ಲಿನ ಹೊದಿಕೆ ಬಳಸಿ';

  @override
  String get cropCucumberD3Name => 'ಕಹಿ ಕಾಯಿ ಮತ್ತು ಹೀಚು ಉದುರುವಿಕೆ';

  @override
  String get cropCucumberD3Symptoms =>
      'ಕಾಯಿಗಳ ತುದಿ ಕಹಿಯಾಗುವುದು ಅಥವಾ ಸಣ್ಣ ಕಾಯಿಗಳು ಹಳದಿಯಾಗಿ ಒಣಗುವುದು';

  @override
  String get cropCucumberD3Cause =>
      'ಕಾಯಿ ಬೆಳೆಯುವ ಹಂತದಲ್ಲಿ FAO p=50% ಮಿತಿಗಿಂತ ಹೆಚ್ಚು ತೇವಾಂಶ ಕೊರತೆ';

  @override
  String get cropCucumberD3Remedy =>
      'ಬೆಳಿಗ್ಗೆ ಹನಿ ನೀರಾವರಿ ಮೂಲಕ 55–80% ತೇವಾಂಶ ಮತ್ತು ಕ್ಯಾಲ್ಸಿಯಂ ಪೂರೈಸಿ';

  @override
  String get cropSpinachD3Name => 'ಬೇಗ ಹೂ ಬಿಡುವಿಕೆ ಮತ್ತು ಎಲೆ ತುದಿ ಸುಡುವಿಕೆ';

  @override
  String get cropSpinachD3Symptoms =>
      'ಸೊಪ್ಪು ಬೇಗ ಬೀಜದ ದಂಟು ಬಿಡುವುದು ಹಾಗೂ ಎಲೆಯ ಅಂಚು ಒಣಗಿ ಸುಡುವುದು';

  @override
  String get cropSpinachD3Cause =>
      'ಆಳವಿಲ್ಲದ ಬೇರುಗಳು (20–35 ಸೆಂ.ಮೀ) ಮಧ್ಯಾಹ್ನದ ಬಿಸಿಲಿನಲ್ಲಿ p=20% ಮೀರಿ ಒಣಗುವುದು';

  @override
  String get cropSpinachD3Remedy =>
      'ಮೇಲಿನ 25 ಸೆಂ.ಮೀ ಮಣ್ಣನ್ನು 60–85% ರಲ್ಲಿ ತಂಪಾಗಿಡಲು ಬೆಳಿಗ್ಗೆ ಹಗುರ ನೀರು ಕೊಡಿ';

  @override
  String get cropOnionD3Name => 'ಗೆಡ್ಡೆ ಒಡೆಯುವಿಕೆ ಮತ್ತು ತುದಿ ಒಣಗುವಿಕೆ';

  @override
  String get cropOnionD3Symptoms =>
      'ಈರುಳ್ಳಿ ಗೆಡ್ಡೆ ಎರಡು ಭಾಗವಾಗುವುದು ಮತ್ತು ಎಲೆ ತುದಿ ಒಣಗಿ ಸುಡುವುದು';

  @override
  String get cropOnionD3Cause =>
      'ಒಣಗಿದ ಮಣ್ಣಿಗೆ (30% p-ಮಿತಿ ಮೀರಿ) ಒಮ್ಮೆಲೆ ಅತಿಯಾಗಿ ನೀರು ಹಾಯಿಸುವುದು';

  @override
  String get cropOnionD3Remedy =>
      '40–65% ರಲ್ಲಿ 2–3 ದಿನಕ್ಕೊಮ್ಮೆ ಸಮನಾಗಿ ನೀರು ನೀಡಿ, ಕೊಯ್ಲಿಗೆ 15 ದಿನ ಮೊದಲು ಕಡಿಮೆ ಮಾಡಿ';

  @override
  String get cropBananaD3Name => 'ಗೊನೆ ಸಿಕ್ಕಿಕೊಳ್ಳುವಿಕೆ ಮತ್ತು ಒತ್ತಡ';

  @override
  String get cropBananaD3Symptoms =>
      'ಬಾಳೆ ಗೊನೆ ಕಾಂಡದೊಳಗೆ ಸಿಕ್ಕಿಹಾಕಿಕೊಳ್ಳುವುದು ಅಥವಾ ಕಾಯಿ ಸಣ್ಣದಾಗುವುದು';

  @override
  String get cropBananaD3Cause =>
      'ಹೂವು ಬರುವ ಸಮಯದಲ್ಲಿ ಬೇರಿನ ವಲಯದಲ್ಲಿ 35% ಮೀರಿದ ನೀರಿನ ಕೊರತೆ';

  @override
  String get cropBananaD3Remedy =>
      'ವರ್ಷಪೂರ್ತಿ ಹನಿ ನೀರಾವರಿ (60–85%) ಮತ್ತು ಬಾಳೆ ಎಲೆ ಹೊದಿಕೆ ಕಾಯ್ದುಕೊಳ್ಳಿ';

  @override
  String get cropPapayaD3Name => 'ನೀರು ನಿಂತು ಎಲೆ ಹಳದಿ ಮತ್ತು ಹೂವು ಉದುರುವಿಕೆ';

  @override
  String get cropPapayaD3Symptoms =>
      'ಹೆಚ್ಚು ನೀರು ಅಥವಾ ಮಳೆಯ ನಂತರ ಇಡೀ ಗಿಡದ ಮೇಲ್ಭಾಗ ಹಳದಿಯಾಗಿ ಹೂವು ಉದುರುವುದು';

  @override
  String get cropPapayaD3Cause =>
      'ಒದ್ದೆ ಮಣ್ಣಿನಲ್ಲಿ (>72%) ಪಪ್ಪಾಯಿ ಬೇರುಗಳಿಗೆ ಆಮ್ಲಜನಕ ಬೇಗ ಕಡಿಮೆಯಾಗುವುದು';

  @override
  String get cropPapayaD3Remedy =>
      'ಕಾಂಡದಿಂದ 30 ಸೆಂ.ಮೀ ದೂರ 45–70% ರಿಂಗ್-ಡ್ರಿಪ್ ನೀಡಿ, ಬಸಿಕಾಲುವೆ ಮಾಡಿ';

  @override
  String get cloudConnectChipTitle => 'ಕ್ಲೌಡ್';

  @override
  String get cloudConnectChipSub => 'ಇಂಟರ್ನೆಟ್ / MQTT';

  @override
  String get wifiLocalSub => 'ಲೋಕಲ್ LAN / AP';

  @override
  String connectedViaCloud(String deviceId) {
    return 'ಕ್ಲೌಡ್ ಮೂಲಕ ಸಂಪರ್ಕಿತ • $deviceId';
  }

  @override
  String get cloudDeviceOnlineBadge => 'ನಿಯಂತ್ರಕ ಆನ್‌ಲೈನ್';

  @override
  String get cloudDeviceOfflineBadge => 'ನಿಯಂತ್ರಕ ಆಫ್‌ಲೈನ್ (LWT)';

  @override
  String get cloudSheetTitle => 'ಕ್ಲೌಡ್ ಇಂಟರ್ನೆಟ್ ಮೂಲಕ ಸಂಪರ್ಕಿಸಿ (MQTT)';

  @override
  String get cloudSheetSubtitle =>
      '4G/5G ಅಥವಾ ಮನೆ Wi-Fi ಮೂಲಕ ಎಲ್ಲಿಂದಲಾದರೂ ಪಂಪ್ ನಿಯಂತ್ರಿಸಿ ಮತ್ತು ತೇವಾಂಶ ನೋಡಿ.';

  @override
  String get mqttBrokerLabel => 'MQTT ಬ್ರೋಕರ್ ಹೋಸ್ಟ್';

  @override
  String get mqttDeviceIdLabel => 'ನಿಯಂತ್ರಕ ಸಾಧನ ID';

  @override
  String get mqttUseTlsLabel => 'TLS ಭದ್ರತೆ ಬಳಸಿ (ಪೋರ್ಟ್ 8883)';

  @override
  String get mqttUserLabel => 'ಬಳಕೆದಾರ ಹೆಸರು (ಐಚ್ಛಿಕ)';

  @override
  String get mqttPassLabel => 'ಪಾಸ್‌ವರ್ಡ್ (ಐಚ್ಛಿಕ)';

  @override
  String get connectCloudBtn => 'ಕ್ಲೌಡ್ MQTT ಸಂಪರ್ಕಿಸಿ';

  @override
  String get invalidMqttConfig =>
      'ಸರಿಯಾದ MQTT ಬ್ರೋಕರ್ ಹೋಸ್ಟ್, ಪೋರ್ಟ್ ಮತ್ತು ಸಾಧನ ID ನಮೂದಿಸಿ.';

  @override
  String get espProvisionTitle => 'ESP32 ರೂಟರ್ ಮತ್ತು ಕ್ಲೌಡ್ ಸೆಟಪ್';

  @override
  String get espProvisionSub =>
      'BLE ಅಥವಾ ಲೋಕಲ್ Wi-Fi ಮೂಲಕ ತೋಟದ Wi-Fi + MQTT ವಿವರಗಳನ್ನು ESP32 ಮೆಮೊರಿಗೆ ಕಳುಹಿಸಿ.';

  @override
  String get routerSsidLabel => 'ತೋಟದ Wi-Fi ರೂಟರ್ ಹೆಸರು (SSID)';

  @override
  String get routerPassLabel => 'ರೂಟರ್ ಪಾಸ್‌ವರ್ಡ್';

  @override
  String get sendToEsp32Btn => 'ESP32 ಮೆಮೊರಿಯಲ್ಲಿ ಉಳಿಸಿ';

  @override
  String get provisionRequiresLocal =>
      'ESP32 ಗೆ ರೂಟರ್ ಸೆಟ್ಟಿಂಗ್ ಕಳುಹಿಸಲು ಮೊದಲು ಬ್ಲೂಟೂತ್ ಅಥವಾ ಲೋಕಲ್ Wi-Fi ಸಂಪರ್ಕಿಸಿ.';

  @override
  String get invalidProvisionInput =>
      'Wi-Fi SSID, MQTT ಬ್ರೋಕರ್ ಹೋಸ್ಟ್ ಮತ್ತು ಸಾಧನ ID ನಮೂದಿಸಿ.';

  @override
  String get wifiSavedFeedback =>
      'Wi-Fi ಮತ್ತು ಕ್ಲೌಡ್ ಸೆಟ್ಟಿಂಗ್ ESP32 ಗೆ ಕಳುಹಿಸಲಾಗಿದೆ!';

  @override
  String get weatherCardTitle => 'ತೋಟದ ಹವಾಮಾನ ಮತ್ತು FAO ET₀';

  @override
  String get weatherOfflineHint =>
      'ಲೈವ್ ತಾಪಮಾನ, ಮಳೆ ಸಂಭಾವ್ಯತೆ ಮತ್ತು FAO-56 ET₀ ನೋಡಲು ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕಿಸಿ.';

  @override
  String get weatherRefreshBtn => 'ನವೀಕರಿಸಿ';

  @override
  String get weatherEt0Label => 'ಇಂದಿನ ET₀';

  @override
  String get weatherRain12hLabel => '12 ಗಂಟೆ ಮಳೆ ಅಪಾಯ';

  @override
  String get rainSkipBannerTitle => 'ಮಳೆ ಮುನ್ಸೂಚನೆ — ಕೈಯಾರೆ ನೀರು ಹಾಕಬೇಡಿ';

  @override
  String rainSkipBannerBody(int prob, String mm) {
    return 'ಮುಂದಿನ 12 ಗಂಟೆಗಳಲ್ಲಿ $prob% ಮಳೆ ಸಾಧ್ಯತೆ ($mm ಮಿ.ಮೀ). ನೀರು ಉಳಿಸಲು ಮತ್ತು ಬೇರು ಕೊಳೆಯುವುದನ್ನು ತಡೆಯಲು ನೀರಾವರಿ ನಿಲ್ಲಿಸಿ.';
  }

  @override
  String get farmLocationTitle => 'ತೋಟದ ಹವಾಮಾನ ಸ್ಥಳ';

  @override
  String get changeLocationBtn => 'ಸ್ಥಳ ಬದಲಿಸಿ';

  @override
  String get locationLatLabel => 'ಅಕ್ಷಾಂಶ (Lat)';

  @override
  String get locationLonLabel => 'ರೇಖಾಂಶ (Lon)';

  @override
  String get locationNameLabel => 'ತೋಟ / ಗ್ರಾಮದ ಹೆಸರು';

  @override
  String get saveLocationBtn => 'ಸ್ಥಳ ಉಳಿಸಿ';

  @override
  String get historyChartsTitle => 'ಮಣ್ಣು ಮತ್ತು ಟ್ಯಾಂಕ್ ಇತಿಹಾಸ';

  @override
  String get historyWindow24h => '24 ಗಂಟೆ';

  @override
  String get historyWindow7d => '7 ದಿನಗಳು';

  @override
  String get historySoilSeries => 'ಮಣ್ಣಿನ ತೇವಾಂಶ %';

  @override
  String get historyTankSeries => 'ಟ್ಯಾಂಕ್ ಮಟ್ಟ %';

  @override
  String get historyEmptyMsg =>
      'ಇನ್ನೂ ಇತಿಹಾಸ ದಾಖಲಾಗಿಲ್ಲ — ಲೈವ್ ರೀಡಿಂಗ್‌ಗಳು ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಉಳಿಯುತ್ತವೆ.';

  @override
  String historySamplesCount(int count) {
    return '$count ದಾಖಲೆಗಳು';
  }

  @override
  String get stageDevTitle => 'ಬೆಳೆ ಅಭಿವೃದ್ಧಿ ಹಂತ';

  @override
  String get cropwatParamsTitle => 'FAO CROPWAT ನೀರಾವರಿ ಮಾನದಂಡಗಳು';

  @override
  String cropwatDaysSuffix(int days) {
    return '$days ದಿ';
  }

  @override
  String get cropwatDailyEtcLabel => 'ETc / ದಿನ';

  @override
  String get cropwatTawLabel => 'TAW (ಮಿ.ಮೀ/ಮೀ)';

  @override
  String get cropwatRawLabel => 'RAW (ಮಿ.ಮೀ)';

  @override
  String get cropwatKyLabel => 'ಇಳುವರಿ ಗುಣಾಂಕ (Ky)';

  @override
  String get cropwatMaxRootLabel => 'ಗರಿಷ್ಠ ಬೇರು Zr';

  @override
  String get cropwatEffLabel => 'ವಿಧಾನ ದಕ್ಷತೆ';

  @override
  String get calcTitle => 'ಹೊಲದ ನೀರು ಮತ್ತು ಪಂಪ್ ಸಮಯ ಕ್ಯಾಲ್ಕುಲೇಟರ್';

  @override
  String get calcPlotAreaLabel => 'ಭೂಮಿ ವಿಸ್ತೀರ್ಣ (ಚ.ಮೀ)';

  @override
  String get calcPumpFlowLabel => 'ಪಂಪ್ ವೇಗ (ಲೀ/ನಿಮಿಷ)';

  @override
  String calcEt0SourceLive(String et0) {
    return 'ಲೈವ್ Open-Meteo ET₀: $et0 ಮಿ.ಮೀ/ದಿನ';
  }

  @override
  String get calcEt0SourceOffline => 'ಅಂದಾಜು ಹವಾಮಾನ ET₀ (ಮಿ.ಮೀ/ದಿನ)';

  @override
  String get calcEt0Cool => 'ತಂಪು 3.5';

  @override
  String get calcEt0Moderate => 'ಮಧ್ಯಮ 5.0';

  @override
  String get calcEt0Hot => 'ಬಿಸಿ 6.8';

  @override
  String get calcDailyLitersLabel => 'ದೈನಂದಿನ ನೀರು';

  @override
  String get calcRuntimeLabel => 'ಪಂಪ್ ಓಡುವ ಸಮಯ';

  @override
  String get calcIntervalLabel => 'ನೀರಿನ ಅಂತರ';

  @override
  String calcLitersUnit(String liters) {
    return '$liters ಲೀ/ದಿನ';
  }

  @override
  String calcMinutesUnit(String mins) {
    return '$mins ನಿಮಿಷ';
  }

  @override
  String calcDaysUnit(String days) {
    return '$days ದಿನಗಳು';
  }

  @override
  String get advisoryPanelTitle => 'ಆನ್‌ಲೈನ್ ಲೈವ್ ಸಲಹೆ ಮತ್ತು ಕೃಷಿ ಮಾಹಿತಿ';

  @override
  String get advisoryOfflineNote =>
      'ಲೈವ್ ಕೀಟ ಎಚ್ಚರಿಕೆ, NPK ರಸಗೊಬ್ಬರ ವೇಳಾಪಟ್ಟಿ ಪಡೆಯಲು ಇಂಟರ್ನೆಟ್ ಸಂಪರ್ಕಿಸಿ (ನಂತರ ಆಫ್‌ಲೈನ್‌ನಲ್ಲಿ ಉಳಿಯುತ್ತದೆ).';

  @override
  String get advisoryLoading =>
      'ಸ್ಥಳೀಯ ಹವಾಮಾನ ಅಪಾಯ ಮತ್ತು ಸಲಹೆ ಪರಿಶೀಲಿಸಲಾಗುತ್ತಿದೆ...';

  @override
  String get advisoryRefreshBtn => 'ಲೈವ್ ಸಲಹೆ ನವೀಕರಿಸಿ';

  @override
  String get advisoryFertigationLabel => 'NPK ಫರ್ಟಿಗೇಶನ್ ಯೋಜನೆ';

  @override
  String get advisoryCompanionLabel => 'ಮಿಶ್ರ ಬೆಳೆ ಮತ್ತು ಕೊಯ್ಲು ಸಲಹೆ';

  @override
  String get advisoryBotanicalLabel => 'ಸಸ್ಯಶಾಸ್ತ್ರೀಯ ಮಾಹಿತಿ';

  @override
  String get tapPhotoZoomHint => 'ಜೂಮ್ ಮಾಡಲು ಚಿತ್ರ ಸ್ಪರ್ಶಿಸಿ';

  @override
  String get settingsAppearanceTitle => 'ಆ್ಯಪ್ ವಿನ್ಯಾಸ (ಥೀಮ್)';

  @override
  String get settingsAppearanceSub =>
      'ಹೊರಾಂಗಣ ಬೆಳಕು (ಲೈಟ್), ಕಡಿಮೆ-ಪ್ರಕಾಶ (ಡಾರ್ಕ್) ಅಥವಾ ಫೋನ್ ಸೆಟ್ಟಿಂಗ್ ಬಳಸಿ.';

  @override
  String get themeSystem => 'ಸಿಸ್ಟಮ್';

  @override
  String get themeLight => 'ಲೈಟ್';

  @override
  String get themeDark => 'ಡಾರ್ಕ್';

  @override
  String get themeQuickToggleTooltip => 'ಥೀಮ್ ಬದಲಿಸಿ';

  @override
  String get tankShortLabel => 'ಟ್ಯಾಂಕ್';

  @override
  String get waitingTelemetryBeforePump =>
      'ಕೈಯಾರೆ ಪಂಪ್ ನಿಯಂತ್ರಣಕ್ಕೂ ಮುನ್ನ ಲೈವ್ ಸೆನ್ಸರ್ ರೀಡಿಂಗ್‌ಗಾಗಿ ಕಾಯಲಾಗುತ್ತಿದೆ.';

  @override
  String get refreshTooltip => 'ರಿಫ್ರೆಶ್ ಮತ್ತು ಮರುಸಂಪರ್ಕ';

  @override
  String get openWifiSettingsBtn => 'ಫೋನ್ Wi-Fi ಸೆಟ್ಟಿಂಗ್ಸ್ ತೆರೆಯಿರಿ';

  @override
  String get autoReconnectTitle => 'ಸ್ವಯಂ-ಮರುಸಂಪರ್ಕ (Auto-Reconnect)';

  @override
  String get autoReconnectSub =>
      'ಸಿಗ್ನಲ್ ಕಡಿತಗೊಂಡರೆ ಬ್ಲೂಟೂತ್ ಅಥವಾ Wi-Fi ಅನ್ನು ತಾನಾಗಿಯೇ ಮರುಪ್ರಯತ್ನಿಸಿ.';

  @override
  String reconnectingStatus(int attempt, int maxAttempts) {
    return 'ಮರುಸಂಪರ್ಕಿಸಲಾಗುತ್ತಿದೆ ($attempt/$maxAttempts)...';
  }

  @override
  String get wifiConnectHintManual =>
      'ಸ್ವಯಂ ಸಂಪರ್ಕ ವಿಫಲವಾದರೆ ಫೋನ್ ಸೆಟ್ಟಿಂಗ್ಸ್‌ನಲ್ಲಿ \"AgroPulse-AP\" (ಪಾಸ್‌ವರ್ಡ್: 12345678) ಗೆ ಸೇರಿ.';

  @override
  String get catFieldCrops => 'ಹೊಲದ ಬೆಳೆಗಳು';

  @override
  String get selfHealingStatus => 'ಮರುಸಂಪರ್ಕ / ರಿಫ್ರೆಶ್ ಆಗುತ್ತಿದೆ...';

  @override
  String get fixRetryBtn => 'ಸರಿಪಡಿಸಿ / ಮರುಪ್ರಯತ್ನಿಸಿ';

  @override
  String get howToFixBtn => 'ಸಹಾಯ';

  @override
  String get closeBtn => 'ಮುಚ್ಚಿ';

  @override
  String get deleteBtn => 'ಅಳಿಸಿ';

  @override
  String get errHelpHeader => 'ಸರಿಪಡಿಸುವ ವಿಧಾನ';

  @override
  String get errHelpWifiTitle => 'ವೈ-ಫೈ ಬ್ರಿಡ್ಜ್ ಸಂಪರ್ಕ ಸಿಗುತ್ತಿಲ್ಲ';

  @override
  String get errHelpWifiSummary =>
      'ಸ್ಥಳೀಯ ವೈ-ಫೈ ಅಥವಾ ಇಂಟರ್ನೆಟ್ ಮೂಲಕ ನಿಮ್ಮ ESP32 ಗೆ ಸಂಪರ್ಕ ಸಾಧ್ಯವಾಗಲಿಲ್ಲ.';

  @override
  String get errHelpWifiStep1 =>
      'ESP32 ಆನ್ ಆಗಿದೆಯೇ ಮತ್ತು ಫೋನ್ ಹತ್ತಿರದಲ್ಲಿದೆಯೇ ಪರಿಶೀಲಿಸಿ.';

  @override
  String get errHelpWifiStep2 =>
      'ಫೋನ್ ವೈ-ಫೈ ಸೆಟ್ಟಿಂಗ್ಸ್ ತೆರೆದು \"AgroPulse-AP\" (ಪಾಸ್‌ವರ್ಡ್: 12345678) ಗೆ ಸಂಪರ್ಕಿಸಿ.';

  @override
  String get errHelpWifiStep3 =>
      'IP 192.168.4.1 ಮತ್ತು ಪೋರ್ಟ್ 8888 ಆಗಿದೆಯೇ ನೋಡಿ ನಂತರ ಸರಿಪಡಿಸಿ / ಮರುಪ್ರಯತ್ನಿಸಿ ಒತ್ತಿರಿ.';

  @override
  String get errHelpBtTitle => 'ಬ್ಲೂಟೂತ್ ಸಂಪರ್ಕ ಕಡಿತಗೊಂಡಿದೆ';

  @override
  String get errHelpBtSummary =>
      'AgroPulse-ESP32 ಅಥವಾ HC-05 ಬ್ಲೂಟೂತ್ ಸಂಪರ್ಕ ಕಡಿತಗೊಂಡಿದೆ ಅಥವಾ ವ್ಯಾಪ್ತಿಯಿಂದ ಹೊರಗಿದೆ.';

  @override
  String get errHelpBtStep1 =>
      'ಬ್ಲೂಟೂತ್ ಆನ್ ಇಟ್ಟು ಕಂಟ್ರೋಲರ್ ಬಾಕ್ಸ್‌ನಿಂದ 8–10 ಮೀಟರ್ ಒಳಗೆ ಇರಿ.';

  @override
  String get errHelpBtStep2 =>
      'AgroPulse IoT ಗೆ ಸಮೀಪದ ಸಾಧನಗಳು / ಸ್ಥಳ ಅನುಮತಿ ನೀಡಲಾಗಿದೆಯೇ ಪರಿಶೀಲಿಸಿ.';

  @override
  String get errHelpBtStep3 =>
      'ಸರಿಪಡಿಸಿ / ಮರುಪ್ರಯತ್ನಿಸಿ ಒತ್ತಿರಿ ಅಥವಾ ಬ್ಲೂಟೂತ್ ಸ್ಕ್ಯಾನರ್‌ನಿಂದ \"AgroPulse-ESP32\" ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get errHelpDryRunTitle => 'ಟ್ಯಾಂಕ್ ಖಾಲಿ — ಡ್ರೈ-ರನ್ ಸುರಕ್ಷಾ ಲಾಕ್';

  @override
  String get errHelpDryRunSummary =>
      'ಟ್ಯಾಂಕ್ ಮಟ್ಟ 100 ಕ್ಕಿಂತ ಕಡಿಮೆ ಇರುವುದರಿಂದ ಮೋಟಾರ್ ಸುಡುವುದನ್ನು ತಡೆಯಲು ಪಂಪ್ (D7) ಲಾಕ್ ಆಗಿದೆ.';

  @override
  String get errHelpDryRunStep1 =>
      'ಟ್ಯಾಂಕ್ ನೀರು A1 ಸೆನ್ಸಾರ್ ಅನ್ನು ಮುಟ್ಟುವವರೆಗೆ (ADC > 120) ಟ್ಯಾಂಕ್ ತುಂಬಿಸಿ.';

  @override
  String get errHelpDryRunStep2 =>
      'ಪಂಪ್ 2 ಸಂಪರ್ಕವಿದ್ದರೆ AUTO ಮೋಡ್‌ನಲ್ಲಿ ಕಾಯಿರಿ ಅಥವಾ MANUAL ಗೆ ಬದಲಿಸಿ ಪಂಪ್ 2 ಆನ್ ಮಾಡಿ.';

  @override
  String get errHelpDryRunStep3 =>
      'ಟ್ಯಾಂಕ್ ತುಂಬಿದ್ದರೂ ರೀಡಿಂಗ್ <= 100 ಇದ್ದರೆ A1 ಸೆನ್ಸಾರ್ ವೈರ್ ಪರೀಕ್ಷಿಸಿ.';

  @override
  String get errHelpStaleTitle => 'ಲೈವ್ ಸೆನ್ಸಾರ್ ಡೇಟಾ ಬರುತ್ತಿಲ್ಲ';

  @override
  String get errHelpStaleSummary =>
      '4 ಸೆಕೆಂಡುಗಳಿಗಿಂತ ಹೆಚ್ಚು ಸಮಯದಿಂದ Arduino Uno ನಿಂದ ಯಾವುದೇ ಮಾನ್ಯ DATA ಫ್ರೇಮ್ ಬಂದಿಲ್ಲ.';

  @override
  String get errHelpStaleStep1 =>
      'ಹೊಸ ಸೆನ್ಸಾರ್ ಡೇಟಾ ಪಡೆಯಲು ರಿಫ್ರೆಶ್ ಅಥವಾ ಸರಿಪಡಿಸಿ / ಮರುಪ್ರಯತ್ನಿಸಿ ಒತ್ತಿರಿ.';

  @override
  String get errHelpStaleStep2 =>
      'Uno D10/D11 ನಿಂದ ESP32 GPIO17/GPIO16 ವೈರಿಂಗ್ (ಮತ್ತು 1k/2k ಡಿವೈಡರ್) ಪರೀಕ್ಷಿಸಿ.';

  @override
  String get errHelpStaleStep3 =>
      'Arduino Uno ಮತ್ತು ESP32 ಗೆ ಸಾಮಾನ್ಯ GND ಹಾಗೂ ಸ್ಥಿರ 5V ಪವರ್ ಇದೆಯೇ ಖಚಿತಪಡಿಸಿ.';

  @override
  String get errHelpTimeoutTitle => 'ಪಂಪ್ / ಸೆಟ್ಟಿಂಗ್ಸ್ ಆಜ್ಞೆ ಸಮಯ ಮೀರಿದೆ';

  @override
  String get errHelpTimeoutSummary =>
      'ವೈರ್‌ಲೆಸ್ ಸಂಪರ್ಕದ ಮೂಲಕ ಬಟನ್ ಆಜ್ಞೆಯನ್ನು ಕಳುಹಿಸಲು ಹೆಚ್ಚು ಸಮಯ ಬೇಕಾಯಿತು.';

  @override
  String get errHelpTimeoutStep1 =>
      'ಫೋನ್‌ನಿಂದ ಪಂಪ್ ಆನ್/ಆಫ್ ಮಾಡಲು ಮೊದಲು MANUAL ಮೋಡ್ ಆಯ್ಕೆಮಾಡಿ.';

  @override
  String get errHelpTimeoutStep2 =>
      'ವೈರ್‌ಲೆಸ್ ಸಾಕೆಟ್/ಬ್ಲೂಟೂತ್ ಲಿಂಕ್ ನವೀಕರಿಸಲು ಸರಿಪಡಿಸಿ / ಮರುಪ್ರಯತ್ನಿಸಿ ಒತ್ತಿರಿ.';

  @override
  String get errHelpTimeoutStep3 =>
      'ESP32 ಹತ್ತಿರ ಬನ್ನಿ ಅಥವಾ ಸಿಗ್ನಲ್ ದುರ್ಬಲವಾಗಿದ್ದರೆ Wi-Fi / Bluetooth ಬದಲಾಯಿಸಿ.';

  @override
  String get addCustomCropBtn => 'ಬೆಳೆ ಸೇರಿಸಿ';

  @override
  String get addCustomCropTitle => 'ಸ್ವಂತ ಬೆಳೆ ಸೇರಿಸಿ';

  @override
  String get editCustomCropTitle => 'ಬೆಳೆ ವಿವರ ತಿದ್ದಿ';

  @override
  String get customCropBadge => 'ಸ್ವಂತ';

  @override
  String get customCropNameLabel => 'ಬೆಳೆಯ ಹೆಸರು';

  @override
  String get customCropNameHint => 'ಉದಾ., ಸ್ಟ್ರಾಬೆರಿ, ಕೊತ್ತಂಬರಿ, ಅರಿಶಿನ';

  @override
  String get customCropCategoryLabel => 'ಬೆಳೆ ವರ್ಗ';

  @override
  String get customCropNotesLabel =>
      'ನೀರಾವರಿ, ಮಣ್ಣಿನ ಆಳ ಮತ್ತು ರೋಗ ಟಿಪ್ಪಣಿಗಳು (ಐಚ್ಛಿಕ)';

  @override
  String get customCropNotesHint =>
      'ಉದಾ., 25 cm ಆಳದ ಸೆನ್ಸಾರ್; ಪ್ರತಿದಿನ ಬೆಳಗ್ಗೆ 15 ನಿಮಿಷ ಹನಿ ನೀರಾವರಿ';

  @override
  String get saveCustomCropBtn => 'ಬೆಳೆ ಉಳಿಸಿ';

  @override
  String get customCropNameRequired => 'ದಯವಿಟ್ಟು ಬೆಳೆಯ ಹೆಸರನ್ನು ನಮೂದಿಸಿ.';

  @override
  String get customCropHysteresisErr =>
      'ಪಂಪ್ ರಕ್ಷಣೆಗೆ ನಿಲ್ಲಿಸುವ % ಮಟ್ಟವು ಪ್ರಾರಂಭಿಸುವ % ಗಿಂತ ಕನಿಷ್ಠ 5% ಹೆಚ್ಚಿರಬೇಕು.';

  @override
  String get deleteCustomCropTitle => 'ಸ್ವಂತ ಬೆಳೆಯನ್ನು ಅಳಿಸುವುದೇ?';

  @override
  String deleteCustomCropMsg(String name) {
    return 'ನಿಮ್ಮ ಆಫ್‌ಲೈನ್ ಮಾರ್ಗದರ್ಶಿಯಿಂದ \"$name\" ಅನ್ನು ತೆಗೆದುಹಾಕುವುದೇ?';
  }

  @override
  String get customCropDefaultBestTime =>
      'ಕಡಿಮೆ ಆವಿಯಾಗುವಿಕೆಗಾಗಿ ಬೆಳಗಿನ ಜಾವ (6–9 ಗಂಟೆ)';

  @override
  String customCropDefaultFlowering(String band) {
    return 'ಹೂವು ಮತ್ತು ಕಾಯಿ ಹಂತದಲ್ಲಿ ಸ್ಥಿರ $band ತೇವಾಂಶ ಕಾಪಾಡಿ';
  }

  @override
  String customCropDefaultFruiting(String band) {
    return 'ತೀವ್ರ ಒಣ-ಒದ್ದೆ ಬದಲಾವಣೆ ತಪ್ಪಿಸಿ; ಕೊಯ್ಲಿನವರೆಗೆ $band ಇರಿಸಿ';
  }

  @override
  String get customCropDefaultMethod =>
      'ಮೇಲ್ಮೈ ಹೊದಿಕೆಯೊಂದಿಗೆ ಬೇರು ವಲಯದ ಹನಿ ನೀರಾವರಿ';

  @override
  String get customCropDefaultTexture => 'ಚೆನ್ನಾಗಿ ಬಸಿದುಹೋಗುವ ಗೋಡು ಮಣ್ಣು';

  @override
  String get customCropDefaultSoil =>
      'ಮೇಲಿನ 25 cm ಮಣ್ಣು ಸಡಿಲವಾಗಿಟ್ಟು ನೀರು ನಿಲ್ಲದಂತೆ ನೋಡಿಕೊಳ್ಳಿ.';

  @override
  String get customCropDefaultMulch =>
      'ಬಿಸಿ ಮತ್ತು ನೀರಿನ ನಷ್ಟ ತಡೆಯಲು 5 cm ಒಣ ಹುಲ್ಲು/ಎಲೆಗಳ ಹೊದಿಕೆ ಹಾಕಿ.';

  @override
  String get customCropDefaultNutrients =>
      'ಕಾಂಪೋಸ್ಟ್/ಕೊಟ್ಟಿಗೆ ಗೊಬ್ಬರದೊಂದಿಗೆ ಹನಿ ನೀರಾವರಿ ಮೂಲಕ ಸಮತೋಲಿತ NPK ನೀಡಿ.';

  @override
  String get customCropD1Name => 'ಬೇರು ಕೊಳೆ / ಅಧಿಕ ನೀರಿನ ಒತ್ತಡ';

  @override
  String get customCropD1Symptoms =>
      'ಮಣ್ಣು ಒದ್ದೆಯಾಗಿದ್ದರೂ ಕೆಳ ಎಲೆಗಳು ಹಳದಿಯಾಗಿ ಗಿಡ ಬಾಡುತ್ತದೆ';

  @override
  String customCropD1Cause(int stopPct) {
    return '$stopPct% ಕ್ಕಿಂತ ಹೆಚ್ಚು ತೇವಾಂಶ ಸತತವಾಗಿ ನಿಲ್ಲುವುದರಿಂದ ಬೇರುಗಳಿಗೆ ಗಾಳಿ ಸಿಗುವುದಿಲ್ಲ';
  }

  @override
  String customCropD1Remedy(int startPct, int stopPct) {
    return '$startPct%–$stopPct% ನಡುವೆ ಆಟೋ ನಿಯಂತ್ರಣ ಬಳಸಿ ಮತ್ತು ಬಸಿಕಾಲುವೆ ಸರಿಪಡಿಸಿ';
  }

  @override
  String get customCropD2Name => 'ತೇವಾಂಶ ಕೊರತೆಯ ಎಲೆ ಸುರುಳಿ';

  @override
  String get customCropD2Symptoms =>
      'ಮಧ್ಯಾಹ್ನ ಎಲೆ ಅಂಚುಗಳು ಒಳಮುಖವಾಗಿ ಸುರುಳಿಯಾಗಿ ಹೂವು ಉದುರುತ್ತದೆ';

  @override
  String customCropD2Cause(int startPct) {
    return 'ಬಿಸಿಲಿನಲ್ಲಿ ಮಣ್ಣಿನ ತೇವಾಂಶ $startPct% ಕ್ಕಿಂತ ಕೆಳಗೆ ಕುಸಿಯುವುದು';
  }

  @override
  String customCropD2Remedy(int startPct, int stopPct) {
    return 'Uno ಗೆ ($startPct%–$stopPct%) ಮಿತಿ ಸೆಟ್ ಮಾಡಿ ಮತ್ತು ಮಲ್ಚ್ ಹಾಕಿ';
  }

  @override
  String get customCropD3Name => 'ಶಿಲೀಂಧ್ರ ಎಲೆ ಚುಕ್ಕೆ / ಬೂದು ರೋಗ';

  @override
  String get customCropD3Symptoms =>
      'ಬೆಳೆದ ಎಲೆಗಳ ಮೇಲೆ ಕಂದು ಚುಕ್ಕೆ ಅಥವಾ ಬಿಳಿ ಪುಡಿಯಂತಹ ಪದರ';

  @override
  String get customCropD3Cause =>
      'ಸಂಜೆ ಎಲೆಗಳ ಮೇಲೆ ನೀರು ಸಿಂಪಡಿಸುವುದರಿಂದ ರಾತ್ರಿ ತೇವ ಉಳಿಯುವುದು';

  @override
  String get customCropD3Remedy =>
      'ಬೆಳಗ್ಗೆ ಮಾತ್ರ ಬೇರಿನ ಬಳಿ ನೀರು ಕೊಡಿ ಮತ್ತು ಕೆಳಗಿನ ದಟ್ಟ ಎಲೆಗಳನ್ನು ತೆಗೆಯಿರಿ';

  @override
  String get helpCenterTitle => 'ಸಮಸ್ಯೆ ಪರಿಹಾರ ಮತ್ತು ದೋಷ ವರದಿ';

  @override
  String get helpCenterSub =>
      'ಹಂತ-ಹಂತದ ಪರಿಹಾರಕ್ಕಾಗಿ ಸಾಮಾನ್ಯ ಸಮಸ್ಯೆ ಆಯ್ಕೆಮಾಡಿ ಅಥವಾ ಡಯಾಗ್ನೋಸ್ಟಿಕ್ಸ್ ಕಳುಹಿಸಿ.';

  @override
  String get helpTopicWifi => 'ವೈ-ಫೈ ಸಮಸ್ಯೆ';

  @override
  String get helpTopicBluetooth => 'ಬ್ಲೂಟೂತ್ ಕಡಿತ';

  @override
  String get helpTopicDryRun => 'ಟ್ಯಾಂಕ್ ಖಾಲಿ ಲಾಕ್';

  @override
  String get helpTopicNoData => 'ಸೆನ್ಸಾರ್ ಡೇಟಾ ಇಲ್ಲ';

  @override
  String get helpTopicButtons => 'ಬಟನ್ / ಟೈಮ್‌ಔಟ್';

  @override
  String get reportBugBtn => 'ದೋಷ ವರದಿ ಮಾಡಿ / ಡಯಾಗ್ನೋಸ್ಟಿಕ್ಸ್ ಕಳುಹಿಸಿ';

  @override
  String get bugReportTitle => 'ದೋಷ ವರದಿ ಮಾಡಿ';

  @override
  String get bugReportSub =>
      'ಇತ್ತೀಚಿನ ಸೀರಿಯಲ್ ಲೈನ್‌ಗಳು, ಭಾಷೆ, ಸಂಪರ್ಕ ಮಾಹಿತಿ ಮತ್ತು ದೋಷ ಸ್ಥಿತಿ ಸ್ವಯಂಚಾಲಿತವಾಗಿ ಸೇರುತ್ತವೆ.';

  @override
  String get bugCategoryLabel => 'ಸಮಸ್ಯೆಯ ವರ್ಗ';

  @override
  String get bugCatButtons => 'ಬಟನ್ ಕೆಲಸ ಮಾಡುತ್ತಿಲ್ಲ';

  @override
  String get bugCatConnectivity => 'ವೈ-ಫೈ / ಬ್ಲೂಟೂತ್ ಸಮಸ್ಯೆ';

  @override
  String get bugCatSensors => 'ತಪ್ಪು ಸೆನ್ಸಾರ್ ರೀಡಿಂಗ್';

  @override
  String get bugCatUiCrash => 'ಆ್ಯಪ್ ಕ್ರ್ಯಾಶ್ / ಪರದೆ ಸಮಸ್ಯೆ';

  @override
  String get bugCatOther => 'ಇತರೆ';

  @override
  String get bugDescLabel => 'ಏನಾಯಿತು? (ಐಚ್ಛಿಕ)';

  @override
  String get bugDescHint =>
      'ಉದಾ., ವೈ-ಫೈ ನಲ್ಲಿ ಮ್ಯಾನುಯಲ್ ಪಂಪ್ 1 ಒತ್ತಿದಾಗ ಪಂಪ್ ಆನ್ ಆಗಲಿಲ್ಲ';

  @override
  String get bugDiagnosticsPreviewLabel => 'ಲಗತ್ತಿಸಲಾದ ಡಯಾಗ್ನೋಸ್ಟಿಕ್ ಸಾರಾಂಶ';

  @override
  String get copyReportBtn => 'ವರದಿ ಕಾಪಿ ಮಾಡಿ';

  @override
  String get shareReportBtn => 'ವರದಿ ಹಂಚಿಕೊಳ್ಳಿ';

  @override
  String get bugReportCopiedMsg =>
      'ಡಯಾಗ್ನೋಸ್ಟಿಕ್ ದೋಷ ವರದಿಯನ್ನು ಕ್ಲಿಪ್‌ಬೋರ್ಡ್‌ಗೆ ಕಾಪಿ ಮಾಡಲಾಗಿದೆ.';

  @override
  String get bugReportShareFallbackMsg =>
      'ಹಂಚಿಕೆ ಮೆನು ಲಭ್ಯವಿಲ್ಲ — ವರದಿಯನ್ನು ಕ್ಲಿಪ್‌ಬೋರ್ಡ್‌ಗೆ ಕಾಪಿ ಮಾಡಲಾಗಿದೆ.';

  @override
  String get aboutTagline => 'ಸ್ಮಾರ್ಟ್ ನೀರಾವರಿ · ಆರೋಗ್ಯಕರ ಬೆಳೆ · ಉತ್ತಮ ನಾಳೆ';

  @override
  String get cropPotatoName => 'ಆಲೂಗಡ್ಡೆ';

  @override
  String get cropPotatoBestTime =>
      'ತಂಪಾದ ಬೆಳಗಿನ ಜಾವ (6–9 ಗಂಟೆ); ಬದು ಹಾಯಿಸುವಿಕೆ';

  @override
  String get cropPotatoSeedling => 'ಮೊಳಕೆ ಬರುವವರೆಗೆ ಹಗುರ ತೇವಾಂಶ (ದಿನ 1–25)';

  @override
  String get cropPotatoFlowering =>
      'ಗಡ್ಡೆ ಕಟ್ಟುವ ಹಂತದಲ್ಲಿ 3–4 ದಿನಕ್ಕೊಮ್ಮೆ ಸಮಾನ ಹನಿ ನೀರು (55–80%)';

  @override
  String get cropPotatoFruiting =>
      'ಕೊಯ್ಲಿಗೆ 10–12 ದಿನ ಮೊದಲು ಸಿಪ್ಪೆ ಗಟ್ಟಿಯಾಗಲು ನೀರು ನಿಲ್ಲಿಸಿ';

  @override
  String get cropPotatoMethod => 'ಎತ್ತರಿಸಿದ ಬದುಗಳ ಮೇಲೆ ಹನಿ ನೀರಾವರಿ';

  @override
  String get cropPotatoTexture => 'ಸಡಿಲ ಮರಳು ಮಿಶ್ರಿತ ಗೋಡು';

  @override
  String get cropPotatoSoil =>
      'ಸಡಿಲ ಆಳವಾದ ಬದುಗಳು (pH 5.5–6.5); ನೀರು ನಿಲ್ಲದಂತೆ ನೋಡಿ.';

  @override
  String get cropPotatoMulch =>
      'ಗಡ್ಡೆ ವಲಯ ತಂಪಾಗಿಡಲು ಬದುಗಳ ನಡುವೆ 5 cm ಭತ್ತದ ಹುಲ್ಲು ಹರಡಿ.';

  @override
  String get cropPotatoNutrients =>
      'ಬುಡಗೊಬ್ಬರ P/K + 25 ಮತ್ತು 45 ನೇ ದಿನ N & SOP ಪೊಟ್ಯಾಷ್ ನೀಡಿ.';

  @override
  String get cropPotatoD1Name => 'ಲೇಟ್ ಬ್ಲೈಟ್ (ಕೊಳೆ ರೋಗ)';

  @override
  String get cropPotatoD1Symptoms =>
      'ಎಲೆ ತುದಿಗಳಲ್ಲಿ ನೀರು ತುಂಬಿದ ಕಪ್ಪು ಕಲೆ ಹಾಗೂ ಕೆಳಭಾಗದಲ್ಲಿ ಬಿಳಿ ಬೂಷ್ಟು';

  @override
  String get cropPotatoD1Cause =>
      'ಸಂಜೆ ನೀರು ಹಾಯಿಸುವುದರಿಂದ ರಾತ್ರಿ ಎಲೆಗಳ ಮೇಲೆ ತೇವಾಂಶ ಉಳಿಯುವುದು';

  @override
  String get cropPotatoD1Remedy =>
      'ಬೆಳಗ್ಗೆ ಮಾತ್ರ ಹನಿ ನೀರಾವರಿ ಕೊಡಿ, ಮಣ್ಣು ಹೇರಿಸಿ, ತಾಮ್ರದ ದ್ರಾವಣ ಸಿಂಪಡಿಸಿ';

  @override
  String get cropPotatoD2Name => 'ಕಾಂಡ ಮತ್ತು ಗಡ್ಡೆ ಕೊಳೆ';

  @override
  String get cropPotatoD2Symptoms =>
      'ಕಾಂಡದ ತಳದಲ್ಲಿ ಕಂದು ಕಲೆಗಳು ಹಾಗೂ ಗಡ್ಡೆಗಳ ಮೇಲೆ ಕಪ್ಪು ಚುಕ್ಕೆಗಳು';

  @override
  String get cropPotatoD2Cause =>
      'ಬದುಗಳಲ್ಲಿ 82% ಕ್ಕಿಂತ ಹೆಚ್ಚು ತೇವಾಂಶ ಸತತವಾಗಿ ನಿಲ್ಲುವುದು';

  @override
  String get cropPotatoD2Remedy =>
      '55–80% ತೇವಾಂಶ ಮಿತಿ ಇರಿಸಿ, ಬಸಿಕಾಲುವೆ ತೆಗೆದು ಟ್ರೈಕೋಡರ್ಮಾ ಬಳಸಿ';

  @override
  String get cropPotatoD3Name => 'ಟೊಳ್ಳು ಹೃದಯ ಮತ್ತು ಗಂಟು ಗಡ್ಡೆಗಳು';

  @override
  String get cropPotatoD3Symptoms =>
      'ಸೀಳಿದ ಅಥವಾ ಉಬ್ಬು-ತಗ್ಗಿನ ಆಕಾರದ ಗಡ್ಡೆಗಳು ಮತ್ತು ಒಳಗೆ ಟೊಳ್ಳು ರಂಧ್ರ';

  @override
  String get cropPotatoD3Cause =>
      'ಗಡ್ಡೆ ದಪ್ಪವಾಗುವಾಗ ಮಣ್ಣು ಒಣಗಿ (<45%) ನಂತರ ಒಮ್ಮೆಲೆ ಹೆಚ್ಚು ನೀರು ಕೊಡುವುದು';

  @override
  String get cropPotatoD3Remedy =>
      'ಸಮಾನ ಗಡ್ಡೆ ಬೆಳವಣಿಗೆಗೆ AUTO 55–80% ತೇವಾಂಶ ನಿಯಂತ್ರಣ ಬಳಸಿ';

  @override
  String get cropCabbageName => 'ಎಲೆಕೋಸು';

  @override
  String get cropCabbageBestTime => 'ಗಟ್ಟಿ ಗಡ್ಡೆಗಾಗಿ ಬೆಳಗಿನ ಜಾವ (6–9 ಗಂಟೆ)';

  @override
  String get cropCabbageSeedling => 'ನಾಟಿ ನಂತರ 15–25 ದಿನ ಲಘು ಪ್ರತಿದಿನ ತೇವಾಂಶ';

  @override
  String get cropCabbageFlowering =>
      'ಎಲೆ ಸುತ್ತಿಕೊಳ್ಳುವ ಮತ್ತು ಗಡ್ಡೆ ತುಂಬುವಾಗ 55–80% ಸ್ಥಿರ ತೇವಾಂಶ';

  @override
  String get cropCabbageFruiting =>
      'ಗಡ್ಡೆ ಬಿಗಿಯಾದ ಮೇಲೆ ಒಮ್ಮೆಲೆ ಹೆಚ್ಚು ನೀರು ಕೊಟ್ಟರೆ ಗಡ್ಡೆ ಸೀಳುತ್ತದೆ';

  @override
  String get cropCabbageMethod => 'ಜೋಡಿ ಸಾಲುಗಳಲ್ಲಿ ಸೂಕ್ಷ್ಮ ಹನಿ ನೀರಾವರಿ';

  @override
  String get cropCabbageTexture => 'ಫಲವತ್ತಾದ ಜೇಡಿ-ಗೋಡು ಮಣ್ಣು';

  @override
  String get cropCabbageSoil =>
      'ತೇವಾಂಶ ಹಿಡಿಯುವ ಗೋಡು ಮಣ್ಣು (pH 6.0–7.0) ಮತ್ತು ಒಳ್ಳೆಯ ಬಸಿಕಾಲುವೆ.';

  @override
  String get cropCabbageMulch =>
      'ಸಾವಯವ ಹುಲ್ಲು ಮಲ್ಚ್‌ನಿಂದ 25% ತೇವಾಂಶ ಉಳಿತಾಯವಾಗುತ್ತದೆ.';

  @override
  String get cropCabbageNutrients =>
      'ವಾರಕ್ಕೊಮ್ಮೆ 19:19:19 + ಕ್ಯಾಲ್ಸಿಯಂ ನೈಟ್ರೇಟ್; 0.15% ಬೋರಾನ್ ಸಿಂಪಡಿಸಿ.';

  @override
  String get cropCabbageD1Name => 'ಕಪ್ಪು ಕೊಳೆ (ಬ್ಲ್ಯಾಕ್ ರಾಟ್)';

  @override
  String get cropCabbageD1Symptoms =>
      'ಎಲೆ ಅಂಚುಗಳಲ್ಲಿ V-ಆಕಾರದ ಹಳದಿ ಕಲೆ ಹಾಗೂ ಕಪ್ಪಾದ ಎಲೆ ನರಗಳು';

  @override
  String get cropCabbageD1Cause =>
      'ಸ್ಪ್ರಿಂಕ್ಲರ್ ನೀರಿನ ಹನಿಗಳಿಂದ ಮಣ್ಣಿನ ಬ್ಯಾಕ್ಟೀರಿಯಾ ಎಲೆಗಳಿಗೆ ಹರಡುವುದು';

  @override
  String get cropCabbageD1Remedy =>
      'ಬೇರಿನ ಬಳಿ ಮಾತ್ರ ಹನಿ ನೀರಾವರಿ ಕೊಡಿ, ಹಳದಿ ಎಲೆ ತೆಗೆದು ಬೇವಿನ ಎಣ್ಣೆ ಸಿಂಪಡಿಸಿ';

  @override
  String get cropCabbageD2Name => 'ಬೇರು ಗಂಟು ಮತ್ತು ಮೊಳಕೆ ಕೊಳೆ';

  @override
  String get cropCabbageD2Symptoms =>
      'ನೇರಳೆ ಛಾಯೆಯ ಬಾಡಿದ ಸಸಿಗಳು ಮತ್ತು ಊದಿಕೊಂಡ ಬೇರುಗಳು';

  @override
  String get cropCabbageD2Cause =>
      'ಆಮ್ಲೀಯ ಒದ್ದೆ ಮಣ್ಣಿನಲ್ಲಿ (82% ಕ್ಕಿಂತ ಹೆಚ್ಚು) ನೀರು ನಿಲ್ಲುವುದು';

  @override
  String get cropCabbageD2Remedy =>
      '55–80% ಹನಿ ನೀರು ಕಾಪಾಡಿ, ಮಣ್ಣಿನ pH 6.5–7.0 ಇರಿಸಿ, ಟ್ರೈಕೋಡರ್ಮಾ ಕೊಡಿ';

  @override
  String get cropCabbageD3Name => 'ಗಡ್ಡೆ ಸೀಳುವಿಕೆ ಮತ್ತು ಅಂಚು ಒಣಗುವುದು';

  @override
  String get cropCabbageD3Symptoms =>
      'ನೀರು ಹಾಯಿಸಿದ ಬಳಿಕ ಬಲಿತ ಗಡ್ಡೆಗಳು ಮಧ್ಯದಲ್ಲಿ ಸೀಳಿ ಒಡೆಯುತ್ತವೆ';

  @override
  String get cropCabbageD3Cause =>
      'ಮಣ್ಣು 45% ಕ್ಕಿಂತ ಕಡಿಮೆ ಒಣಗಿ ನಂತರ ಒಮ್ಮೆಲೆ 80% ಮೀರಿ ನೀರು ಕೊಡುವುದು';

  @override
  String get cropCabbageD3Remedy =>
      'Uno ನಲ್ಲಿ 55–80% ಸ್ಥಿರ ಮಿತಿ ಇಟ್ಟು ಸಮಯಕ್ಕೆ ಸರಿಯಾಗಿ ಕೊಯ್ಲು ಮಾಡಿ';

  @override
  String get cropCauliflowerName => 'ಹೂಕೋಸು';

  @override
  String get cropCauliflowerBestTime =>
      'ಬೆಳಗಿನ ಜಾವ (6–9 ಗಂಟೆ); ಸಂಜೆ ಹೂವುಗಳ ಮೇಲೆ ನೀರು ಹಾಯಿಸಬೇಡಿ';

  @override
  String get cropCauliflowerSeedling => 'ಬೇರು ಹಿಡಿಯುವಾಗ 55–75% ಸ್ಥಿರ ತೇವಾಂಶ';

  @override
  String get cropCauliflowerFlowering =>
      'ಹೂಕೋಸು ಹೂವು ಕಟ್ಟುವಾಗ 55–78% ಸಮಾನ ನೀರು ಕೊಡಿ';

  @override
  String get cropCauliflowerFruiting =>
      'ಬೆಳೆದ ಹೂವುಗಳಿಗೆ ನೀರು ನಿಲ್ಲದಂತೆ ನೋಡಿಕೊಳ್ಳಿ';

  @override
  String get cropCauliflowerMethod =>
      'ಬದುಗಳ ಮೇಲೆ ಹನಿ ನೀರಾವರಿ; ಹೂವು ಬಂದ ಮೇಲೆ ಸ್ಪ್ರೇ ಬೇಡ';

  @override
  String get cropCauliflowerTexture => 'ಸಮೃದ್ಧ ಬಸಿದುಹೋಗುವ ಗೋಡು ಮಣ್ಣು';

  @override
  String get cropCauliflowerSoil =>
      'ಆಳವಾದ ಸಾವಯವ ಗೋಡು (pH 6.0–7.0) ಮತ್ತು ಒಳ್ಳೆಯ ಬಸಿಕಾಲುವೆ.';

  @override
  String get cropCauliflowerMulch =>
      'ಹೂವು ಕಟ್ಟುವಾಗ ಬೇರಿನ ತಾಪಮಾನ ಸಮತೋಲನಕ್ಕೆ ಒಣ ಹುಲ್ಲು ಮಲ್ಚ್ ಹಾಕಿ.';

  @override
  String get cropCauliflowerNutrients =>
      'ಸಮತೋಲಿತ NPK + ಕ್ಯಾಲ್ಸಿಯಂ ನೈಟ್ರೇಟ್ + ಬೋರಾನ್ ಮತ್ತು ಮಾಲಿಬ್ಡಿನಂ.';

  @override
  String get cropCauliflowerD1Name => 'ಹೂವು ಕಂದು ಕೊಳೆ ಮತ್ತು ಟೊಳ್ಳು ಕಾಂಡ';

  @override
  String get cropCauliflowerD1Symptoms =>
      'ಬಿಳಿ ಹೂವಿನ ಮೇಲೆ ಕಂದು ಬಣ್ಣದ ನೀರಿನ ಕಲೆ ಹಾಗೂ ಒಳಗೆ ಕಪ್ಪು ಟೊಳ್ಳು';

  @override
  String get cropCauliflowerD1Cause =>
      'ಹೂವು ಬೆಳೆಯುವಾಗ ನೀರಿನ ಏರಿಳಿತದಿಂದ ಬೋರಾನ್ ಪೋಷಕಾಂಶ ತಡೆಯಾಗುವುದು';

  @override
  String get cropCauliflowerD1Remedy =>
      '50–75% ಸ್ಥಿರ ಹನಿ ನೀರು ಕಾಪಾಡಿ ಹಾಗೂ 0.2% ಬೋರಾಕ್ಸ್ ಸಿಂಪಡಿಸಿ';

  @override
  String get cropCauliflowerD2Name => 'ಬೂಷ್ಟು ರೋಗ (ಡೌನಿ ಮಿಲ್ಡ್ಯೂ)';

  @override
  String get cropCauliflowerD2Symptoms =>
      'ಎಲೆಗಳ ಮೇಲೆ ಹಳದಿ ಕೋನೀಯ ಕಲೆ ಮತ್ತು ಬಿಳಿ ಹೂವಿನ ಕೆಳಗೆ ಕಪ್ಪು ಚುಕ್ಕೆ';

  @override
  String get cropCauliflowerD2Cause =>
      'ಸಂಜೆ ತಡವಾಗಿ ನೀರು ಹಾಯಿಸುವುದರಿಂದ ರಾತ್ರಿ ತೇವಾಂಶ ಹೆಚ್ಚಾಗುವುದು';

  @override
  String get cropCauliflowerD2Remedy =>
      'ಬೆಳಗ್ಗೆ 9 ರೊಳಗೆ ಮಾತ್ರ ನೀರು ಕೊಡಿ, ಎಲೆಗಳಿಗೆ ನೀರು ತಾಗದಂತೆ ನೋಡಿ';

  @override
  String get cropCauliflowerD3Name => 'ಬಟನಿಂಗ್ (ಸಣ್ಣ ಹೂವುಗಳು)';

  @override
  String get cropCauliflowerD3Symptoms =>
      'ಗಿಡಗಳು ಬೇಗನೆ ತುಂಬಾ ಚಿಕ್ಕ ಗಾತ್ರದ ಹೂವುಗಳನ್ನು ಬಿಡುತ್ತವೆ';

  @override
  String get cropCauliflowerD3Cause =>
      'ಆರಂಭಿಕ 2–4 ವಾರಗಳಲ್ಲಿ ನೀರಿನ ಕೊರತೆಯಿಂದ (<40%) ಬೇರುಗಳಿಗೆ ಆಘಾತ';

  @override
  String get cropCauliflowerD3Remedy =>
      'ನಾಟಿ ಮಾಡಿದ ಮೊದಲ ದಿನದಿಂದಲೇ 50–75% ನಿಯಮಿತ ನೀರಾವರಿ ಇರಿಸಿ';

  @override
  String get cropCarrotName => 'ಕ್ಯಾರೆಟ್ / ಗಜ್ಜರಿ';

  @override
  String get cropCarrotBestTime => 'ಬೆಳಗಿನ ಜಾವ (6–9 ಗಂಟೆ) ಹಗುರ ಸಮಾನ ನೀರು';

  @override
  String get cropCarrotSeedling =>
      'ಮೊಳಕೆಗಾಗಿ ಮೇಲಿನ 5 cm ಮಣ್ಣು ಒಣಗದಂತೆ ಹಗುರ ತೇವಾಂಶ';

  @override
  String get cropCarrotFlowering =>
      'ನೇರ ಉದ್ದ ಗಜ್ಜರಿ ಬೆಳವಣಿಗೆಗೆ 45–70% ಸ್ಥಿರ ತೇವಾಂಶ';

  @override
  String get cropCarrotFruiting =>
      'ಸಿಹಿ ಮತ್ತು ಗರಿಗರಿಗಾಗಿ ಕೊಯ್ಲಿಗೆ 5–7 ದಿನ ಮೊದಲು ನೀರು ಕಡಿಮೆ ಮಾಡಿ';

  @override
  String get cropCarrotMethod =>
      'ಕಲ್ಲು ರಹಿತ ಮೃದುವಾದ ಎತ್ತರಿಸಿದ ಬದುಗಳ ಮೇಲೆ ಹನಿ ನೀರಾವರಿ';

  @override
  String get cropCarrotTexture => 'ಆಳವಾದ ಸಡಿಲ ಮರಳು ಗೋಡು';

  @override
  String get cropCarrotSoil =>
      '35 cm ಆಳದವರೆಗೆ ಮಣ್ಣು ಸಡಿಲಗೊಳಿಸಿ; ಗಡ್ಡೆಗಳಿದ್ದರೆ ಕ್ಯಾರೆಟ್ ಕವಲೊಡೆಯುತ್ತದೆ.';

  @override
  String get cropCarrotMulch =>
      'ಮೊಳಕೆ ಸಮಯದಲ್ಲಿ ಮಣ್ಣು ಗಟ್ಟಿಯಾಗದಂತೆ ತೆಳುವಾದ ಹುಲ್ಲು ಹೊದಿಸಿ.';

  @override
  String get cropCarrotNutrients =>
      'ಬಿತ್ತನೆಗೆ ರಂಜಕ + ಬಲಿಯುವಾಗ ಪೊಟ್ಯಾಷ್; ಹಸಿ ಸಗಣಿ ಬೇಡ.';

  @override
  String get cropCarrotD1Name => 'ಗಜ್ಜರಿ ಸೀಳುವಿಕೆ ಮತ್ತು ಬಿರುಕು';

  @override
  String get cropCarrotD1Symptoms =>
      'ಕ್ಯಾರೆಟ್ ಉದ್ದಕ್ಕೂ ಆಳವಾದ ಲಂಬ ಸೀಳುಗಳು ಕಾಣಿಸುತ್ತವೆ';

  @override
  String get cropCarrotD1Cause =>
      'ಮಣ್ಣು ಒಣಗಿದ (<35%) ನಂತರ ಒಮ್ಮೆಲೆ ಹೆಚ್ಚು ನೀರು (>75%) ಕೊಡುವುದು';

  @override
  String get cropCarrotD1Remedy =>
      'ಮಣ್ಣಿನ ತೇವಾಂಶ ಸಮಾನವಾಗಿರಲು Uno ನಲ್ಲಿ 45–70% ಸೆಟ್ ಮಾಡಿ';

  @override
  String get cropCarrotD2Name => 'ಬೇರು-ಗಂಟು ಜಂತು (ಕವಲು ಬೇರು)';

  @override
  String get cropCarrotD2Symptoms =>
      'ಬೇರುಗಳ ಮೇಲೆ ಮಣಿಗಳಂತಹ ಗಂಟುಗಳು ಹಾಗೂ ಕುಬ್ಜ ಕವಲೊಡೆದ ಕ್ಯಾರೆಟ್';

  @override
  String get cropCarrotD2Cause =>
      'ಸತತವಾಗಿ ಒದ್ದೆಯಾದ ಬೆಚ್ಚಗಿನ ಮಣ್ಣಿನಲ್ಲಿ (>75%) ಜಂತು ಹುಳು ಹೆಚ್ಚಾಗುವುದು';

  @override
  String get cropCarrotD2Remedy =>
      'ಬಿತ್ತನೆ ಮೊದಲು ಬೇವಿನ ಹಿಂಡಿ ಹಾಕಿ, 45–70% ತೇವಾಂಶ ಕಾಯ್ದುಕೊಳ್ಳಿ';

  @override
  String get cropCarrotD3Name => 'ಆಲ್ಟರ್ನೇರಿಯಾ ಎಲೆ ಚುಕ್ಕೆ';

  @override
  String get cropCarrotD3Symptoms =>
      'ಎಲೆಗಳ ಮೇಲೆ ಹಳದಿ ಅಂಚಿನ ಕಂದು ಚುಕ್ಕೆಗಳು ಬಂದು ಎಲೆ ಕಮರುವುದು';

  @override
  String get cropCarrotD3Cause =>
      'ತೇವದ ವಾತಾವರಣದಲ್ಲಿ ಮೇಲಿನಿಂದ ನೀರು ಸಿಂಪಡಿಸುವುದರಿಂದ ಎಲೆ ನೆನೆಯುವುದು';

  @override
  String get cropCarrotD3Remedy =>
      'ಬೆಳಗ್ಗೆ ಹನಿ ನೀರು ಕೊಡಿ ಹಾಗೂ ಗಾಳಿಯಾಡಲು ದಟ್ಟ ಸಸಿಗಳನ್ನು ವಿರಳಗೊಳಿಸಿ';

  @override
  String get cropSugarcaneName => 'ಕಬ್ಬು';

  @override
  String get cropSugarcaneBestTime =>
      'ಬೆಳಗ್ಗೆ ಅಥವಾ ತಂಪಾದ ಸಂಜೆ ಆಳವಾದ ಸಾಲುಗಳಲ್ಲಿ';

  @override
  String get cropSugarcaneSeedling =>
      'ಮೊಳಕೆ ಹಾಗೂ ಕಂದು ಒಡೆಯಲು ನಿಯಮಿತ ನೀರು (ದಿನ 1–45, 55–80%)';

  @override
  String get cropSugarcaneFlowering =>
      'ವೇಗದ ಬೆಳವಣಿಗೆ ಹಂತದಲ್ಲಿ 60–85% ತೇವಾಂಶ ಹನಿ ನೀರಾವರಿ';

  @override
  String get cropSugarcaneFruiting =>
      'ಸಕ್ಕರೆ ಅಂಶ ಹೆಚ್ಚಲು ಕೊಯ್ಲಿನ 3 ವಾರ ಮೊದಲು 40–60% ಕ್ಕೆ ತೇವ ಇಳಿಸಿ';

  @override
  String get cropSugarcaneMethod => 'ರೋಗು ಹೊದಿಕೆಯೊಂದಿಗೆ ಜೋಡಿ ಸಾಲು ಹನಿ ನೀರಾವರಿ';

  @override
  String get cropSugarcaneTexture => 'ಆಳವಾದ ಜೇಡಿ-ಗೋಡು';

  @override
  String get cropSugarcaneSoil =>
      '90+ cm ಆಳವಿರುವ ಗಾಳಿಯಾಡುವ ಮಣ್ಣು (pH 6.0–7.5) ಹಾಗೂ ಬಸಿಕಾಲುವೆ.';

  @override
  String get cropSugarcaneMulch =>
      'ತೇವಾಂಶ ಉಳಿಸಲು ಮತ್ತು ಕಳೆ ತಡೆಯಲು ಸಾಲುಗಳ ನಡುವೆ ಕಬ್ಬಿನ ರೋಗು ಹರಡಿ.';

  @override
  String get cropSugarcaneNutrients =>
      '30 ರಿಂದ 180 ನೇ ದಿನದವರೆಗೆ ತಿಂಗಳಿಗೊಮ್ಮೆ ಹನಿ ಮೂಲಕ N + K2O ನೀಡಿ.';

  @override
  String get cropSugarcaneD1Name => 'ಕೆಂಪು ಕೊಳೆ ರೋಗ (ರೆಡ್ ರಾಟ್)';

  @override
  String get cropSugarcaneD1Symptoms =>
      'ತುದಿ ಎಲೆ ಹಳದಿಯಾಗಿ ಕಬ್ಬು ಸೀಳಿದಾಗ ಬಿಳಿ ಪಟ್ಟೆಯಿರುವ ಕೆಂಪು ತಿರುಳು';

  @override
  String get cropSugarcaneD1Cause =>
      'ತಗ್ಗು ಸಾಲುಗಳಲ್ಲಿ ನೀರು ನಿಂತು ಶಿಲೀಂಧ್ರ ಬೀಜಾಣು ಹರಡುವುದು';

  @override
  String get cropSugarcaneD1Remedy =>
      'ನಿಂತ ನೀರು ಹರಿಸಿ, 55–85% ಹನಿ ನೀರು ಬಳಸಿ, ರೋಗಮುಕ್ತ ಬೀಜ ನಾಟಿ ಮಾಡಿ';

  @override
  String get cropSugarcaneD2Name => 'ಒದ್ದೆ ಮಣ್ಣಿನ ಬೀಜ ಕೊಳೆ';

  @override
  String get cropSugarcaneD2Symptoms =>
      'ನಾಟಿ ಮಾಡಿದ ಕಬ್ಬಿನ ಕಣ್ಣುಗಳು ಮೊಳಕೆ ಬರುವ ಮುನ್ನವೇ ಕಪ್ಪಾಗಿ ಕೊಳೆಯುತ್ತವೆ';

  @override
  String get cropSugarcaneD2Cause =>
      'ಹೊಸದಾಗಿ ನಾಟಿ ಮಾಡಿದ ಸಾಲುಗಳಿಗೆ 85% ಕ್ಕಿಂತ ಹೆಚ್ಚು ನೀರು ಹಾಯಿಸುವುದು';

  @override
  String get cropSugarcaneD2Remedy =>
      'ಮೊದಲ 45 ದಿನ 55–80% ಮಿತಿಯಲ್ಲಿ ಹಗುರ ಬೆಳಗಿನ ನೀರಾವರಿ ನೀಡಿ';

  @override
  String get cropSugarcaneD3Name => 'ತೇವಾಂಶ ಕೊರತೆಯ ಗಿಡ್ಡ ಗಣಿಕೆ';

  @override
  String get cropSugarcaneD3Symptoms =>
      'ಬೆಳಗ್ಗೆ 11 ಕ್ಕೆ ಎಲೆ ಸುರುಳಿಯಾಗಿ ಗಣಿಕೆ ಗಿಡ್ಡವಾಗಿ ನಾರು ಹೆಚ್ಚಾಗುತ್ತದೆ';

  @override
  String get cropSugarcaneD3Cause =>
      'ಬೇಸಿಗೆ ಬೆಳವಣಿಗೆಯಲ್ಲಿ ತೇವಾಂಶ ಮಿತಿಗಿಂತ ಹೆಚ್ಚು ಒಣಗಲು ಬಿಡುವುದು';

  @override
  String get cropSugarcaneD3Remedy =>
      'Uno ಸೆನ್ಸಾರ್ ಅನ್ನು 50–60 cm ಆಳದಲ್ಲಿಟ್ಟು 55–85% ಮಿತಿ ಸೆಟ್ ಮಾಡಿ';

  @override
  String get cropMaizeName => 'ಮೆಕ್ಕೆಜೋಳ';

  @override
  String get cropMaizeBestTime =>
      'ಬೆಳಗಿನ ಜಾವ (6–9 ಗಂಟೆ); ಮೊಳಕಾಲು ಎತ್ತರ ಮತ್ತು ತೆನೆ ಹಂತ ಮುಖ್ಯ';

  @override
  String get cropMaizeSeedling =>
      'ಮಣ್ಣು ಗಟ್ಟಿಯಾಗದಂತೆ ಮೊಳಕೆಗೆ ಲಘು ತೇವಾಂಶ (45–70%)';

  @override
  String get cropMaizeFlowering =>
      'ಹೂಗೊಂಚಲು ಮತ್ತು ಸಿಲ್ಕ್ ಬರುವಾಗ ಅತ್ಯಗತ್ಯ 55–78% ತೇವಾಂಶ';

  @override
  String get cropMaizeFruiting =>
      'ಕಾಳು ತುಂಬುವಾಗ 45–68% ಇರಿಸಿ, ಸಿಪ್ಪೆ ಒಣಗಿದಾಗ ನೀರು ನಿಲ್ಲಿಸಿ';

  @override
  String get cropMaizeMethod => 'ಸಾಲು ಬದು ಅಥವಾ ಹನಿ ನೀರಾವರಿ ಪೈಪ್';

  @override
  String get cropMaizeTexture => 'ಆಳವಾದ ಬಸಿದುಹೋಗುವ ಗೋಡು ಮಣ್ಣು';

  @override
  String get cropMaizeSoil =>
      'ಫಲವತ್ತಾದ ಗೋಡು ಮಣ್ಣು (pH 5.8–7.2); 48 ಗಂಟೆ ನೀರು ನಿಂತರೆ ಬೆಳೆ ಕುಂಠಿತವಾಗುತ್ತದೆ.';

  @override
  String get cropMaizeMulch =>
      'ಬೇಸಿಗೆ ಬಿಸಿಲಿನಲ್ಲಿ ಸಾಲುಗಳ ನಡುವೆ ಬೆಳೆ ತ್ಯಾಜ್ಯದ ಹೊದಿಕೆ ಹಾಕಿ.';

  @override
  String get cropMaizeNutrients =>
      '1/3 ಬುಡಗೊಬ್ಬರ + V6 ಮತ್ತು ಹೂಗೊಂಚಲು ಹಂತದಲ್ಲಿ ಸಾರಜನಕ ಹಾಗೂ ಜಿಂಕ್ ಸಲ್ಫೇಟ್.';

  @override
  String get cropMaizeD1Name => 'ಮೆಕ್ಕೆಜೋಳ ಎಲೆ ಕಮರು (ಬ್ಲೈಟ್)';

  @override
  String get cropMaizeD1Symptoms =>
      'ಕೆಳ ಎಲೆಗಳ ಮೇಲೆ ಸಿಗಾರ್ ಆಕಾರದ ಬೂದು-ಕಂದು ಉದ್ದ ಕಲೆಗಳು';

  @override
  String get cropMaizeD1Cause =>
      'ತಡವಾಗಿ ಹೆಚ್ಚು ನೀರು ಕೊಡುವುದರಿಂದ ಎಲೆಗಳ ಮೇಲೆ ದೀರ್ಘಕಾಲ ಇಬ್ಬನಿ ನಿಲ್ಲುವುದು';

  @override
  String get cropMaizeD1Remedy =>
      'ಬೆಳಗಿನ ಜಾವ ಮಣ್ಣಿಗೆ ಮಾತ್ರ ನೀರು ಕೊಡಿ ಮತ್ತು ಗಾಳಿಯಾಡುವ ಅಂತರ ಇರಿಸಿ';

  @override
  String get cropMaizeD2Name => 'ಬೂಷ್ಟು ಮತ್ತು ನೀರು ನಿಲ್ಲುವಿಕೆ ಕುಂಠಿತ';

  @override
  String get cropMaizeD2Symptoms =>
      'ಎಲೆ ಬುಡದಿಂದ ಹಳದಿ ಪಟ್ಟಿಗಳು ಬಂದು ಕುಬ್ಜವಾದ ಹಳದಿ ಸಸಿಗಳು';

  @override
  String get cropMaizeD2Cause =>
      'ಸಸಿ ಹಂತದಲ್ಲಿ 80% ಕ್ಕಿಂತ ಹೆಚ್ಚು ನೀರು ಸಾಲುಗಳಲ್ಲಿ ನಿಲ್ಲುವುದು';

  @override
  String get cropMaizeD2Remedy =>
      'ಸಾಲುಗಳ ತುದಿಯಲ್ಲಿ ಬಸಿಕಾಲುವೆ ಮಾಡಿ 45–75% ಮಿತಿಯಲ್ಲಿ ನೀರು ಕೊಡಿ';

  @override
  String get cropMaizeD3Name => 'ತೆನೆ ತುದಿ ಬರಡು (ಕಡಿಮೆ ಕಾಳು)';

  @override
  String get cropMaizeD3Symptoms =>
      'ಜೋಳದ ತೆನೆ ತುದಿಯಲ್ಲಿ ಕಾಳು ಕಟ್ಟದೆ ಖಾಲಿ ಉಳಿಯುವುದು';

  @override
  String get cropMaizeD3Cause =>
      'ಪರಾಗಸ್ಪರ್ಶ ವಾರದಲ್ಲಿ ಮಣ್ಣು ತುಂಬಾ ಒಣಗಿ ತೇವಾಂಶ ಕಡಿಮೆಯಾಗುವುದು';

  @override
  String get cropMaizeD3Remedy =>
      'ಹೂಗೊಂಚಲು ಮತ್ತು ಸಿಲ್ಕ್ ಹಂತದಲ್ಲಿ ತಪ್ಪದೇ 45–75% ಆಟೋ ನೀರಾವರಿ ಇರಿಸಿ';

  @override
  String get soil1Label => 'ಮಣ್ಣು 1';

  @override
  String get soil2Label => 'ಮಣ್ಣು 2';

  @override
  String get temperatureTitle => 'ತಾಪಮಾನ';

  @override
  String get humidityTitle => 'ತೇವಾಂಶ';

  @override
  String get liveDebugLabel => 'ಕೊನೆಯ ಪ್ಯಾಕೆಟ್';

  @override
  String get waitingJsonPacket => 'ಟೆಲಿಮೆಟ್ರಿ ಪ್ಯಾಕೆಟ್‌ಗಾಗಿ ಕಾಯಲಾಗುತ್ತಿದೆ...';
}
