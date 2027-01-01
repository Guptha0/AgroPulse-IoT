import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_te.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('kn'),
    Locale('te'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'AgroPulse IoT'**
  String get appTitle;

  /// No description provided for @langEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get langEnglish;

  /// No description provided for @langKannada.
  ///
  /// In en, this message translates to:
  /// **'ಕನ್ನಡ'**
  String get langKannada;

  /// No description provided for @langHindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get langHindi;

  /// No description provided for @langTelugu.
  ///
  /// In en, this message translates to:
  /// **'తెలుగు'**
  String get langTelugu;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navGuide.
  ///
  /// In en, this message translates to:
  /// **'Plant Guide'**
  String get navGuide;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @navActivityHelp.
  ///
  /// In en, this message translates to:
  /// **'Activity & Help'**
  String get navActivityHelp;

  /// No description provided for @statusConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get statusConnected;

  /// No description provided for @statusDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo Mode'**
  String get statusDemo;

  /// No description provided for @statusScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning'**
  String get statusScanning;

  /// No description provided for @statusConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting'**
  String get statusConnecting;

  /// No description provided for @statusDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get statusDisconnected;

  /// No description provided for @statusError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get statusError;

  /// No description provided for @demoToggle.
  ///
  /// In en, this message translates to:
  /// **'Demo'**
  String get demoToggle;

  /// No description provided for @connectBtn.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get connectBtn;

  /// No description provided for @disconnectBtn.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnectBtn;

  /// No description provided for @btConnectChipTitle.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth'**
  String get btConnectChipTitle;

  /// No description provided for @btConnectChipSub.
  ///
  /// In en, this message translates to:
  /// **'BLE / HC-05'**
  String get btConnectChipSub;

  /// No description provided for @wifiConnectChipTitle.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi'**
  String get wifiConnectChipTitle;

  /// No description provided for @wifiConnectChipSub.
  ///
  /// In en, this message translates to:
  /// **'ESP32 Hotspot / IP'**
  String get wifiConnectChipSub;

  /// No description provided for @connectedViaWifi.
  ///
  /// In en, this message translates to:
  /// **'Connected via Wi-Fi • {address}'**
  String connectedViaWifi(String address);

  /// No description provided for @connectedViaBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Connected via Bluetooth • {name}'**
  String connectedViaBluetooth(String name);

  /// No description provided for @noTelemetryYet.
  ///
  /// In en, this message translates to:
  /// **'Waiting for sensor reading...'**
  String get noTelemetryYet;

  /// No description provided for @updatedLive.
  ///
  /// In en, this message translates to:
  /// **'Updated {time} (live)'**
  String updatedLive(String time);

  /// No description provided for @updatedSecondsAgo.
  ///
  /// In en, this message translates to:
  /// **'Updated {time} ({seconds}s ago)'**
  String updatedSecondsAgo(String time, int seconds);

  /// No description provided for @staleDataWarning.
  ///
  /// In en, this message translates to:
  /// **'Signal delayed (>{seconds}s) — awaiting live reading'**
  String staleDataWarning(int seconds);

  /// No description provided for @simPresetLabel.
  ///
  /// In en, this message translates to:
  /// **'Test Scenario:'**
  String get simPresetLabel;

  /// No description provided for @presetBalanced.
  ///
  /// In en, this message translates to:
  /// **'Healthy Farm'**
  String get presetBalanced;

  /// No description provided for @presetDrySoil.
  ///
  /// In en, this message translates to:
  /// **'Dry Soil'**
  String get presetDrySoil;

  /// No description provided for @presetEmptyTank.
  ///
  /// In en, this message translates to:
  /// **'Empty Tank'**
  String get presetEmptyTank;

  /// No description provided for @presetWetSoil.
  ///
  /// In en, this message translates to:
  /// **'Wet Soil'**
  String get presetWetSoil;

  /// No description provided for @btSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect via Bluetooth'**
  String get btSheetTitle;

  /// No description provided for @btSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Supports ESP32 BLE (AgroPulse-ESP32) and Classic HC-05 / HC-06 (9600 baud).'**
  String get btSheetSubtitle;

  /// No description provided for @wifiSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect via Wi-Fi (ESP32)'**
  String get wifiSheetTitle;

  /// No description provided for @wifiSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join the greenhouse Wi-Fi hotspot or enter your router IP, then tap Connect Now.'**
  String get wifiSheetSubtitle;

  /// No description provided for @wifiHotspotCardTitle.
  ///
  /// In en, this message translates to:
  /// **'ESP32 Hotspot Defaults'**
  String get wifiHotspotCardTitle;

  /// No description provided for @wifiSsidHint.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Name (SSID): AgroPulse-AP'**
  String get wifiSsidHint;

  /// No description provided for @wifiPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Password: 12345678'**
  String get wifiPasswordHint;

  /// No description provided for @wifiConnectNowBtn.
  ///
  /// In en, this message translates to:
  /// **'Connect Now'**
  String get wifiConnectNowBtn;

  /// No description provided for @recentWifiLabel.
  ///
  /// In en, this message translates to:
  /// **'RECENT WI-FI ENDPOINTS'**
  String get recentWifiLabel;

  /// No description provided for @scanBtBtn.
  ///
  /// In en, this message translates to:
  /// **'Scan Bluetooth'**
  String get scanBtBtn;

  /// No description provided for @stopScanBtn.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stopScanBtn;

  /// No description provided for @lastPairedLabel.
  ///
  /// In en, this message translates to:
  /// **'LAST BLUETOOTH DEVICE'**
  String get lastPairedLabel;

  /// No description provided for @bluetoothDevicesCount.
  ///
  /// In en, this message translates to:
  /// **'BLUETOOTH DEVICES ({count})'**
  String bluetoothDevicesCount(int count);

  /// No description provided for @noDevicesFoundHint.
  ///
  /// In en, this message translates to:
  /// **'Tap \"Scan Bluetooth\" to find AgroPulse-ESP32 or paired HC-05 modules.'**
  String get noDevicesFoundHint;

  /// No description provided for @bridgeIpLabel.
  ///
  /// In en, this message translates to:
  /// **'Host / IP Address'**
  String get bridgeIpLabel;

  /// No description provided for @bridgePortLabel.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get bridgePortLabel;

  /// No description provided for @runOfflineDemoBtn.
  ///
  /// In en, this message translates to:
  /// **'Try Offline Demo Without Hardware'**
  String get runOfflineDemoBtn;

  /// No description provided for @pairedBadge.
  ///
  /// In en, this message translates to:
  /// **'PAIRED'**
  String get pairedBadge;

  /// No description provided for @invalidHostPort.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid IP address and port (1–65535).'**
  String get invalidHostPort;

  /// No description provided for @connectSubtitleDemo.
  ///
  /// In en, this message translates to:
  /// **'Practice mode · No hardware needed'**
  String get connectSubtitleDemo;

  /// No description provided for @connectSubtitleConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting to {name}...'**
  String connectSubtitleConnecting(String name);

  /// No description provided for @connectSubtitleScanning.
  ///
  /// In en, this message translates to:
  /// **'Looking for nearby Bluetooth devices...'**
  String get connectSubtitleScanning;

  /// No description provided for @connectSubtitleOffline.
  ///
  /// In en, this message translates to:
  /// **'Choose Bluetooth or Wi-Fi above, or switch Demo ON'**
  String get connectSubtitleOffline;

  /// No description provided for @awaitingTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready to Monitor Your Farm'**
  String get awaitingTitle;

  /// No description provided for @awaitingBody.
  ///
  /// In en, this message translates to:
  /// **'Connect via Bluetooth or Wi-Fi hotspot above, or turn on Demo Mode to test pumps and crop settings.'**
  String get awaitingBody;

  /// No description provided for @startDemoBtn.
  ///
  /// In en, this message translates to:
  /// **'Start Demo Mode'**
  String get startDemoBtn;

  /// No description provided for @heroOfflineTitle.
  ///
  /// In en, this message translates to:
  /// **'Controller Not Connected'**
  String get heroOfflineTitle;

  /// No description provided for @heroOfflineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose \"Bluetooth\" or \"Wi-Fi\" at the top, or turn on \"Demo\" to see live soil and water levels.'**
  String get heroOfflineSubtitle;

  /// No description provided for @heroTankEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Water Tank Empty — Refill Tank First'**
  String get heroTankEmptyTitle;

  /// No description provided for @heroTankEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Irrigation pump is locked safely so the motor does not burn out dry.'**
  String get heroTankEmptySubtitle;

  /// No description provided for @heroIrrigatingTitle.
  ///
  /// In en, this message translates to:
  /// **'Soil is Dry — Watering Plant Now'**
  String get heroIrrigatingTitle;

  /// No description provided for @heroIrrigatingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Irrigation pump is running until soil moisture reaches {stopPct}%.'**
  String heroIrrigatingSubtitle(int stopPct);

  /// No description provided for @heroDryPausedTitle.
  ///
  /// In en, this message translates to:
  /// **'Soil Needs Water — Ready to Irrigate'**
  String get heroDryPausedTitle;

  /// No description provided for @heroDryPausedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Moisture is below {startPct}%. Switch to Automatic or turn on the Field Pump below.'**
  String heroDryPausedSubtitle(int startPct);

  /// No description provided for @heroTankRefillingTitle.
  ///
  /// In en, this message translates to:
  /// **'Water Tank Low — Refilling Tank Now'**
  String get heroTankRefillingTitle;

  /// No description provided for @heroTankRefillingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tank refill pump is running to keep enough water ready for irrigation.'**
  String get heroTankRefillingSubtitle;

  /// No description provided for @heroHealthyTitle.
  ///
  /// In en, this message translates to:
  /// **'Soil is Healthy — No Water Needed'**
  String get heroHealthyTitle;

  /// No description provided for @heroHealthySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Moisture and water tank are both in a safe range for your crops.'**
  String get heroHealthySubtitle;

  /// No description provided for @soilMoistureTitle.
  ///
  /// In en, this message translates to:
  /// **'Soil Moisture'**
  String get soilMoistureTitle;

  /// No description provided for @tankLevelTitle.
  ///
  /// In en, this message translates to:
  /// **'Water Tank Level'**
  String get tankLevelTitle;

  /// No description provided for @soilBadgeDry.
  ///
  /// In en, this message translates to:
  /// **'Dry · Needs Water'**
  String get soilBadgeDry;

  /// No description provided for @soilBadgeOptimal.
  ///
  /// In en, this message translates to:
  /// **'Healthy'**
  String get soilBadgeOptimal;

  /// No description provided for @soilBadgeWet.
  ///
  /// In en, this message translates to:
  /// **'Very Wet'**
  String get soilBadgeWet;

  /// No description provided for @badgeOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get badgeOffline;

  /// No description provided for @tankBadgeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get tankBadgeEmpty;

  /// No description provided for @tankBadgeLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get tankBadgeLow;

  /// No description provided for @tankBadgeMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get tankBadgeMedium;

  /// No description provided for @tankBadgeFull.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get tankBadgeFull;

  /// No description provided for @idealRangeLabel.
  ///
  /// In en, this message translates to:
  /// **'Target: {start}%–{stop}%'**
  String idealRangeLabel(int start, int stop);

  /// No description provided for @refillTriggerLabel.
  ///
  /// In en, this message translates to:
  /// **'Auto refill < {low}'**
  String refillTriggerLabel(int low);

  /// No description provided for @refillingBadge.
  ///
  /// In en, this message translates to:
  /// **'REFILLING'**
  String get refillingBadge;

  /// No description provided for @calibratedSoilLabel.
  ///
  /// In en, this message translates to:
  /// **'SOIL WATER %'**
  String get calibratedSoilLabel;

  /// No description provided for @technicalDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Technical Details (Sensor Raw Values)'**
  String get technicalDetailsTitle;

  /// No description provided for @soilRawLabel.
  ///
  /// In en, this message translates to:
  /// **'Soil Sensor Raw (A0)'**
  String get soilRawLabel;

  /// No description provided for @tankRawLabel.
  ///
  /// In en, this message translates to:
  /// **'Tank Sensor Raw (A1)'**
  String get tankRawLabel;

  /// No description provided for @hysteresisBandLabel.
  ///
  /// In en, this message translates to:
  /// **'Auto Watering Range'**
  String get hysteresisBandLabel;

  /// No description provided for @dryRunFloorLabel.
  ///
  /// In en, this message translates to:
  /// **'Dry-Run Safety Cutoff'**
  String get dryRunFloorLabel;

  /// No description provided for @relayPin1Label.
  ///
  /// In en, this message translates to:
  /// **'Irrigation Relay Pin'**
  String get relayPin1Label;

  /// No description provided for @relayPin2Label.
  ///
  /// In en, this message translates to:
  /// **'Tank Refill Relay Pin'**
  String get relayPin2Label;

  /// No description provided for @pumpControlTitle.
  ///
  /// In en, this message translates to:
  /// **'Water Pump Controls'**
  String get pumpControlTitle;

  /// No description provided for @modeAutoLabel.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get modeAutoLabel;

  /// No description provided for @modeAutoSub.
  ///
  /// In en, this message translates to:
  /// **'Auto watering by sensor'**
  String get modeAutoSub;

  /// No description provided for @modeManualLabel.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get modeManualLabel;

  /// No description provided for @modeManualSub.
  ///
  /// In en, this message translates to:
  /// **'You turn ON / OFF'**
  String get modeManualSub;

  /// No description provided for @modeBadgeAuto.
  ///
  /// In en, this message translates to:
  /// **'AUTO MODE'**
  String get modeBadgeAuto;

  /// No description provided for @modeBadgeManual.
  ///
  /// In en, this message translates to:
  /// **'MANUAL CONTROL'**
  String get modeBadgeManual;

  /// No description provided for @pump1Title.
  ///
  /// In en, this message translates to:
  /// **'Field Irrigation Pump'**
  String get pump1Title;

  /// No description provided for @pump1SubAuto.
  ///
  /// In en, this message translates to:
  /// **'Turns ON below {start}% · OFF at {stop}%'**
  String pump1SubAuto(int start, int stop);

  /// No description provided for @pump1SubManual.
  ///
  /// In en, this message translates to:
  /// **'Tap button below to water crops now'**
  String get pump1SubManual;

  /// No description provided for @pump1SubLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked: Tank is empty — refill tank first'**
  String get pump1SubLocked;

  /// No description provided for @pump2Title.
  ///
  /// In en, this message translates to:
  /// **'Tank Refill Pump'**
  String get pump2Title;

  /// No description provided for @pump2SubAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto refills when tank drops low'**
  String get pump2SubAuto;

  /// No description provided for @pump2SubManual.
  ///
  /// In en, this message translates to:
  /// **'Tap button below to fill storage tank'**
  String get pump2SubManual;

  /// No description provided for @turnOnWatering.
  ///
  /// In en, this message translates to:
  /// **'Start Watering'**
  String get turnOnWatering;

  /// No description provided for @turnOffWatering.
  ///
  /// In en, this message translates to:
  /// **'Stop Watering'**
  String get turnOffWatering;

  /// No description provided for @turnOnRefill.
  ///
  /// In en, this message translates to:
  /// **'Start Tank Refill'**
  String get turnOnRefill;

  /// No description provided for @turnOffRefill.
  ///
  /// In en, this message translates to:
  /// **'Stop Tank Refill'**
  String get turnOffRefill;

  /// No description provided for @pumpRunning.
  ///
  /// In en, this message translates to:
  /// **'ON'**
  String get pumpRunning;

  /// No description provided for @pumpStopped.
  ///
  /// In en, this message translates to:
  /// **'OFF'**
  String get pumpStopped;

  /// No description provided for @pumpLocked.
  ///
  /// In en, this message translates to:
  /// **'LOCKED'**
  String get pumpLocked;

  /// No description provided for @dryRunBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'DRY-RUN PROTECTION ACTIVE'**
  String get dryRunBannerTitle;

  /// No description provided for @dryRunBannerBody.
  ///
  /// In en, this message translates to:
  /// **'Water tank is EMPTY (Raw: {raw} <= 100). Field Irrigation Pump is locked out safely to prevent dry motor damage.'**
  String dryRunBannerBody(int raw);

  /// No description provided for @toastConnectFirst.
  ///
  /// In en, this message translates to:
  /// **'Connect your device or turn on Demo Mode first.'**
  String get toastConnectFirst;

  /// No description provided for @toastDryRunLocked.
  ///
  /// In en, this message translates to:
  /// **'Safety Lock: Water tank is EMPTY! Refill the tank before starting irrigation.'**
  String get toastDryRunLocked;

  /// No description provided for @toastSwitchToManual.
  ///
  /// In en, this message translates to:
  /// **'Switch to Manual mode above to turn pumps ON or OFF yourself.'**
  String get toastSwitchToManual;

  /// No description provided for @guideTitle.
  ///
  /// In en, this message translates to:
  /// **'Irrigated Crop Guide'**
  String get guideTitle;

  /// No description provided for @guideSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap any food crop to open full watering schedule, soil care, and disease prevention.'**
  String get guideSubtitle;

  /// No description provided for @searchCropHint.
  ///
  /// In en, this message translates to:
  /// **'Search irrigated crop or disease...'**
  String get searchCropHint;

  /// No description provided for @catAll.
  ///
  /// In en, this message translates to:
  /// **'All Crops'**
  String get catAll;

  /// No description provided for @catVegetables.
  ///
  /// In en, this message translates to:
  /// **'Vegetables'**
  String get catVegetables;

  /// No description provided for @catLeafy.
  ///
  /// In en, this message translates to:
  /// **'Leafy Greens'**
  String get catLeafy;

  /// No description provided for @catFruits.
  ///
  /// In en, this message translates to:
  /// **'Fruit / Orchard Crops'**
  String get catFruits;

  /// No description provided for @waterNeedHigh.
  ///
  /// In en, this message translates to:
  /// **'High Water'**
  String get waterNeedHigh;

  /// No description provided for @waterNeedModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate Water'**
  String get waterNeedModerate;

  /// No description provided for @noCropsMatched.
  ///
  /// In en, this message translates to:
  /// **'No crops match your search.'**
  String get noCropsMatched;

  /// No description provided for @cropThresholdsApplied.
  ///
  /// In en, this message translates to:
  /// **'Applied {crop} thresholds ({start}%–{stop}%).'**
  String cropThresholdsApplied(String crop, int start, int stop);

  /// No description provided for @detailAutoApplyTitle.
  ///
  /// In en, this message translates to:
  /// **'Target Soil Moisture & Auto-Apply'**
  String get detailAutoApplyTitle;

  /// No description provided for @detailCriticalDryLabel.
  ///
  /// In en, this message translates to:
  /// **'Start Pump Below'**
  String get detailCriticalDryLabel;

  /// No description provided for @detailStopTargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Stop Pump At'**
  String get detailStopTargetLabel;

  /// No description provided for @applyToControllerBtn.
  ///
  /// In en, this message translates to:
  /// **'Apply to My Controller'**
  String get applyToControllerBtn;

  /// No description provided for @detailScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Irrigation Schedule & Method'**
  String get detailScheduleTitle;

  /// No description provided for @detailBestTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Best Time to Water'**
  String get detailBestTimeLabel;

  /// No description provided for @detailSeedlingStage.
  ///
  /// In en, this message translates to:
  /// **'Seedling Stage'**
  String get detailSeedlingStage;

  /// No description provided for @detailFloweringStage.
  ///
  /// In en, this message translates to:
  /// **'Flowering Stage'**
  String get detailFloweringStage;

  /// No description provided for @detailFruitingStage.
  ///
  /// In en, this message translates to:
  /// **'Fruiting / Harvest Stage'**
  String get detailFruitingStage;

  /// No description provided for @detailMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Recommended Method'**
  String get detailMethodLabel;

  /// No description provided for @detailSoilCareTitle.
  ///
  /// In en, this message translates to:
  /// **'Soil & Nutrient Care'**
  String get detailSoilCareTitle;

  /// No description provided for @detailSoilDrainageLabel.
  ///
  /// In en, this message translates to:
  /// **'Soil & Drainage'**
  String get detailSoilDrainageLabel;

  /// No description provided for @detailMulchLabel.
  ///
  /// In en, this message translates to:
  /// **'Mulching to Retain Moisture'**
  String get detailMulchLabel;

  /// No description provided for @detailNutrientsLabel.
  ///
  /// In en, this message translates to:
  /// **'Organic & NPK Feeding'**
  String get detailNutrientsLabel;

  /// No description provided for @detailDiseasesTitle.
  ///
  /// In en, this message translates to:
  /// **'Common Diseases & Prevention'**
  String get detailDiseasesTitle;

  /// No description provided for @symptomsLabel.
  ///
  /// In en, this message translates to:
  /// **'Early Visual Symptoms'**
  String get symptomsLabel;

  /// No description provided for @detailCauseLabel.
  ///
  /// In en, this message translates to:
  /// **'Moisture / Watering Cause'**
  String get detailCauseLabel;

  /// No description provided for @detailPreventionLabel.
  ///
  /// In en, this message translates to:
  /// **'Prevention & Treatment'**
  String get detailPreventionLabel;

  /// No description provided for @cropTomatoName.
  ///
  /// In en, this message translates to:
  /// **'Tomato'**
  String get cropTomatoName;

  /// No description provided for @cropTomatoBestTime.
  ///
  /// In en, this message translates to:
  /// **'Early morning (6:00–8:30 AM) so leaves stay dry by midday'**
  String get cropTomatoBestTime;

  /// No description provided for @cropTomatoSeedling.
  ///
  /// In en, this message translates to:
  /// **'Light root-zone watering every 1–2 days'**
  String get cropTomatoSeedling;

  /// No description provided for @cropTomatoFlowering.
  ///
  /// In en, this message translates to:
  /// **'Steady irrigation every 2 days; avoid moisture stress'**
  String get cropTomatoFlowering;

  /// No description provided for @cropTomatoFruiting.
  ///
  /// In en, this message translates to:
  /// **'Consistent watering every 1–2 days to prevent fruit cracking'**
  String get cropTomatoFruiting;

  /// No description provided for @cropTomatoMethod.
  ///
  /// In en, this message translates to:
  /// **'Inline drip irrigation at root zone; never overhead spray'**
  String get cropTomatoMethod;

  /// No description provided for @cropTomatoSoil.
  ///
  /// In en, this message translates to:
  /// **'Well-drained loamy soil (pH 6.0–6.8); raised beds prevent root rot'**
  String get cropTomatoSoil;

  /// No description provided for @cropTomatoMulch.
  ///
  /// In en, this message translates to:
  /// **'Apply 5 cm dry straw or black silver mulch to cut evaporation by 40%'**
  String get cropTomatoMulch;

  /// No description provided for @cropTomatoNutrients.
  ///
  /// In en, this message translates to:
  /// **'Vermicompost at planting + calcium/potash top-dress at fruiting'**
  String get cropTomatoNutrients;

  /// No description provided for @cropTomatoD1Name.
  ///
  /// In en, this message translates to:
  /// **'Early Blight (Alternaria)'**
  String get cropTomatoD1Name;

  /// No description provided for @cropTomatoD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Dark brown bull\'s-eye ring spots on lower older leaves turning yellow'**
  String get cropTomatoD1Symptoms;

  /// No description provided for @cropTomatoD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Evening foliage wetting and splash from bare soil during flood watering'**
  String get cropTomatoD1Cause;

  /// No description provided for @cropTomatoD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Prune bottom leaves, switch strictly to morning drip, spray neem oil (3 ml/L) or copper oxychloride'**
  String get cropTomatoD1Remedy;

  /// No description provided for @cropTomatoD2Name.
  ///
  /// In en, this message translates to:
  /// **'Blossom End Rot'**
  String get cropTomatoD2Name;

  /// No description provided for @cropTomatoD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Leathery black sunken patch at the bottom blossom end of green/ripening fruit'**
  String get cropTomatoD2Symptoms;

  /// No description provided for @cropTomatoD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Sharp dry-to-wet moisture swings blocking calcium uptake to developing fruit'**
  String get cropTomatoD2Cause;

  /// No description provided for @cropTomatoD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep steady 45–75% moisture via automatic sensor hysteresis and supplement calcium nitrate'**
  String get cropTomatoD2Remedy;

  /// No description provided for @cropChiliName.
  ///
  /// In en, this message translates to:
  /// **'Chili / Capsicum'**
  String get cropChiliName;

  /// No description provided for @cropChiliBestTime.
  ///
  /// In en, this message translates to:
  /// **'Morning (6:30–9:00 AM)'**
  String get cropChiliBestTime;

  /// No description provided for @cropChiliSeedling.
  ///
  /// In en, this message translates to:
  /// **'Light watering every 2 days; keep top soil moist, never soggy'**
  String get cropChiliSeedling;

  /// No description provided for @cropChiliFlowering.
  ///
  /// In en, this message translates to:
  /// **'Moderate irrigation every 2–3 days; mild stress aids fruit set'**
  String get cropChiliFlowering;

  /// No description provided for @cropChiliFruiting.
  ///
  /// In en, this message translates to:
  /// **'Regular drip every 2 days during pod sizing'**
  String get cropChiliFruiting;

  /// No description provided for @cropChiliMethod.
  ///
  /// In en, this message translates to:
  /// **'Drip emitters or shallow furrow beside ridge (avoid stem collar flooding)'**
  String get cropChiliMethod;

  /// No description provided for @cropChiliSoil.
  ///
  /// In en, this message translates to:
  /// **'Sandy-loam raised bed with fast drainage; intolerant of standing water'**
  String get cropChiliSoil;

  /// No description provided for @cropChiliMulch.
  ///
  /// In en, this message translates to:
  /// **'Organic dry leaf or paddy straw mulch keeps roots cool in summer'**
  String get cropChiliMulch;

  /// No description provided for @cropChiliNutrients.
  ///
  /// In en, this message translates to:
  /// **'FYM compost + neem cake base; balanced NPK 19:19:19 weekly fertigation'**
  String get cropChiliNutrients;

  /// No description provided for @cropChiliD1Name.
  ///
  /// In en, this message translates to:
  /// **'Phytophthora Root & Collar Rot'**
  String get cropChiliD1Name;

  /// No description provided for @cropChiliD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Sudden whole-plant wilting while leaves remain green; dark water-soaked stem base'**
  String get cropChiliD1Symptoms;

  /// No description provided for @cropChiliD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Over-irrigation (>75% moisture) and stagnant water around root collar'**
  String get cropChiliD1Cause;

  /// No description provided for @cropChiliD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Enforce 38–70% moisture cutoff, drain beds, drench root zone with Trichoderma viride'**
  String get cropChiliD1Remedy;

  /// No description provided for @cropChiliD2Name.
  ///
  /// In en, this message translates to:
  /// **'Leaf Curl & Thrips/Mite Complex'**
  String get cropChiliD2Name;

  /// No description provided for @cropChiliD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Upward boat-shaped curling or crinkling of tender top leaves and stunted shoots'**
  String get cropChiliD2Symptoms;

  /// No description provided for @cropChiliD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Prolonged dry soil stress (<30%) weakens plant sap and triggers mite buildup'**
  String get cropChiliD2Cause;

  /// No description provided for @cropChiliD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Maintain steady moisture, apply neem seed kernel extract (5%) or spinosad/wettable sulfur'**
  String get cropChiliD2Remedy;

  /// No description provided for @cropOkraName.
  ///
  /// In en, this message translates to:
  /// **'Okra (Bhindi)'**
  String get cropOkraName;

  /// No description provided for @cropOkraBestTime.
  ///
  /// In en, this message translates to:
  /// **'Early morning (6:00–8:30 AM)'**
  String get cropOkraBestTime;

  /// No description provided for @cropOkraSeedling.
  ///
  /// In en, this message translates to:
  /// **'Every 3 days until seedlings reach 15 cm height'**
  String get cropOkraSeedling;

  /// No description provided for @cropOkraFlowering.
  ///
  /// In en, this message translates to:
  /// **'Every 2–3 days as flower buds open'**
  String get cropOkraFlowering;

  /// No description provided for @cropOkraFruiting.
  ///
  /// In en, this message translates to:
  /// **'Every 2 days during continuous pod harvest'**
  String get cropOkraFruiting;

  /// No description provided for @cropOkraMethod.
  ///
  /// In en, this message translates to:
  /// **'Drip line along crop row or alternate-furrow irrigation'**
  String get cropOkraMethod;

  /// No description provided for @cropOkraSoil.
  ///
  /// In en, this message translates to:
  /// **'Fertile sandy-loam to clay-loam with good drainage (pH 6.0–7.5)'**
  String get cropOkraSoil;

  /// No description provided for @cropOkraMulch.
  ///
  /// In en, this message translates to:
  /// **'Rice husk or dried grass mulch between rows preserves root moisture'**
  String get cropOkraMulch;

  /// No description provided for @cropOkraNutrients.
  ///
  /// In en, this message translates to:
  /// **'Compost + Azospirillum at sowing; nitrogen split dose at 30 days'**
  String get cropOkraNutrients;

  /// No description provided for @cropOkraD1Name.
  ///
  /// In en, this message translates to:
  /// **'Powdery Mildew'**
  String get cropOkraD1Name;

  /// No description provided for @cropOkraD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'White flour-like patches coating upper and lower surfaces of older leaves'**
  String get cropOkraD1Symptoms;

  /// No description provided for @cropOkraD1Cause.
  ///
  /// In en, this message translates to:
  /// **'High greenhouse humidity combined with stagnant damp soil'**
  String get cropOkraD1Cause;

  /// No description provided for @cropOkraD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep 40–70% moisture, improve spacing/airflow, spray sour buttermilk or wettable sulfur (2 g/L)'**
  String get cropOkraD1Remedy;

  /// No description provided for @cropOkraD2Name.
  ///
  /// In en, this message translates to:
  /// **'Yellow Vein Mosaic & Wilt'**
  String get cropOkraD2Name;

  /// No description provided for @cropOkraD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Bright yellow network of veins with dwarfed pale pods and slow growth'**
  String get cropOkraD2Symptoms;

  /// No description provided for @cropOkraD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Irregular moisture stress plus whitefly pressure in warm dry spells'**
  String get cropOkraD2Cause;

  /// No description provided for @cropOkraD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Rogue infected plants early, keep steady irrigation, use yellow sticky traps and neem oil'**
  String get cropOkraD2Remedy;

  /// No description provided for @cropBrinjalName.
  ///
  /// In en, this message translates to:
  /// **'Brinjal (Eggplant)'**
  String get cropBrinjalName;

  /// No description provided for @cropBrinjalBestTime.
  ///
  /// In en, this message translates to:
  /// **'Morning (6:00–9:00 AM)'**
  String get cropBrinjalBestTime;

  /// No description provided for @cropBrinjalSeedling.
  ///
  /// In en, this message translates to:
  /// **'Every 2–3 days for 2 weeks after transplanting'**
  String get cropBrinjalSeedling;

  /// No description provided for @cropBrinjalFlowering.
  ///
  /// In en, this message translates to:
  /// **'Every 2 days to prevent flower drop'**
  String get cropBrinjalFlowering;

  /// No description provided for @cropBrinjalFruiting.
  ///
  /// In en, this message translates to:
  /// **'Consistent moisture every 2 days for glossy, non-bitter fruits'**
  String get cropBrinjalFruiting;

  /// No description provided for @cropBrinjalMethod.
  ///
  /// In en, this message translates to:
  /// **'Drip irrigation at base or ridge-and-furrow avoiding stem contact'**
  String get cropBrinjalMethod;

  /// No description provided for @cropBrinjalSoil.
  ///
  /// In en, this message translates to:
  /// **'Deep well-drained loamy soil; avoid heavy clay basins'**
  String get cropBrinjalSoil;

  /// No description provided for @cropBrinjalMulch.
  ///
  /// In en, this message translates to:
  /// **'Straw mulch reduces soil splash and stabilizes soil temperature'**
  String get cropBrinjalMulch;

  /// No description provided for @cropBrinjalNutrients.
  ///
  /// In en, this message translates to:
  /// **'Well-rotted compost + wood ash/potash during fruiting flushes'**
  String get cropBrinjalNutrients;

  /// No description provided for @cropBrinjalD1Name.
  ///
  /// In en, this message translates to:
  /// **'Bacterial Wilt'**
  String get cropBrinjalD1Name;

  /// No description provided for @cropBrinjalD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Sudden drooping of green leaves without yellowing; white ooze in stem water test'**
  String get cropBrinjalD1Symptoms;

  /// No description provided for @cropBrinjalD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Warm waterlogged soil (>75%) allows soil bacteria to invade roots fast'**
  String get cropBrinjalD1Cause;

  /// No description provided for @cropBrinjalD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep 42–72% moisture, apply Pseudomonas fluorescens/Trichoderma, remove wilted plants immediately'**
  String get cropBrinjalD1Remedy;

  /// No description provided for @cropBrinjalD2Name.
  ///
  /// In en, this message translates to:
  /// **'Phomopsis Blight & Fruit Rot'**
  String get cropBrinjalD2Name;

  /// No description provided for @cropBrinjalD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Circular grey-brown leaf lesions and sunken pale-brown fruit rot'**
  String get cropBrinjalD2Symptoms;

  /// No description provided for @cropBrinjalD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Heavy splashing irrigation wetting lower fruits and stems'**
  String get cropBrinjalD2Cause;

  /// No description provided for @cropBrinjalD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Use drip irrigation only, stake heavy branches off soil, apply bio-fungicide or copper spray'**
  String get cropBrinjalD2Remedy;

  /// No description provided for @cropCucumberName.
  ///
  /// In en, this message translates to:
  /// **'Cucumber'**
  String get cropCucumberName;

  /// No description provided for @cropCucumberBestTime.
  ///
  /// In en, this message translates to:
  /// **'Early morning (never leave foliage wet overnight)'**
  String get cropCucumberBestTime;

  /// No description provided for @cropCucumberSeedling.
  ///
  /// In en, this message translates to:
  /// **'Light daily or alternate-day drip for shallow roots'**
  String get cropCucumberSeedling;

  /// No description provided for @cropCucumberFlowering.
  ///
  /// In en, this message translates to:
  /// **'Daily moderate drip; pollination fails under dry stress'**
  String get cropCucumberFlowering;

  /// No description provided for @cropCucumberFruiting.
  ///
  /// In en, this message translates to:
  /// **'Daily irrigation because fruits are 95% water and bitter if dry'**
  String get cropCucumberFruiting;

  /// No description provided for @cropCucumberMethod.
  ///
  /// In en, this message translates to:
  /// **'Drip tape along trellis base with gentle flow'**
  String get cropCucumberMethod;

  /// No description provided for @cropCucumberSoil.
  ///
  /// In en, this message translates to:
  /// **'Light, humus-rich, fast-draining sandy loam on raised beds'**
  String get cropCucumberSoil;

  /// No description provided for @cropCucumberMulch.
  ///
  /// In en, this message translates to:
  /// **'Silver-black plastic or clean straw mulch prevents soil-borne fruit rot'**
  String get cropCucumberMulch;

  /// No description provided for @cropCucumberNutrients.
  ///
  /// In en, this message translates to:
  /// **'Rich compost + weekly liquid seaweed or 19:19:19 + potassium boost'**
  String get cropCucumberNutrients;

  /// No description provided for @cropCucumberD1Name.
  ///
  /// In en, this message translates to:
  /// **'Downy Mildew'**
  String get cropCucumberD1Name;

  /// No description provided for @cropCucumberD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Angular yellow mosaic patches bounded by leaf veins with grey-purple fuzz underneath'**
  String get cropCucumberD1Symptoms;

  /// No description provided for @cropCucumberD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Nighttime leaf wetness and stagnant greenhouse humidity above 80%'**
  String get cropCucumberD1Cause;

  /// No description provided for @cropCucumberD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Irrigate early morning only (50–80%), open greenhouse vents, spray potassium bicarbonate or neem'**
  String get cropCucumberD1Remedy;

  /// No description provided for @cropCucumberD2Name.
  ///
  /// In en, this message translates to:
  /// **'Pythium Root & Cottony Leak'**
  String get cropCucumberD2Name;

  /// No description provided for @cropCucumberD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Water-soaked collapsing vines at soil line or white cottony mold on touching fruits'**
  String get cropCucumberD2Symptoms;

  /// No description provided for @cropCucumberD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Over-saturated soggy beds (>85%) with poor drainage'**
  String get cropCucumberD2Cause;

  /// No description provided for @cropCucumberD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Trellis vines vertically, keep moisture <=80%, drench soil with Trichoderma harzianum'**
  String get cropCucumberD2Remedy;

  /// No description provided for @cropSpinachName.
  ///
  /// In en, this message translates to:
  /// **'Spinach & Leafy Greens'**
  String get cropSpinachName;

  /// No description provided for @cropSpinachBestTime.
  ///
  /// In en, this message translates to:
  /// **'Early morning (6:00–8:00 AM)'**
  String get cropSpinachBestTime;

  /// No description provided for @cropSpinachSeedling.
  ///
  /// In en, this message translates to:
  /// **'Gentle daily mist or light drip to prevent crusting'**
  String get cropSpinachSeedling;

  /// No description provided for @cropSpinachFlowering.
  ///
  /// In en, this message translates to:
  /// **'Consistent light watering every 1–2 days to prevent early bolting'**
  String get cropSpinachFlowering;

  /// No description provided for @cropSpinachFruiting.
  ///
  /// In en, this message translates to:
  /// **'Light morning irrigation before harvest keeps leaves crisp'**
  String get cropSpinachFruiting;

  /// No description provided for @cropSpinachMethod.
  ///
  /// In en, this message translates to:
  /// **'Micro-sprinkler in morning or closely spaced drip lines'**
  String get cropSpinachMethod;

  /// No description provided for @cropSpinachSoil.
  ///
  /// In en, this message translates to:
  /// **'Loose, fertile silt-loam with rapid surface drainage'**
  String get cropSpinachSoil;

  /// No description provided for @cropSpinachMulch.
  ///
  /// In en, this message translates to:
  /// **'Fine compost top-dressing retains shallow surface moisture'**
  String get cropSpinachMulch;

  /// No description provided for @cropSpinachNutrients.
  ///
  /// In en, this message translates to:
  /// **'Nitrogen-rich vermicompost or cow-dung slurry every 15 days'**
  String get cropSpinachNutrients;

  /// No description provided for @cropSpinachD1Name.
  ///
  /// In en, this message translates to:
  /// **'Damping Off & Pythium Root Rot'**
  String get cropSpinachD1Name;

  /// No description provided for @cropSpinachD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Young seedlings pinch and fall over at soil line with slimy brown stems'**
  String get cropSpinachD1Symptoms;

  /// No description provided for @cropSpinachD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Standing surface water and cool soggy beds (>85%)'**
  String get cropSpinachD1Cause;

  /// No description provided for @cropSpinachD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Stop watering at 80%, thin crowded seedlings for airflow, apply Trichoderma bio-agent'**
  String get cropSpinachD1Remedy;

  /// No description provided for @cropSpinachD2Name.
  ///
  /// In en, this message translates to:
  /// **'Cercospora Leaf Spot'**
  String get cropSpinachD2Name;

  /// No description provided for @cropSpinachD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Small circular light-tan spots with dark margins ruining market leaf quality'**
  String get cropSpinachD2Symptoms;

  /// No description provided for @cropSpinachD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Late afternoon sprinkling keeping tender leaves damp overnight'**
  String get cropSpinachD2Cause;

  /// No description provided for @cropSpinachD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Water strictly in early morning (55–80% band) and spray diluted compost tea or neem'**
  String get cropSpinachD2Remedy;

  /// No description provided for @cropOnionName.
  ///
  /// In en, this message translates to:
  /// **'Onion'**
  String get cropOnionName;

  /// No description provided for @cropOnionBestTime.
  ///
  /// In en, this message translates to:
  /// **'Morning (6:30–9:00 AM)'**
  String get cropOnionBestTime;

  /// No description provided for @cropOnionSeedling.
  ///
  /// In en, this message translates to:
  /// **'Light watering every 2–3 days for shallow fibrous roots'**
  String get cropOnionSeedling;

  /// No description provided for @cropOnionFlowering.
  ///
  /// In en, this message translates to:
  /// **'Steady irrigation every 3 days during vegetative leaf & bulb growth'**
  String get cropOnionFlowering;

  /// No description provided for @cropOnionFruiting.
  ///
  /// In en, this message translates to:
  /// **'Reduce watering as tops fall over (stop 10 days before harvest)'**
  String get cropOnionFruiting;

  /// No description provided for @cropOnionMethod.
  ///
  /// In en, this message translates to:
  /// **'Drip tape or narrow raised-bed micro-sprinkler (early stage)'**
  String get cropOnionMethod;

  /// No description provided for @cropOnionSoil.
  ///
  /// In en, this message translates to:
  /// **'Friable sandy-loam without hardpan; zero waterlogging tolerance'**
  String get cropOnionSoil;

  /// No description provided for @cropOnionMulch.
  ///
  /// In en, this message translates to:
  /// **'Chopped straw keeps shallow roots cool and suppresses weeds'**
  String get cropOnionMulch;

  /// No description provided for @cropOnionNutrients.
  ///
  /// In en, this message translates to:
  /// **'Sulfur-enriched compost + balanced NPK early; stop nitrogen at bulb maturity'**
  String get cropOnionNutrients;

  /// No description provided for @cropOnionD1Name.
  ///
  /// In en, this message translates to:
  /// **'Purple Blotch (Alternaria)'**
  String get cropOnionD1Name;

  /// No description provided for @cropOnionD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Water-soaked sunken lesions on leaves turning purple with yellow halos'**
  String get cropOnionD1Symptoms;

  /// No description provided for @cropOnionD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Persistent dew/overhead watering combined with soggy beds (>75%)'**
  String get cropOnionD1Cause;

  /// No description provided for @cropOnionD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep 45–70% moisture via drip, avoid late evening watering, spray neem or copper fungicide'**
  String get cropOnionD1Remedy;

  /// No description provided for @cropOnionD2Name.
  ///
  /// In en, this message translates to:
  /// **'Basal Bulb Rot'**
  String get cropOnionD2Name;

  /// No description provided for @cropOnionD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Yellowing leaf tips dying back and soft watery rot at bulb base'**
  String get cropOnionD2Symptoms;

  /// No description provided for @cropOnionD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Wet soil late in bulb maturity (>70%) encourages Fusarium rot'**
  String get cropOnionD2Cause;

  /// No description provided for @cropOnionD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Lower stop threshold during bulb curing, improve bed drainage, treat with Trichoderma'**
  String get cropOnionD2Remedy;

  /// No description provided for @cropBananaName.
  ///
  /// In en, this message translates to:
  /// **'Banana'**
  String get cropBananaName;

  /// No description provided for @cropBananaBestTime.
  ///
  /// In en, this message translates to:
  /// **'Morning (6:00–10:00 AM)'**
  String get cropBananaBestTime;

  /// No description provided for @cropBananaSeedling.
  ///
  /// In en, this message translates to:
  /// **'Every 2 days around sucker base during root establishment'**
  String get cropBananaSeedling;

  /// No description provided for @cropBananaFlowering.
  ///
  /// In en, this message translates to:
  /// **'High steady drip daily/alternate-day during shooting'**
  String get cropBananaFlowering;

  /// No description provided for @cropBananaFruiting.
  ///
  /// In en, this message translates to:
  /// **'Regular heavy drip every 1–2 days for full bunch filling'**
  String get cropBananaFruiting;

  /// No description provided for @cropBananaMethod.
  ///
  /// In en, this message translates to:
  /// **'Ring-basin drip irrigation (2 emitters per plant)'**
  String get cropBananaMethod;

  /// No description provided for @cropBananaSoil.
  ///
  /// In en, this message translates to:
  /// **'Deep, rich loamy soil with 1 m drainage depth (zero water stagnation)'**
  String get cropBananaSoil;

  /// No description provided for @cropBananaMulch.
  ///
  /// In en, this message translates to:
  /// **'Thick banana trash & dried leaf mulch preserves high soil moisture'**
  String get cropBananaMulch;

  /// No description provided for @cropBananaNutrients.
  ///
  /// In en, this message translates to:
  /// **'Heavy feeder: FYM + potash (MOP/wood ash) and bio-fertilizer'**
  String get cropBananaNutrients;

  /// No description provided for @cropBananaD1Name.
  ///
  /// In en, this message translates to:
  /// **'Panama Wilt (Fusarium)'**
  String get cropBananaD1Name;

  /// No description provided for @cropBananaD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Oldest lower leaves turn bright yellow from margin inward and snap at petiole'**
  String get cropBananaD1Symptoms;

  /// No description provided for @cropBananaD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Acidic poorly drained basins with stagnant water (>85%)'**
  String get cropBananaD1Cause;

  /// No description provided for @cropBananaD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep 55–80% drip moisture without flooding, apply lime + Trichoderma + Pseudomonas'**
  String get cropBananaD1Remedy;

  /// No description provided for @cropBananaD2Name.
  ///
  /// In en, this message translates to:
  /// **'Sigatoka Leaf Spot'**
  String get cropBananaD2Name;

  /// No description provided for @cropBananaD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Pale yellow streaks on upper leaves turning dark brown/black dead patches'**
  String get cropBananaD2Symptoms;

  /// No description provided for @cropBananaD2Cause.
  ///
  /// In en, this message translates to:
  /// **'High canopy humidity and dense unpruned suckers with wet soil'**
  String get cropBananaD2Cause;

  /// No description provided for @cropBananaD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'De-sucker excess shoots, remove badly spotted leaves, improve basin drainage'**
  String get cropBananaD2Remedy;

  /// No description provided for @cropPapayaName.
  ///
  /// In en, this message translates to:
  /// **'Papaya'**
  String get cropPapayaName;

  /// No description provided for @cropPapayaBestTime.
  ///
  /// In en, this message translates to:
  /// **'Early morning (6:00–8:30 AM)'**
  String get cropPapayaBestTime;

  /// No description provided for @cropPapayaSeedling.
  ///
  /// In en, this message translates to:
  /// **'Light watering every 2–3 days away from main stem'**
  String get cropPapayaSeedling;

  /// No description provided for @cropPapayaFlowering.
  ///
  /// In en, this message translates to:
  /// **'Steady moderate drip every 2–3 days to prevent flower drop'**
  String get cropPapayaFlowering;

  /// No description provided for @cropPapayaFruiting.
  ///
  /// In en, this message translates to:
  /// **'Every 2 days in summer; reduce by half in cool or rainy weather'**
  String get cropPapayaFruiting;

  /// No description provided for @cropPapayaMethod.
  ///
  /// In en, this message translates to:
  /// **'Double-ring drip placed 30–45 cm away from trunk collar'**
  String get cropPapayaMethod;

  /// No description provided for @cropPapayaSoil.
  ///
  /// In en, this message translates to:
  /// **'Very well-drained sandy-loam; even 24h waterlogging can kill roots'**
  String get cropPapayaSoil;

  /// No description provided for @cropPapayaMulch.
  ///
  /// In en, this message translates to:
  /// **'Ring mulch 15 cm outside trunk (never pile wet mulch against bark)'**
  String get cropPapayaMulch;

  /// No description provided for @cropPapayaNutrients.
  ///
  /// In en, this message translates to:
  /// **'Compost + boron/zinc micronutrients + potash for sweet fruit set'**
  String get cropPapayaNutrients;

  /// No description provided for @cropPapayaD1Name.
  ///
  /// In en, this message translates to:
  /// **'Collar & Root Rot (Pythium)'**
  String get cropPapayaD1Name;

  /// No description provided for @cropPapayaD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Water-soaked spongy bark rot at soil line, yellowing leaves, and trunk toppling'**
  String get cropPapayaD1Symptoms;

  /// No description provided for @cropPapayaD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Water pooling around stem collar (>72% moisture) during flood irrigation'**
  String get cropPapayaD1Cause;

  /// No description provided for @cropPapayaD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep strict 45–70% drip band 30 cm off trunk, mound soil for runoff, drench Bordeaux/Trichoderma'**
  String get cropPapayaD1Remedy;

  /// No description provided for @cropPapayaD2Name.
  ///
  /// In en, this message translates to:
  /// **'Powdery Mildew'**
  String get cropPapayaD2Name;

  /// No description provided for @cropPapayaD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'White powdery patches on leaf undersides causing premature leaf drop'**
  String get cropPapayaD2Symptoms;

  /// No description provided for @cropPapayaD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Humid microclimate under dense canopy with frequent overhead misting'**
  String get cropPapayaD2Cause;

  /// No description provided for @cropPapayaD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Water roots only, prune dying lower petioles, spray wettable sulfur (2 g/L) or neem oil'**
  String get cropPapayaD2Remedy;

  /// No description provided for @settingsCropPresetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Crop Presets'**
  String get settingsCropPresetsTitle;

  /// No description provided for @settingsCropPresetsSub.
  ///
  /// In en, this message translates to:
  /// **'Tap an irrigated crop to set ideal start and stop watering levels.'**
  String get settingsCropPresetsSub;

  /// No description provided for @settingsIrrigationTitle.
  ///
  /// In en, this message translates to:
  /// **'Automatic Watering Levels'**
  String get settingsIrrigationTitle;

  /// No description provided for @settingsIrrigationSub.
  ///
  /// In en, this message translates to:
  /// **'Set when the field pump turns ON and turns OFF.'**
  String get settingsIrrigationSub;

  /// No description provided for @soilStartLabel.
  ///
  /// In en, this message translates to:
  /// **'Start Watering Below'**
  String get soilStartLabel;

  /// No description provided for @soilStopLabel.
  ///
  /// In en, this message translates to:
  /// **'Stop Watering At'**
  String get soilStopLabel;

  /// No description provided for @settingsTankTitle.
  ///
  /// In en, this message translates to:
  /// **'Water Tank Refill Levels'**
  String get settingsTankTitle;

  /// No description provided for @settingsTankSub.
  ///
  /// In en, this message translates to:
  /// **'Controls when the tank refill pump turns ON and stops.'**
  String get settingsTankSub;

  /// No description provided for @tankLowLabel.
  ///
  /// In en, this message translates to:
  /// **'Start Refill Below'**
  String get tankLowLabel;

  /// No description provided for @tankFullLabel.
  ///
  /// In en, this message translates to:
  /// **'Stop Refill At'**
  String get tankFullLabel;

  /// No description provided for @safetyFloorNote.
  ///
  /// In en, this message translates to:
  /// **'Safety rule: Tank raw <= 100 always locks out irrigation pump.'**
  String get safetyFloorNote;

  /// No description provided for @settingsCalibrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Sensor Calibration (Raw Values)'**
  String get settingsCalibrationTitle;

  /// No description provided for @settingsCalibrationSub.
  ///
  /// In en, this message translates to:
  /// **'Advanced setup: adjust raw sensor numbers only when replacing your soil probe.'**
  String get settingsCalibrationSub;

  /// No description provided for @dryRawLabel.
  ///
  /// In en, this message translates to:
  /// **'Dry Air Reading (0%)'**
  String get dryRawLabel;

  /// No description provided for @wetRawLabel.
  ///
  /// In en, this message translates to:
  /// **'Submerged in Water (100%)'**
  String get wetRawLabel;

  /// No description provided for @liveCalPreview.
  ///
  /// In en, this message translates to:
  /// **'Current sensor raw {raw} = {pct}% with these numbers'**
  String liveCalPreview(int raw, int pct);

  /// No description provided for @serialPayloadPreview.
  ///
  /// In en, this message translates to:
  /// **'COMMAND SENT TO DEVICE'**
  String get serialPayloadPreview;

  /// No description provided for @resetDefaultsBtn.
  ///
  /// In en, this message translates to:
  /// **'Reset Defaults'**
  String get resetDefaultsBtn;

  /// No description provided for @saveAndSyncBtn.
  ///
  /// In en, this message translates to:
  /// **'Save & Send to Device'**
  String get saveAndSyncBtn;

  /// No description provided for @saveAndSyncUnsavedBtn.
  ///
  /// In en, this message translates to:
  /// **'Save & Send to Device *'**
  String get saveAndSyncUnsavedBtn;

  /// No description provided for @savedLocallyNote.
  ///
  /// In en, this message translates to:
  /// **'Saved on phone. Connect your device to send settings.'**
  String get savedLocallyNote;

  /// No description provided for @syncedSuccessNote.
  ///
  /// In en, this message translates to:
  /// **'Settings saved and sent to your greenhouse device!'**
  String get syncedSuccessNote;

  /// No description provided for @defaultsRestoredNote.
  ///
  /// In en, this message translates to:
  /// **'Default numbers restored. Tap \"Save & Send to Device\" to apply.'**
  String get defaultsRestoredNote;

  /// No description provided for @errSoilStartRange.
  ///
  /// In en, this message translates to:
  /// **'Start Watering % must be between 5% and 90%.'**
  String get errSoilStartRange;

  /// No description provided for @errSoilStopRange.
  ///
  /// In en, this message translates to:
  /// **'Stop Watering % must be between 10% and 98%.'**
  String get errSoilStopRange;

  /// No description provided for @errSoilHysteresis.
  ///
  /// In en, this message translates to:
  /// **'Stop Watering % must be at least 5% higher than Start %.'**
  String get errSoilHysteresis;

  /// No description provided for @errDryRawRange.
  ///
  /// In en, this message translates to:
  /// **'Dry Raw value must be between 100 and 1023.'**
  String get errDryRawRange;

  /// No description provided for @errWetRawRange.
  ///
  /// In en, this message translates to:
  /// **'Wet Raw value must be between 0 and 900.'**
  String get errWetRawRange;

  /// No description provided for @errCalSpan.
  ///
  /// In en, this message translates to:
  /// **'Dry Raw and Wet Raw must differ by at least 50.'**
  String get errCalSpan;

  /// No description provided for @errTankLowRange.
  ///
  /// In en, this message translates to:
  /// **'Tank Low Limit must stay above 100 (101–850).'**
  String get errTankLowRange;

  /// No description provided for @errTankFullGap.
  ///
  /// In en, this message translates to:
  /// **'Tank Full Limit must exceed Tank Low Limit by at least 40.'**
  String get errTankFullGap;

  /// No description provided for @activityTabLabel.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get activityTabLabel;

  /// No description provided for @checklistTabLabel.
  ///
  /// In en, this message translates to:
  /// **'Hardware Checklist'**
  String get checklistTabLabel;

  /// No description provided for @clearBtn.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearBtn;

  /// No description provided for @noActivityYet.
  ///
  /// In en, this message translates to:
  /// **'No pump events recorded yet.'**
  String get noActivityYet;

  /// No description provided for @waitingSerialFrames.
  ///
  /// In en, this message translates to:
  /// **'Waiting for 9600-baud serial messages...'**
  String get waitingSerialFrames;

  /// No description provided for @sendSerialHint.
  ///
  /// In en, this message translates to:
  /// **'Type command (e.g. MODE:MANUAL)'**
  String get sendSerialHint;

  /// No description provided for @txBtn.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get txBtn;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterRx.
  ///
  /// In en, this message translates to:
  /// **'Incoming'**
  String get filterRx;

  /// No description provided for @filterTx.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get filterTx;

  /// No description provided for @liveScroll.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get liveScroll;

  /// No description provided for @pausedScroll.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get pausedScroll;

  /// No description provided for @serialMonitorTitle.
  ///
  /// In en, this message translates to:
  /// **'Raw Serial Monitor (Technical Debug)'**
  String get serialMonitorTitle;

  /// No description provided for @checklistHeader.
  ///
  /// In en, this message translates to:
  /// **'Hardware & Safety Verification Checklist'**
  String get checklistHeader;

  /// No description provided for @checklistSub.
  ///
  /// In en, this message translates to:
  /// **'Check each protection item before powering your pumps so the Uno and ESP32 stay safe.'**
  String get checklistSub;

  /// No description provided for @checklistProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} safety checks verified'**
  String checklistProgress(int done, int total);

  /// No description provided for @wiringDiagramTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Pin & Power Summary'**
  String get wiringDiagramTitle;

  /// No description provided for @wiringUnoToEsp.
  ///
  /// In en, this message translates to:
  /// **'Uno D11 (TX, 5V) -> 1kΩ -> ESP32 GPIO16 (RX2) -> 2kΩ -> GND | Uno D10 <- ESP32 GPIO17'**
  String get wiringUnoToEsp;

  /// No description provided for @wiringRelays.
  ///
  /// In en, this message translates to:
  /// **'Relay 1 (Irrigation): Uno D7 (Active-LOW) | Relay 2 (Refill): Uno D8 (Active-LOW)'**
  String get wiringRelays;

  /// No description provided for @wiringSensors.
  ///
  /// In en, this message translates to:
  /// **'Soil Sensor: A0 | Tank Sensor: A1 | OLED (0x3C): A4 (SDA), A5 (SCL) | Buttons: D2, D3'**
  String get wiringSensors;

  /// No description provided for @chkLevelShifterTitle.
  ///
  /// In en, this message translates to:
  /// **'1kΩ + 2kΩ Voltage Divider on Uno TX -> ESP32 RX2'**
  String get chkLevelShifterTitle;

  /// No description provided for @chkLevelShifterDesc.
  ///
  /// In en, this message translates to:
  /// **'Steps Uno 5V TX (D11) down to 3.3V before ESP32 GPIO16 so the ESP32 UART pin is never damaged.'**
  String get chkLevelShifterDesc;

  /// No description provided for @chkFlybackTitle.
  ///
  /// In en, this message translates to:
  /// **'1N4007 Flyback Diodes & Pump Capacitors'**
  String get chkFlybackTitle;

  /// No description provided for @chkFlybackDesc.
  ///
  /// In en, this message translates to:
  /// **'Place a 1N4007 diode (stripe to +) plus 100–470µF electrolytic & 0.1µF ceramic capacitors across each DC pump to stop voltage spikes from resetting the Uno or freezing the OLED.'**
  String get chkFlybackDesc;

  /// No description provided for @chkExternalPowerTitle.
  ///
  /// In en, this message translates to:
  /// **'Dedicated Pump Supply & Relay JD-VCC Isolation'**
  String get chkExternalPowerTitle;

  /// No description provided for @chkExternalPowerDesc.
  ///
  /// In en, this message translates to:
  /// **'Power pumps and relay coils from a separate 5V–12V supply (never Uno 5V pin), remove JD-VCC jumper for isolation, and tie GND cleanly.'**
  String get chkExternalPowerDesc;

  /// No description provided for @chkWaterproofTitle.
  ///
  /// In en, this message translates to:
  /// **'Waterproof Sensor Electronics & Probe Tips'**
  String get chkWaterproofTitle;

  /// No description provided for @chkWaterproofDesc.
  ///
  /// In en, this message translates to:
  /// **'Seal the exposed top circuit board of the capacitive soil sensor (A0) with heat-shrink or conformal coating against greenhouse moisture.'**
  String get chkWaterproofDesc;

  /// No description provided for @chkManualButtonsTitle.
  ///
  /// In en, this message translates to:
  /// **'Physical Field Override Buttons (D2 & D3) Verified'**
  String get chkManualButtonsTitle;

  /// No description provided for @chkManualButtonsDesc.
  ///
  /// In en, this message translates to:
  /// **'Optional tactile buttons wired to D2 (Pump 1 toggle) and D3 (short: Pump 2, hold 1.5s: AUTO) with GND allow manual farm control even without your phone.'**
  String get chkManualButtonsDesc;

  /// No description provided for @actInitialized.
  ///
  /// In en, this message translates to:
  /// **'App ready. Connect Bluetooth or Wi-Fi, or enable Demo Mode.'**
  String get actInitialized;

  /// No description provided for @actDemoStarted.
  ///
  /// In en, this message translates to:
  /// **'Demo Mode started (simulated farm hardware).'**
  String get actDemoStarted;

  /// No description provided for @actDemoStopped.
  ///
  /// In en, this message translates to:
  /// **'Demo Mode stopped.'**
  String get actDemoStopped;

  /// No description provided for @actConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected to {name} ({baud} baud).'**
  String actConnected(String name, int baud);

  /// No description provided for @actConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting to {name}...'**
  String actConnecting(String name);

  /// No description provided for @actDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Disconnected from controller.'**
  String get actDisconnected;

  /// No description provided for @actPump1On.
  ///
  /// In en, this message translates to:
  /// **'Field Irrigation Pump turned ON (Soil: {soilPct}%)'**
  String actPump1On(int soilPct);

  /// No description provided for @actPump1Off.
  ///
  /// In en, this message translates to:
  /// **'Field Irrigation Pump turned OFF (Soil: {soilPct}%)'**
  String actPump1Off(int soilPct);

  /// No description provided for @actPump2On.
  ///
  /// In en, this message translates to:
  /// **'Tank Refill Pump turned ON (Tank Raw: {tankRaw})'**
  String actPump2On(int tankRaw);

  /// No description provided for @actPump2Off.
  ///
  /// In en, this message translates to:
  /// **'Tank Refill Pump turned OFF (Tank Raw: {tankRaw})'**
  String actPump2Off(int tankRaw);

  /// No description provided for @actDryRunLocked.
  ///
  /// In en, this message translates to:
  /// **'SAFETY LOCK: Water tank EMPTY (Raw: {tankRaw}) — Irrigation pump stopped.'**
  String actDryRunLocked(int tankRaw);

  /// No description provided for @actDryRunCleared.
  ///
  /// In en, this message translates to:
  /// **'Water tank refilled (Raw: {tankRaw}) — Dry-run lock cleared.'**
  String actDryRunCleared(int tankRaw);

  /// No description provided for @actModeChanged.
  ///
  /// In en, this message translates to:
  /// **'Control mode switched to {mode}.'**
  String actModeChanged(String mode);

  /// No description provided for @actThresholdsSynced.
  ///
  /// In en, this message translates to:
  /// **'Synced watering limits (Soil {start}%–{stop}%, Tank {low}–{full}).'**
  String actThresholdsSynced(int start, int stop, int low, int full);

  /// No description provided for @actThresholdsSavedLocal.
  ///
  /// In en, this message translates to:
  /// **'Saved watering limits on phone (connect device to sync).'**
  String get actThresholdsSavedLocal;

  /// No description provided for @actBlockedPump1.
  ///
  /// In en, this message translates to:
  /// **'Blocked irrigation start: Water tank is EMPTY (<= 100).'**
  String get actBlockedPump1;

  /// No description provided for @actAckCfg.
  ///
  /// In en, this message translates to:
  /// **'Device confirmed: Watering thresholds saved to memory.'**
  String get actAckCfg;

  /// No description provided for @actAckCal.
  ///
  /// In en, this message translates to:
  /// **'Device confirmed: Sensor calibration saved to memory.'**
  String get actAckCal;

  /// No description provided for @actAckMode.
  ///
  /// In en, this message translates to:
  /// **'Device confirmed: Switched to {mode} mode.'**
  String actAckMode(String mode);

  /// No description provided for @actAckPump.
  ///
  /// In en, this message translates to:
  /// **'Device confirmed: {detail}'**
  String actAckPump(String detail);

  /// No description provided for @actControllerErr.
  ///
  /// In en, this message translates to:
  /// **'Device warning: {code}'**
  String actControllerErr(String code);

  /// No description provided for @actStaleCleared.
  ///
  /// In en, this message translates to:
  /// **'No live reading for over 4 seconds — cleared old numbers.'**
  String get actStaleCleared;

  /// No description provided for @actScenarioApplied.
  ///
  /// In en, this message translates to:
  /// **'Test scenario applied: {label}'**
  String actScenarioApplied(String label);

  /// No description provided for @detailBotanicalTitle.
  ///
  /// In en, this message translates to:
  /// **'Botanical & Soil Taxonomy'**
  String get detailBotanicalTitle;

  /// No description provided for @detailScientificLabel.
  ///
  /// In en, this message translates to:
  /// **'Scientific Name'**
  String get detailScientificLabel;

  /// No description provided for @detailFamilyLabel.
  ///
  /// In en, this message translates to:
  /// **'Botanical Family'**
  String get detailFamilyLabel;

  /// No description provided for @detailLifeCycleLabel.
  ///
  /// In en, this message translates to:
  /// **'Life Cycle'**
  String get detailLifeCycleLabel;

  /// No description provided for @detailHarvestLabel.
  ///
  /// In en, this message translates to:
  /// **'Harvest Cycle'**
  String get detailHarvestLabel;

  /// No description provided for @lifeCycleAnnual.
  ///
  /// In en, this message translates to:
  /// **'Annual'**
  String get lifeCycleAnnual;

  /// No description provided for @lifeCycleBiennial.
  ///
  /// In en, this message translates to:
  /// **'Biennial Crop'**
  String get lifeCycleBiennial;

  /// No description provided for @lifeCyclePerennial.
  ///
  /// In en, this message translates to:
  /// **'Perennial'**
  String get lifeCyclePerennial;

  /// No description provided for @harvestDaysFormat.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String harvestDaysFormat(String days);

  /// No description provided for @detailEnvSoilTitle.
  ///
  /// In en, this message translates to:
  /// **'Environment & Soil Probe Guide'**
  String get detailEnvSoilTitle;

  /// No description provided for @detailMoistureTargetMetric.
  ///
  /// In en, this message translates to:
  /// **'Soil Moisture'**
  String get detailMoistureTargetMetric;

  /// No description provided for @detailProbeDepthMetric.
  ///
  /// In en, this message translates to:
  /// **'Probe Depth'**
  String get detailProbeDepthMetric;

  /// No description provided for @detailTempRangeMetric.
  ///
  /// In en, this message translates to:
  /// **'Optimal Temp'**
  String get detailTempRangeMetric;

  /// No description provided for @detailAirHumidityMetric.
  ///
  /// In en, this message translates to:
  /// **'Air Humidity'**
  String get detailAirHumidityMetric;

  /// No description provided for @detailIdealPhMetric.
  ///
  /// In en, this message translates to:
  /// **'Ideal Soil pH'**
  String get detailIdealPhMetric;

  /// No description provided for @detailTextureSalinityMetric.
  ///
  /// In en, this message translates to:
  /// **'Soil & Salinity'**
  String get detailTextureSalinityMetric;

  /// No description provided for @detailSunlightMetric.
  ///
  /// In en, this message translates to:
  /// **'Daily Sunlight'**
  String get detailSunlightMetric;

  /// No description provided for @sunlightHoursFormat.
  ///
  /// In en, this message translates to:
  /// **'{hours} hrs/day'**
  String sunlightHoursFormat(String hours);

  /// No description provided for @salinityLow.
  ///
  /// In en, this message translates to:
  /// **'Low Salt Tol.'**
  String get salinityLow;

  /// No description provided for @salinityModerate.
  ///
  /// In en, this message translates to:
  /// **'Mod. Salt Tol.'**
  String get salinityModerate;

  /// No description provided for @salinityHigh.
  ///
  /// In en, this message translates to:
  /// **'High Salt Tol.'**
  String get salinityHigh;

  /// No description provided for @detailFaoScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'FAO-56 Stage Irrigation Table'**
  String get detailFaoScheduleTitle;

  /// No description provided for @detailSeasonalWaterLabel.
  ///
  /// In en, this message translates to:
  /// **'Seasonal Water'**
  String get detailSeasonalWaterLabel;

  /// No description provided for @detailDepletionFactorLabel.
  ///
  /// In en, this message translates to:
  /// **'Depletion Trigger (p)'**
  String get detailDepletionFactorLabel;

  /// No description provided for @depletionTriggerValue.
  ///
  /// In en, this message translates to:
  /// **'{pct}% TAW limit'**
  String depletionTriggerValue(int pct);

  /// No description provided for @stageInitialTitle.
  ///
  /// In en, this message translates to:
  /// **'Initial / Establishment'**
  String get stageInitialTitle;

  /// No description provided for @stageMidTitle.
  ///
  /// In en, this message translates to:
  /// **'Mid-Season (Flowering & Fruit)'**
  String get stageMidTitle;

  /// No description provided for @stageLateTitle.
  ///
  /// In en, this message translates to:
  /// **'Late / Ripening'**
  String get stageLateTitle;

  /// No description provided for @kcFactorLabel.
  ///
  /// In en, this message translates to:
  /// **'Kc'**
  String get kcFactorLabel;

  /// No description provided for @stageTargetMoistureLabel.
  ///
  /// In en, this message translates to:
  /// **'Target Moisture'**
  String get stageTargetMoistureLabel;

  /// No description provided for @riskOverWatering.
  ///
  /// In en, this message translates to:
  /// **'Over-Watering Risk'**
  String get riskOverWatering;

  /// No description provided for @riskIrregularMoisture.
  ///
  /// In en, this message translates to:
  /// **'Irregular Moisture'**
  String get riskIrregularMoisture;

  /// No description provided for @riskFungalBacterial.
  ///
  /// In en, this message translates to:
  /// **'Fungal / Bacterial'**
  String get riskFungalBacterial;

  /// No description provided for @cropTomatoTexture.
  ///
  /// In en, this message translates to:
  /// **'Well-Drained Loam'**
  String get cropTomatoTexture;

  /// No description provided for @cropChiliTexture.
  ///
  /// In en, this message translates to:
  /// **'Sandy Loam'**
  String get cropChiliTexture;

  /// No description provided for @cropOkraTexture.
  ///
  /// In en, this message translates to:
  /// **'Deep Loamy Soil'**
  String get cropOkraTexture;

  /// No description provided for @cropBrinjalTexture.
  ///
  /// In en, this message translates to:
  /// **'Fertile Silt Loam'**
  String get cropBrinjalTexture;

  /// No description provided for @cropCucumberTexture.
  ///
  /// In en, this message translates to:
  /// **'Rich Organic Loam'**
  String get cropCucumberTexture;

  /// No description provided for @cropSpinachTexture.
  ///
  /// In en, this message translates to:
  /// **'Moist Fertile Loam'**
  String get cropSpinachTexture;

  /// No description provided for @cropOnionTexture.
  ///
  /// In en, this message translates to:
  /// **'Friable Sandy Loam'**
  String get cropOnionTexture;

  /// No description provided for @cropBananaTexture.
  ///
  /// In en, this message translates to:
  /// **'Deep Alluvial Loam'**
  String get cropBananaTexture;

  /// No description provided for @cropPapayaTexture.
  ///
  /// In en, this message translates to:
  /// **'Drained Red Loam'**
  String get cropPapayaTexture;

  /// No description provided for @cropTomatoD3Name.
  ///
  /// In en, this message translates to:
  /// **'Fusarium Wilt'**
  String get cropTomatoD3Name;

  /// No description provided for @cropTomatoD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Lower leaves yellow on one side first, brown stem sap vessels, midday wilt'**
  String get cropTomatoD3Symptoms;

  /// No description provided for @cropTomatoD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Warm waterlogged root zone (>80% moisture) lets soil fungus enter roots'**
  String get cropTomatoD3Cause;

  /// No description provided for @cropTomatoD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep steady 45–75% drip moisture, avoid ponding, drench Trichoderma viride'**
  String get cropTomatoD3Remedy;

  /// No description provided for @cropChiliD3Name.
  ///
  /// In en, this message translates to:
  /// **'Anthracnose (Fruit Dieback)'**
  String get cropChiliD3Name;

  /// No description provided for @cropChiliD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Sunken dark concentric rings on green or ripening red chili pods'**
  String get cropChiliD3Symptoms;

  /// No description provided for @cropChiliD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Overhead sprinkler splash in humid canopy spreading spores across fruits'**
  String get cropChiliD3Cause;

  /// No description provided for @cropChiliD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Water at root zone only in morning, remove rotted pods, spray neem or copper'**
  String get cropChiliD3Remedy;

  /// No description provided for @cropOkraD3Name.
  ///
  /// In en, this message translates to:
  /// **'Root-Knot & Basal Rot'**
  String get cropOkraD3Name;

  /// No description provided for @cropOkraD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Patchy stunted yellow plants with swollen root knots dying rapidly after watering'**
  String get cropOkraD3Symptoms;

  /// No description provided for @cropOkraD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Persistently soaked root zone (>80%) damages root tips and feeds soil pathogens'**
  String get cropOkraD3Cause;

  /// No description provided for @cropOkraD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Raise beds for runoff, maintain 45–75% cycle, mix neem cake and bio-agent'**
  String get cropOkraD3Remedy;

  /// No description provided for @cropBrinjalD3Name.
  ///
  /// In en, this message translates to:
  /// **'Blossom Drop & Little Leaf'**
  String get cropBrinjalD3Name;

  /// No description provided for @cropBrinjalD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Buds and flowers drop early or cluster into tiny pale stunted shoots'**
  String get cropBrinjalD3Symptoms;

  /// No description provided for @cropBrinjalD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Erratic dry-to-flood irrigation shocks during hot flowering periods'**
  String get cropBrinjalD3Cause;

  /// No description provided for @cropBrinjalD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep uniform 45–75% drip schedule, apply straw mulch, remove infected shoots'**
  String get cropBrinjalD3Remedy;

  /// No description provided for @cropCucumberD3Name.
  ///
  /// In en, this message translates to:
  /// **'Bitter Fruit & Blossom Abort'**
  String get cropCucumberD3Name;

  /// No description provided for @cropCucumberD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Dark bitter tips on cucumbers or yellowing baby fruits shriveling mid-vine'**
  String get cropCucumberD3Symptoms;

  /// No description provided for @cropCucumberD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Moisture depletion beyond FAO p=50% threshold during rapid fruit swell'**
  String get cropCucumberD3Cause;

  /// No description provided for @cropCucumberD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep moisture strictly in 55–80% band with morning drip and steady calcium/potash'**
  String get cropCucumberD3Remedy;

  /// No description provided for @cropSpinachD3Name.
  ///
  /// In en, this message translates to:
  /// **'Early Bolting & Tip Burn'**
  String get cropSpinachD3Name;

  /// No description provided for @cropSpinachD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Plants shoot seed stalks early and crisp brown burn appears along leaf edges'**
  String get cropSpinachD3Symptoms;

  /// No description provided for @cropSpinachD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Shallow feeder roots (20–35 cm) drying out past FAO p=20% limit in midday heat'**
  String get cropSpinachD3Cause;

  /// No description provided for @cropSpinachD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep top 25 cm cool in 60–85% range with frequent light morning irrigations'**
  String get cropSpinachD3Remedy;

  /// No description provided for @cropOnionD3Name.
  ///
  /// In en, this message translates to:
  /// **'Bulb Splitting & Tip Dieback'**
  String get cropOnionD3Name;

  /// No description provided for @cropOnionD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Split double bulbs, dry burnt leaf tips, and uneven neck thickness'**
  String get cropOnionD3Symptoms;

  /// No description provided for @cropOnionD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Sudden heavy irrigation after letting dry shallow bulbs stress past 30% p-limit'**
  String get cropOnionD3Cause;

  /// No description provided for @cropOnionD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Irrigate steadily every 2–3 days at 40–65%, then taper gently 15 days pre-harvest'**
  String get cropOnionD3Remedy;

  /// No description provided for @cropBananaD3Name.
  ///
  /// In en, this message translates to:
  /// **'Choke-Throat & Bunch Stress'**
  String get cropBananaD3Name;

  /// No description provided for @cropBananaD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Bunch emerges jammed inside pseudostem or fingers remain short and thin'**
  String get cropBananaD3Symptoms;

  /// No description provided for @cropBananaD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Root-zone moisture deficit (>35% TAW depletion) during shooting stage'**
  String get cropBananaD3Cause;

  /// No description provided for @cropBananaD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Hold steady 60–85% basin moisture with drip + thick trash mulch year-round'**
  String get cropBananaD3Remedy;

  /// No description provided for @cropPapayaD3Name.
  ///
  /// In en, this message translates to:
  /// **'Waterlog Chlorosis & Flower Drop'**
  String get cropPapayaD3Name;

  /// No description provided for @cropPapayaD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Entire crown turns pale yellow and female flowers drop within days of heavy rain/irrigation'**
  String get cropPapayaD3Symptoms;

  /// No description provided for @cropPapayaD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Papaya roots lack oxygen quickly in wet soil (>72%), halting nutrient uptake'**
  String get cropPapayaD3Cause;

  /// No description provided for @cropPapayaD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Maintain 45–70% ring-drip outside trunk zone on mounded beds with drainage trenches'**
  String get cropPapayaD3Remedy;

  /// No description provided for @cloudConnectChipTitle.
  ///
  /// In en, this message translates to:
  /// **'Cloud'**
  String get cloudConnectChipTitle;

  /// No description provided for @cloudConnectChipSub.
  ///
  /// In en, this message translates to:
  /// **'Internet / MQTT'**
  String get cloudConnectChipSub;

  /// No description provided for @wifiLocalSub.
  ///
  /// In en, this message translates to:
  /// **'Local LAN / AP'**
  String get wifiLocalSub;

  /// No description provided for @connectedViaCloud.
  ///
  /// In en, this message translates to:
  /// **'Connected via Cloud • {deviceId}'**
  String connectedViaCloud(String deviceId);

  /// No description provided for @cloudDeviceOnlineBadge.
  ///
  /// In en, this message translates to:
  /// **'Controller Online'**
  String get cloudDeviceOnlineBadge;

  /// No description provided for @cloudDeviceOfflineBadge.
  ///
  /// In en, this message translates to:
  /// **'Controller Offline (LWT)'**
  String get cloudDeviceOfflineBadge;

  /// No description provided for @cloudSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect via Cloud Internet (MQTT)'**
  String get cloudSheetTitle;

  /// No description provided for @cloudSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Control pumps and monitor soil from anywhere over 4G/5G or home Wi-Fi.'**
  String get cloudSheetSubtitle;

  /// No description provided for @mqttBrokerLabel.
  ///
  /// In en, this message translates to:
  /// **'MQTT Broker Host'**
  String get mqttBrokerLabel;

  /// No description provided for @mqttDeviceIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Controller Device ID'**
  String get mqttDeviceIdLabel;

  /// No description provided for @mqttUseTlsLabel.
  ///
  /// In en, this message translates to:
  /// **'Use TLS Security (Port 8883)'**
  String get mqttUseTlsLabel;

  /// No description provided for @mqttUserLabel.
  ///
  /// In en, this message translates to:
  /// **'Username (optional)'**
  String get mqttUserLabel;

  /// No description provided for @mqttPassLabel.
  ///
  /// In en, this message translates to:
  /// **'Password (optional)'**
  String get mqttPassLabel;

  /// No description provided for @connectCloudBtn.
  ///
  /// In en, this message translates to:
  /// **'Connect Cloud MQTT'**
  String get connectCloudBtn;

  /// No description provided for @invalidMqttConfig.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid MQTT broker host, port, and device ID.'**
  String get invalidMqttConfig;

  /// No description provided for @espProvisionTitle.
  ///
  /// In en, this message translates to:
  /// **'Configure ESP32 Router & Cloud'**
  String get espProvisionTitle;

  /// No description provided for @espProvisionSub.
  ///
  /// In en, this message translates to:
  /// **'Push farm router Wi-Fi + MQTT broker details over BLE or Local Wi-Fi into ESP32 NVS memory.'**
  String get espProvisionSub;

  /// No description provided for @routerSsidLabel.
  ///
  /// In en, this message translates to:
  /// **'Farm Wi-Fi Router Name (SSID)'**
  String get routerSsidLabel;

  /// No description provided for @routerPassLabel.
  ///
  /// In en, this message translates to:
  /// **'Router Password'**
  String get routerPassLabel;

  /// No description provided for @sendToEsp32Btn.
  ///
  /// In en, this message translates to:
  /// **'Save to ESP32 Memory'**
  String get sendToEsp32Btn;

  /// No description provided for @provisionRequiresLocal.
  ///
  /// In en, this message translates to:
  /// **'Connect via Bluetooth or Local Wi-Fi first to push router settings to ESP32.'**
  String get provisionRequiresLocal;

  /// No description provided for @invalidProvisionInput.
  ///
  /// In en, this message translates to:
  /// **'Enter Wi-Fi SSID, MQTT broker host, and device ID.'**
  String get invalidProvisionInput;

  /// No description provided for @wifiSavedFeedback.
  ///
  /// In en, this message translates to:
  /// **'Sent Wi-Fi & Cloud config to ESP32 bridge!'**
  String get wifiSavedFeedback;

  /// No description provided for @weatherCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Farm Weather & FAO ET₀'**
  String get weatherCardTitle;

  /// No description provided for @weatherOfflineHint.
  ///
  /// In en, this message translates to:
  /// **'Connect internet for live temperature, rain probability, and FAO-56 ET₀.'**
  String get weatherOfflineHint;

  /// No description provided for @weatherRefreshBtn.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get weatherRefreshBtn;

  /// No description provided for @weatherEt0Label.
  ///
  /// In en, this message translates to:
  /// **'Today ET₀'**
  String get weatherEt0Label;

  /// No description provided for @weatherRain12hLabel.
  ///
  /// In en, this message translates to:
  /// **'12h Rain Risk'**
  String get weatherRain12hLabel;

  /// No description provided for @rainSkipBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Rain Forecast — Skip Manual Watering'**
  String get rainSkipBannerTitle;

  /// No description provided for @rainSkipBannerBody.
  ///
  /// In en, this message translates to:
  /// **'{prob}% rain chance ({mm} mm expected in 12h). Pause manual watering to save water and prevent root rot.'**
  String rainSkipBannerBody(int prob, String mm);

  /// No description provided for @farmLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Farm Weather Location'**
  String get farmLocationTitle;

  /// No description provided for @changeLocationBtn.
  ///
  /// In en, this message translates to:
  /// **'Change Location'**
  String get changeLocationBtn;

  /// No description provided for @locationLatLabel.
  ///
  /// In en, this message translates to:
  /// **'Latitude'**
  String get locationLatLabel;

  /// No description provided for @locationLonLabel.
  ///
  /// In en, this message translates to:
  /// **'Longitude'**
  String get locationLonLabel;

  /// No description provided for @locationNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Farm / Village Name'**
  String get locationNameLabel;

  /// No description provided for @saveLocationBtn.
  ///
  /// In en, this message translates to:
  /// **'Save Location'**
  String get saveLocationBtn;

  /// No description provided for @historyChartsTitle.
  ///
  /// In en, this message translates to:
  /// **'Soil & Tank Trend History'**
  String get historyChartsTitle;

  /// No description provided for @historyWindow24h.
  ///
  /// In en, this message translates to:
  /// **'24 Hours'**
  String get historyWindow24h;

  /// No description provided for @historyWindow7d.
  ///
  /// In en, this message translates to:
  /// **'7 Days'**
  String get historyWindow7d;

  /// No description provided for @historySoilSeries.
  ///
  /// In en, this message translates to:
  /// **'Soil Moisture %'**
  String get historySoilSeries;

  /// No description provided for @historyTankSeries.
  ///
  /// In en, this message translates to:
  /// **'Tank Level %'**
  String get historyTankSeries;

  /// No description provided for @historyEmptyMsg.
  ///
  /// In en, this message translates to:
  /// **'No trend points recorded yet — live readings save automatically.'**
  String get historyEmptyMsg;

  /// No description provided for @historySamplesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} readings'**
  String historySamplesCount(int count);

  /// No description provided for @stageDevTitle.
  ///
  /// In en, this message translates to:
  /// **'Crop Development'**
  String get stageDevTitle;

  /// No description provided for @cropwatParamsTitle.
  ///
  /// In en, this message translates to:
  /// **'FAO CROPWAT Irrigation Parameters'**
  String get cropwatParamsTitle;

  /// No description provided for @cropwatDaysSuffix.
  ///
  /// In en, this message translates to:
  /// **'{days} d'**
  String cropwatDaysSuffix(int days);

  /// No description provided for @cropwatDailyEtcLabel.
  ///
  /// In en, this message translates to:
  /// **'ETc / day'**
  String get cropwatDailyEtcLabel;

  /// No description provided for @cropwatTawLabel.
  ///
  /// In en, this message translates to:
  /// **'TAW (mm/m)'**
  String get cropwatTawLabel;

  /// No description provided for @cropwatRawLabel.
  ///
  /// In en, this message translates to:
  /// **'RAW (mm)'**
  String get cropwatRawLabel;

  /// No description provided for @cropwatKyLabel.
  ///
  /// In en, this message translates to:
  /// **'Yield Factor (Ky)'**
  String get cropwatKyLabel;

  /// No description provided for @cropwatMaxRootLabel.
  ///
  /// In en, this message translates to:
  /// **'Max Root Zr'**
  String get cropwatMaxRootLabel;

  /// No description provided for @cropwatEffLabel.
  ///
  /// In en, this message translates to:
  /// **'Method Eff.'**
  String get cropwatEffLabel;

  /// No description provided for @calcTitle.
  ///
  /// In en, this message translates to:
  /// **'Field Water & Pump Runtime Calculator'**
  String get calcTitle;

  /// No description provided for @calcPlotAreaLabel.
  ///
  /// In en, this message translates to:
  /// **'Plot Area (m²)'**
  String get calcPlotAreaLabel;

  /// No description provided for @calcPumpFlowLabel.
  ///
  /// In en, this message translates to:
  /// **'Pump Flow Rate (L/min)'**
  String get calcPumpFlowLabel;

  /// No description provided for @calcEt0SourceLive.
  ///
  /// In en, this message translates to:
  /// **'Live Open-Meteo ET₀: {et0} mm/day'**
  String calcEt0SourceLive(String et0);

  /// No description provided for @calcEt0SourceOffline.
  ///
  /// In en, this message translates to:
  /// **'Weather ET₀ Estimate (mm/day)'**
  String get calcEt0SourceOffline;

  /// No description provided for @calcEt0Cool.
  ///
  /// In en, this message translates to:
  /// **'Cool 3.5'**
  String get calcEt0Cool;

  /// No description provided for @calcEt0Moderate.
  ///
  /// In en, this message translates to:
  /// **'Mod 5.0'**
  String get calcEt0Moderate;

  /// No description provided for @calcEt0Hot.
  ///
  /// In en, this message translates to:
  /// **'Hot 6.8'**
  String get calcEt0Hot;

  /// No description provided for @calcDailyLitersLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily Water'**
  String get calcDailyLitersLabel;

  /// No description provided for @calcRuntimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Pump Runtime / Cycle'**
  String get calcRuntimeLabel;

  /// No description provided for @calcIntervalLabel.
  ///
  /// In en, this message translates to:
  /// **'Water Every'**
  String get calcIntervalLabel;

  /// No description provided for @calcLitersUnit.
  ///
  /// In en, this message translates to:
  /// **'{liters} L/day'**
  String calcLitersUnit(String liters);

  /// No description provided for @calcMinutesUnit.
  ///
  /// In en, this message translates to:
  /// **'{mins} min'**
  String calcMinutesUnit(String mins);

  /// No description provided for @calcDaysUnit.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String calcDaysUnit(String days);

  /// No description provided for @advisoryPanelTitle.
  ///
  /// In en, this message translates to:
  /// **'Online Live Advisory & Extended Agronomy'**
  String get advisoryPanelTitle;

  /// No description provided for @advisoryOfflineNote.
  ///
  /// In en, this message translates to:
  /// **'Connect internet once to fetch live pest risk, seasonal NPK splits & harvest tips (cached offline afterwards).'**
  String get advisoryOfflineNote;

  /// No description provided for @advisoryLoading.
  ///
  /// In en, this message translates to:
  /// **'Checking hyperlocal weather risk & crop advisory...'**
  String get advisoryLoading;

  /// No description provided for @advisoryRefreshBtn.
  ///
  /// In en, this message translates to:
  /// **'Refresh Live Advice'**
  String get advisoryRefreshBtn;

  /// No description provided for @advisoryFertigationLabel.
  ///
  /// In en, this message translates to:
  /// **'NPK Fertigation Plan'**
  String get advisoryFertigationLabel;

  /// No description provided for @advisoryCompanionLabel.
  ///
  /// In en, this message translates to:
  /// **'Companion & Harvest Notes'**
  String get advisoryCompanionLabel;

  /// No description provided for @advisoryBotanicalLabel.
  ///
  /// In en, this message translates to:
  /// **'Botanical Reference'**
  String get advisoryBotanicalLabel;

  /// No description provided for @tapPhotoZoomHint.
  ///
  /// In en, this message translates to:
  /// **'Tap photo to inspect'**
  String get tapPhotoZoomHint;

  /// No description provided for @settingsAppearanceTitle.
  ///
  /// In en, this message translates to:
  /// **'App Appearance'**
  String get settingsAppearanceTitle;

  /// No description provided for @settingsAppearanceSub.
  ///
  /// In en, this message translates to:
  /// **'Use sunny outdoor Light mode, low-glare Dark mode, or match phone settings.'**
  String get settingsAppearanceSub;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeQuickToggleTooltip.
  ///
  /// In en, this message translates to:
  /// **'Switch Theme'**
  String get themeQuickToggleTooltip;

  /// No description provided for @tankShortLabel.
  ///
  /// In en, this message translates to:
  /// **'Tank'**
  String get tankShortLabel;

  /// No description provided for @waitingTelemetryBeforePump.
  ///
  /// In en, this message translates to:
  /// **'Waiting for live sensor reading before manual pump control.'**
  String get waitingTelemetryBeforePump;

  /// No description provided for @refreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh & Reconnect'**
  String get refreshTooltip;

  /// No description provided for @openWifiSettingsBtn.
  ///
  /// In en, this message translates to:
  /// **'Open Phone Wi-Fi Settings'**
  String get openWifiSettingsBtn;

  /// No description provided for @autoReconnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-Reconnect Link'**
  String get autoReconnectTitle;

  /// No description provided for @autoReconnectSub.
  ///
  /// In en, this message translates to:
  /// **'Automatically retry Bluetooth or Wi-Fi when the signal drops unexpectedly.'**
  String get autoReconnectSub;

  /// No description provided for @reconnectingStatus.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting ({attempt}/{maxAttempts})...'**
  String reconnectingStatus(int attempt, int maxAttempts);

  /// No description provided for @wifiConnectHintManual.
  ///
  /// In en, this message translates to:
  /// **'Join Wi-Fi \"AgroPulse-AP\" (password: 12345678) in phone settings first if auto-join fails.'**
  String get wifiConnectHintManual;

  /// No description provided for @catFieldCrops.
  ///
  /// In en, this message translates to:
  /// **'Field Crops'**
  String get catFieldCrops;

  /// No description provided for @selfHealingStatus.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting / Refreshing...'**
  String get selfHealingStatus;

  /// No description provided for @fixRetryBtn.
  ///
  /// In en, this message translates to:
  /// **'Fix / Retry'**
  String get fixRetryBtn;

  /// No description provided for @howToFixBtn.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get howToFixBtn;

  /// No description provided for @closeBtn.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeBtn;

  /// No description provided for @deleteBtn.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteBtn;

  /// No description provided for @errHelpHeader.
  ///
  /// In en, this message translates to:
  /// **'HOW TO FIX'**
  String get errHelpHeader;

  /// No description provided for @errHelpWifiTitle.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Bridge Unreachable'**
  String get errHelpWifiTitle;

  /// No description provided for @errHelpWifiSummary.
  ///
  /// In en, this message translates to:
  /// **'The app could not reach your ESP32 over local Wi-Fi or internet cloud.'**
  String get errHelpWifiSummary;

  /// No description provided for @errHelpWifiStep1.
  ///
  /// In en, this message translates to:
  /// **'Verify the ESP32 is powered on and close enough to your phone.'**
  String get errHelpWifiStep1;

  /// No description provided for @errHelpWifiStep2.
  ///
  /// In en, this message translates to:
  /// **'Open Phone Wi-Fi Settings and join \"AgroPulse-AP\" (password: 12345678).'**
  String get errHelpWifiStep2;

  /// No description provided for @errHelpWifiStep3.
  ///
  /// In en, this message translates to:
  /// **'Confirm IP is 192.168.4.1 and Port is 8888, then tap Fix / Retry.'**
  String get errHelpWifiStep3;

  /// No description provided for @errHelpBtTitle.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth Disconnected'**
  String get errHelpBtTitle;

  /// No description provided for @errHelpBtSummary.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth link to AgroPulse-ESP32 or HC-05 dropped or was out of range.'**
  String get errHelpBtSummary;

  /// No description provided for @errHelpBtStep1.
  ///
  /// In en, this message translates to:
  /// **'Keep Bluetooth turned ON and stay within 8–10 meters of the controller box.'**
  String get errHelpBtStep1;

  /// No description provided for @errHelpBtStep2.
  ///
  /// In en, this message translates to:
  /// **'Ensure Android Nearby Devices / Location permission is allowed for AgroPulse IoT.'**
  String get errHelpBtStep2;

  /// No description provided for @errHelpBtStep3.
  ///
  /// In en, this message translates to:
  /// **'Tap Fix / Retry or re-select \"AgroPulse-ESP32\" from the Bluetooth scanner.'**
  String get errHelpBtStep3;

  /// No description provided for @errHelpDryRunTitle.
  ///
  /// In en, this message translates to:
  /// **'Tank Empty — Dry-Run Safety Lock'**
  String get errHelpDryRunTitle;

  /// No description provided for @errHelpDryRunSummary.
  ///
  /// In en, this message translates to:
  /// **'Field Irrigation Pump (D7) is locked OFF to prevent motor overheating when tank ADC <= 100.'**
  String get errHelpDryRunSummary;

  /// No description provided for @errHelpDryRunStep1.
  ///
  /// In en, this message translates to:
  /// **'Refill your main water storage tank until water covers the A1 level probe (ADC > 120).'**
  String get errHelpDryRunStep1;

  /// No description provided for @errHelpDryRunStep2.
  ///
  /// In en, this message translates to:
  /// **'If Pump 2 (Refill) is wired, wait in AUTO mode or switch to MANUAL to turn ON Pump 2.'**
  String get errHelpDryRunStep2;

  /// No description provided for @errHelpDryRunStep3.
  ///
  /// In en, this message translates to:
  /// **'Check A1 level probe wires if the tank is visibly full but reading stays <= 100.'**
  String get errHelpDryRunStep3;

  /// No description provided for @errHelpStaleTitle.
  ///
  /// In en, this message translates to:
  /// **'No Live Sensor Data Received'**
  String get errHelpStaleTitle;

  /// No description provided for @errHelpStaleSummary.
  ///
  /// In en, this message translates to:
  /// **'No valid DATA frame arrived from Arduino Uno in over 4 seconds.'**
  String get errHelpStaleSummary;

  /// No description provided for @errHelpStaleStep1.
  ///
  /// In en, this message translates to:
  /// **'Tap the Refresh button or Fix / Retry to request a fresh sensor frame.'**
  String get errHelpStaleStep1;

  /// No description provided for @errHelpStaleStep2.
  ///
  /// In en, this message translates to:
  /// **'Check Uno D10/D11 wiring to ESP32 GPIO17/GPIO16 (and the 1k/2k voltage divider).'**
  String get errHelpStaleStep2;

  /// No description provided for @errHelpStaleStep3.
  ///
  /// In en, this message translates to:
  /// **'Confirm Arduino Uno & ESP32 share a common GND and both boards have stable 5V power.'**
  String get errHelpStaleStep3;

  /// No description provided for @errHelpTimeoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Pump / Settings Command Timed Out'**
  String get errHelpTimeoutTitle;

  /// No description provided for @errHelpTimeoutSummary.
  ///
  /// In en, this message translates to:
  /// **'The button command took too long to transmit over the wireless link.'**
  String get errHelpTimeoutSummary;

  /// No description provided for @errHelpTimeoutStep1.
  ///
  /// In en, this message translates to:
  /// **'Switch mode to MANUAL first if turning pumps ON or OFF from your phone.'**
  String get errHelpTimeoutStep1;

  /// No description provided for @errHelpTimeoutStep2.
  ///
  /// In en, this message translates to:
  /// **'Tap Fix / Retry to refresh the wireless socket/GATT link cleanly.'**
  String get errHelpTimeoutStep2;

  /// No description provided for @errHelpTimeoutStep3.
  ///
  /// In en, this message translates to:
  /// **'Move closer to ESP32 or switch between Wi-Fi and Bluetooth if signal is noisy.'**
  String get errHelpTimeoutStep3;

  /// No description provided for @addCustomCropBtn.
  ///
  /// In en, this message translates to:
  /// **'Add Crop'**
  String get addCustomCropBtn;

  /// No description provided for @addCustomCropTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Custom Crop'**
  String get addCustomCropTitle;

  /// No description provided for @editCustomCropTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Custom Crop'**
  String get editCustomCropTitle;

  /// No description provided for @customCropBadge.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get customCropBadge;

  /// No description provided for @customCropNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Crop Name'**
  String get customCropNameLabel;

  /// No description provided for @customCropNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Strawberry, Coriander, Turmeric'**
  String get customCropNameHint;

  /// No description provided for @customCropCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Crop Category'**
  String get customCropCategoryLabel;

  /// No description provided for @customCropNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Irrigation, Soil Depth & Disease Notes (Optional)'**
  String get customCropNotesLabel;

  /// No description provided for @customCropNotesHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Probe 25 cm deep; drip every morning for 15 min'**
  String get customCropNotesHint;

  /// No description provided for @saveCustomCropBtn.
  ///
  /// In en, this message translates to:
  /// **'Save Custom Crop'**
  String get saveCustomCropBtn;

  /// No description provided for @customCropNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter a crop name.'**
  String get customCropNameRequired;

  /// No description provided for @customCropHysteresisErr.
  ///
  /// In en, this message translates to:
  /// **'Stop % must be at least 5% higher than Start % to protect the pump.'**
  String get customCropHysteresisErr;

  /// No description provided for @deleteCustomCropTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Custom Crop?'**
  String get deleteCustomCropTitle;

  /// No description provided for @deleteCustomCropMsg.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{name}\" from your offline Plant Guide and presets?'**
  String deleteCustomCropMsg(String name);

  /// No description provided for @customCropDefaultBestTime.
  ///
  /// In en, this message translates to:
  /// **'Early morning (6–9 AM) for lower evaporation'**
  String get customCropDefaultBestTime;

  /// No description provided for @customCropDefaultFlowering.
  ///
  /// In en, this message translates to:
  /// **'Keep steady {band} moisture during flowering & fruit set'**
  String customCropDefaultFlowering(String band);

  /// No description provided for @customCropDefaultFruiting.
  ///
  /// In en, this message translates to:
  /// **'Avoid sharp wet-dry cycles; maintain {band} until maturity'**
  String customCropDefaultFruiting(String band);

  /// No description provided for @customCropDefaultMethod.
  ///
  /// In en, this message translates to:
  /// **'Root-zone drip irrigation with surface mulch'**
  String get customCropDefaultMethod;

  /// No description provided for @customCropDefaultTexture.
  ///
  /// In en, this message translates to:
  /// **'Well-Drained Loam'**
  String get customCropDefaultTexture;

  /// No description provided for @customCropDefaultSoil.
  ///
  /// In en, this message translates to:
  /// **'Loosen top 25 cm root bed and avoid standing water after rain.'**
  String get customCropDefaultSoil;

  /// No description provided for @customCropDefaultMulch.
  ///
  /// In en, this message translates to:
  /// **'Apply 5 cm organic straw or dry leaves to reduce soil heat & moisture loss.'**
  String get customCropDefaultMulch;

  /// No description provided for @customCropDefaultNutrients.
  ///
  /// In en, this message translates to:
  /// **'Enrich with compost/FYM and split balanced NPK through drip lines.'**
  String get customCropDefaultNutrients;

  /// No description provided for @customCropD1Name.
  ///
  /// In en, this message translates to:
  /// **'Root Rot / Waterlogging Stress'**
  String get customCropD1Name;

  /// No description provided for @customCropD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Lower leaves yellow cleanly and plants wilt softly despite wet soil'**
  String get customCropD1Symptoms;

  /// No description provided for @customCropD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Running irrigation consistently above {stopPct}% saturates root air pockets'**
  String customCropD1Cause(int stopPct);

  /// No description provided for @customCropD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Use controller automation between {startPct}%–{stopPct}% and improve bed drainage'**
  String customCropD1Remedy(int startPct, int stopPct);

  /// No description provided for @customCropD2Name.
  ///
  /// In en, this message translates to:
  /// **'Moisture-Deficit Leaf Curl & Wilt'**
  String get customCropD2Name;

  /// No description provided for @customCropD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Leaf margins roll inward at noon and blossoms/shoots slow down'**
  String get customCropD2Symptoms;

  /// No description provided for @customCropD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Soil dropping well below {startPct}% under peak afternoon sunlight'**
  String customCropD2Cause(int startPct);

  /// No description provided for @customCropD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Apply thresholds ({startPct}%–{stopPct}%) to Uno and mulch the root zone'**
  String customCropD2Remedy(int startPct, int stopPct);

  /// No description provided for @customCropD3Name.
  ///
  /// In en, this message translates to:
  /// **'Fungal Leaf Spot / Powdery Mildew'**
  String get customCropD3Name;

  /// No description provided for @customCropD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Brown circular spots or white powdery coating on mature foliage'**
  String get customCropD3Symptoms;

  /// No description provided for @customCropD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Evening overhead watering that leaves foliage damp overnight'**
  String get customCropD3Cause;

  /// No description provided for @customCropD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Water strictly at soil root zone in morning and prune crowded lower leaves'**
  String get customCropD3Remedy;

  /// No description provided for @helpCenterTitle.
  ///
  /// In en, this message translates to:
  /// **'Troubleshooting & Bug Report'**
  String get helpCenterTitle;

  /// No description provided for @helpCenterSub.
  ///
  /// In en, this message translates to:
  /// **'Tap a common issue for step-by-step fixes, or send diagnostics to support.'**
  String get helpCenterSub;

  /// No description provided for @helpTopicWifi.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi Issue'**
  String get helpTopicWifi;

  /// No description provided for @helpTopicBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth Drop'**
  String get helpTopicBluetooth;

  /// No description provided for @helpTopicDryRun.
  ///
  /// In en, this message translates to:
  /// **'Tank Empty Lock'**
  String get helpTopicDryRun;

  /// No description provided for @helpTopicNoData.
  ///
  /// In en, this message translates to:
  /// **'No Sensor Data'**
  String get helpTopicNoData;

  /// No description provided for @helpTopicButtons.
  ///
  /// In en, this message translates to:
  /// **'Buttons / Timeout'**
  String get helpTopicButtons;

  /// No description provided for @reportBugBtn.
  ///
  /// In en, this message translates to:
  /// **'Report a Bug / Send Diagnostics'**
  String get reportBugBtn;

  /// No description provided for @bugReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report a Bug'**
  String get bugReportTitle;

  /// No description provided for @bugReportSub.
  ///
  /// In en, this message translates to:
  /// **'Recent serial frames, app language, active transport, and error status are attached automatically.'**
  String get bugReportSub;

  /// No description provided for @bugCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Issue Category'**
  String get bugCategoryLabel;

  /// No description provided for @bugCatButtons.
  ///
  /// In en, this message translates to:
  /// **'Button not working'**
  String get bugCatButtons;

  /// No description provided for @bugCatConnectivity.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi / Bluetooth issue'**
  String get bugCatConnectivity;

  /// No description provided for @bugCatSensors.
  ///
  /// In en, this message translates to:
  /// **'Wrong sensor reading'**
  String get bugCatSensors;

  /// No description provided for @bugCatUiCrash.
  ///
  /// In en, this message translates to:
  /// **'App crash / UI issue'**
  String get bugCatUiCrash;

  /// No description provided for @bugCatOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get bugCatOther;

  /// No description provided for @bugDescLabel.
  ///
  /// In en, this message translates to:
  /// **'What happened? (Optional)'**
  String get bugDescLabel;

  /// No description provided for @bugDescHint.
  ///
  /// In en, this message translates to:
  /// **'e.g., Tapped Manual Pump 1 on Wi-Fi and nothing changed'**
  String get bugDescHint;

  /// No description provided for @bugDiagnosticsPreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'ATTACHED DIAGNOSTIC SUMMARY'**
  String get bugDiagnosticsPreviewLabel;

  /// No description provided for @copyReportBtn.
  ///
  /// In en, this message translates to:
  /// **'Copy Report'**
  String get copyReportBtn;

  /// No description provided for @shareReportBtn.
  ///
  /// In en, this message translates to:
  /// **'Share Report'**
  String get shareReportBtn;

  /// No description provided for @bugReportCopiedMsg.
  ///
  /// In en, this message translates to:
  /// **'Diagnostic bug report copied to clipboard.'**
  String get bugReportCopiedMsg;

  /// No description provided for @bugReportShareFallbackMsg.
  ///
  /// In en, this message translates to:
  /// **'Share menu unavailable — report copied to clipboard instead.'**
  String get bugReportShareFallbackMsg;

  /// No description provided for @aboutTagline.
  ///
  /// In en, this message translates to:
  /// **'Smart Irrigation · Healthy Crops · Better Tomorrow'**
  String get aboutTagline;

  /// No description provided for @cropPotatoName.
  ///
  /// In en, this message translates to:
  /// **'Potato'**
  String get cropPotatoName;

  /// No description provided for @cropPotatoBestTime.
  ///
  /// In en, this message translates to:
  /// **'Cool morning (6–9 AM); light ridging'**
  String get cropPotatoBestTime;

  /// No description provided for @cropPotatoSeedling.
  ///
  /// In en, this message translates to:
  /// **'Light furrow/drip moisture until sprout emergence (Day 1–25)'**
  String get cropPotatoSeedling;

  /// No description provided for @cropPotatoFlowering.
  ///
  /// In en, this message translates to:
  /// **'Peak uniform tuber initiation drip every 3–4 days (55–80%)'**
  String get cropPotatoFlowering;

  /// No description provided for @cropPotatoFruiting.
  ///
  /// In en, this message translates to:
  /// **'Stop watering 10–12 days pre-harvest to cure skin'**
  String get cropPotatoFruiting;

  /// No description provided for @cropPotatoMethod.
  ///
  /// In en, this message translates to:
  /// **'Drip on raised ridges or light alternate furrows'**
  String get cropPotatoMethod;

  /// No description provided for @cropPotatoTexture.
  ///
  /// In en, this message translates to:
  /// **'Loose Sandy Loam'**
  String get cropPotatoTexture;

  /// No description provided for @cropPotatoSoil.
  ///
  /// In en, this message translates to:
  /// **'Loose deep beds (pH 5.5–6.5); never let water pool in ridges.'**
  String get cropPotatoSoil;

  /// No description provided for @cropPotatoMulch.
  ///
  /// In en, this message translates to:
  /// **'5 cm paddy straw between ridges keeps tuber zone cool.'**
  String get cropPotatoMulch;

  /// No description provided for @cropPotatoNutrients.
  ///
  /// In en, this message translates to:
  /// **'Basal P/K + split N & SOP potash at Day 25 and Day 45.'**
  String get cropPotatoNutrients;

  /// No description provided for @cropPotatoD1Name.
  ///
  /// In en, this message translates to:
  /// **'Late Blight (Phytophthora)'**
  String get cropPotatoD1Name;

  /// No description provided for @cropPotatoD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Water-soaked dark green/brown patches on leaf tips with white mold underneath'**
  String get cropPotatoD1Symptoms;

  /// No description provided for @cropPotatoD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Humid foliage (>80% RH) & wet nights caused by evening irrigation'**
  String get cropPotatoD1Cause;

  /// No description provided for @cropPotatoD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Water only via morning drip, earth up ridges, spray copper fungicide'**
  String get cropPotatoD1Remedy;

  /// No description provided for @cropPotatoD2Name.
  ///
  /// In en, this message translates to:
  /// **'Black Scurf & Stem Rot'**
  String get cropPotatoD2Name;

  /// No description provided for @cropPotatoD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Brown sunken stem lesions and black crust specks on harvested tubers'**
  String get cropPotatoD2Symptoms;

  /// No description provided for @cropPotatoD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Waterlogged ridges keeping soil moisture >82% for several days'**
  String get cropPotatoD2Cause;

  /// No description provided for @cropPotatoD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep 55–80% drip cycle, open furrow outlets, treat seed with Trichoderma'**
  String get cropPotatoD2Remedy;

  /// No description provided for @cropPotatoD3Name.
  ///
  /// In en, this message translates to:
  /// **'Hollow Heart & Knobby Tubers'**
  String get cropPotatoD3Name;

  /// No description provided for @cropPotatoD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Cracked, bumpy tubers with empty brown cavities inside center'**
  String get cropPotatoD3Symptoms;

  /// No description provided for @cropPotatoD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Dry soil shock (<45%) followed by heavy flood irrigation during bulking'**
  String get cropPotatoD3Cause;

  /// No description provided for @cropPotatoD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Use AUTO hysteresis 55–80% so tuber growth stays uniform'**
  String get cropPotatoD3Remedy;

  /// No description provided for @cropCabbageName.
  ///
  /// In en, this message translates to:
  /// **'Cabbage'**
  String get cropCabbageName;

  /// No description provided for @cropCabbageBestTime.
  ///
  /// In en, this message translates to:
  /// **'Early morning (6–9 AM) for firm heads'**
  String get cropCabbageBestTime;

  /// No description provided for @cropCabbageSeedling.
  ///
  /// In en, this message translates to:
  /// **'Light daily root wetting for 15–25 days post-transplant'**
  String get cropCabbageSeedling;

  /// No description provided for @cropCabbageFlowering.
  ///
  /// In en, this message translates to:
  /// **'Keep steady 55–80% during leaf-cupping & head filling'**
  String get cropCabbageFlowering;

  /// No description provided for @cropCabbageFruiting.
  ///
  /// In en, this message translates to:
  /// **'Avoid sudden heavy rain/watering on tight heads or heads split'**
  String get cropCabbageFruiting;

  /// No description provided for @cropCabbageMethod.
  ///
  /// In en, this message translates to:
  /// **'Micro-drip lines along twin rows (60x45 cm)'**
  String get cropCabbageMethod;

  /// No description provided for @cropCabbageTexture.
  ///
  /// In en, this message translates to:
  /// **'Fertile Clay-Loam'**
  String get cropCabbageTexture;

  /// No description provided for @cropCabbageSoil.
  ///
  /// In en, this message translates to:
  /// **'Firm moisture-holding loam (pH 6.0–7.0) with good furrow drainage.'**
  String get cropCabbageSoil;

  /// No description provided for @cropCabbageMulch.
  ///
  /// In en, this message translates to:
  /// **'Organic grass/leaf mulch reduces stem evaporation by 25%.'**
  String get cropCabbageMulch;

  /// No description provided for @cropCabbageNutrients.
  ///
  /// In en, this message translates to:
  /// **'Weekly 19:19:19 + calcium nitrate; add boron 0.15% at cupping.'**
  String get cropCabbageNutrients;

  /// No description provided for @cropCabbageD1Name.
  ///
  /// In en, this message translates to:
  /// **'Black Rot (Xanthomonas)'**
  String get cropCabbageD1Name;

  /// No description provided for @cropCabbageD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Yellow V-shaped dead patches at leaf margins with blackened leaf veins'**
  String get cropCabbageD1Symptoms;

  /// No description provided for @cropCabbageD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Overhead sprinkler splash carrying bacteria from soil to wet leaves'**
  String get cropCabbageD1Cause;

  /// No description provided for @cropCabbageD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Irrigate strictly at soil via drip, remove yellow lower leaves, neem spray'**
  String get cropCabbageD1Remedy;

  /// No description provided for @cropCabbageD2Name.
  ///
  /// In en, this message translates to:
  /// **'Clubroot & Damping-Off'**
  String get cropCabbageD2Name;

  /// No description provided for @cropCabbageD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Wilted purple-tinted seedlings with swollen club-shaped roots'**
  String get cropCabbageD2Symptoms;

  /// No description provided for @cropCabbageD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Standing water in acidic wet soil (>82%) around shallow feeder roots'**
  String get cropCabbageD2Cause;

  /// No description provided for @cropCabbageD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep 55–80% drip cycle, check pH 6.5–7.0, drench Trichoderma'**
  String get cropCabbageD2Remedy;

  /// No description provided for @cropCabbageD3Name.
  ///
  /// In en, this message translates to:
  /// **'Head Splitting & Tip Burn'**
  String get cropCabbageD3Name;

  /// No description provided for @cropCabbageD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Mature tight cabbage heads split open radially after irrigation'**
  String get cropCabbageD3Symptoms;

  /// No description provided for @cropCabbageD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Letting soil dry <45% then flooding suddenly past 80%'**
  String get cropCabbageD3Cause;

  /// No description provided for @cropCabbageD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Hold steady 55–80% range via Uno automation and harvest heads promptly'**
  String get cropCabbageD3Remedy;

  /// No description provided for @cropCauliflowerName.
  ///
  /// In en, this message translates to:
  /// **'Cauliflower'**
  String get cropCauliflowerName;

  /// No description provided for @cropCauliflowerBestTime.
  ///
  /// In en, this message translates to:
  /// **'Cool morning (6–9 AM); never wet open curds late evening'**
  String get cropCauliflowerBestTime;

  /// No description provided for @cropCauliflowerSeedling.
  ///
  /// In en, this message translates to:
  /// **'Steady light moisture (55–75%) during root establishment'**
  String get cropCauliflowerSeedling;

  /// No description provided for @cropCauliflowerFlowering.
  ///
  /// In en, this message translates to:
  /// **'Even 55–78% irrigation during curd initiation & white swell'**
  String get cropCauliflowerFlowering;

  /// No description provided for @cropCauliflowerFruiting.
  ///
  /// In en, this message translates to:
  /// **'Avoid flooding tight white curds; blanch outer leaves softly'**
  String get cropCauliflowerFruiting;

  /// No description provided for @cropCauliflowerMethod.
  ///
  /// In en, this message translates to:
  /// **'Drip on raised ridges; zero overhead spray after curd appears'**
  String get cropCauliflowerMethod;

  /// No description provided for @cropCauliflowerTexture.
  ///
  /// In en, this message translates to:
  /// **'Rich Well-Drained Loam'**
  String get cropCauliflowerTexture;

  /// No description provided for @cropCauliflowerSoil.
  ///
  /// In en, this message translates to:
  /// **'Deep organic loam (pH 6.0–7.0) with strict ridge drainage.'**
  String get cropCauliflowerSoil;

  /// No description provided for @cropCauliflowerMulch.
  ///
  /// In en, this message translates to:
  /// **'Dry leaf/straw mulch stabilizes root heat at curd set.'**
  String get cropCauliflowerMulch;

  /// No description provided for @cropCauliflowerNutrients.
  ///
  /// In en, this message translates to:
  /// **'Balanced NPK + calcium nitrate + trace boron & molybdenum.'**
  String get cropCauliflowerNutrients;

  /// No description provided for @cropCauliflowerD1Name.
  ///
  /// In en, this message translates to:
  /// **'Curd Brown Rot & Hollow Stem'**
  String get cropCauliflowerD1Name;

  /// No description provided for @cropCauliflowerD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Rust-brown water-soaked curd spots and bitter brownish center cavity'**
  String get cropCauliflowerD1Symptoms;

  /// No description provided for @cropCauliflowerD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Moisture fluctuations blocking boron uptake during rapid curd growth'**
  String get cropCauliflowerD1Cause;

  /// No description provided for @cropCauliflowerD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Maintain steady 50–75% drip cycle and foliar spray borax 0.2%'**
  String get cropCauliflowerD1Remedy;

  /// No description provided for @cropCauliflowerD2Name.
  ///
  /// In en, this message translates to:
  /// **'Downy Mildew on Curds'**
  String get cropCauliflowerD2Name;

  /// No description provided for @cropCauliflowerD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Yellow angular leaf spots and black speckles beneath snowy curds'**
  String get cropCauliflowerD2Symptoms;

  /// No description provided for @cropCauliflowerD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Nighttime canopy humidity from late afternoon irrigation'**
  String get cropCauliflowerD2Cause;

  /// No description provided for @cropCauliflowerD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Irrigate strictly before 9 AM, space rows cleanly, avoid wet foliage'**
  String get cropCauliflowerD2Remedy;

  /// No description provided for @cropCauliflowerD3Name.
  ///
  /// In en, this message translates to:
  /// **'Buttoning (Tiny Undersized Curds)'**
  String get cropCauliflowerD3Name;

  /// No description provided for @cropCauliflowerD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Plants produce tiny coin-sized premature heads with weak leaf cover'**
  String get cropCauliflowerD3Symptoms;

  /// No description provided for @cropCauliflowerD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Early water stress (<40%) shocking young roots in weeks 2–4'**
  String get cropCauliflowerD3Cause;

  /// No description provided for @cropCauliflowerD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep continuous 50–75% schedule right from transplanting Day 1'**
  String get cropCauliflowerD3Remedy;

  /// No description provided for @cropCarrotName.
  ///
  /// In en, this message translates to:
  /// **'Carrot'**
  String get cropCarrotName;

  /// No description provided for @cropCarrotBestTime.
  ///
  /// In en, this message translates to:
  /// **'Early morning (6–9 AM) light uniform soak'**
  String get cropCarrotBestTime;

  /// No description provided for @cropCarrotSeedling.
  ///
  /// In en, this message translates to:
  /// **'Gentle fine mist/drip to keep top 5 cm moist for germination'**
  String get cropCarrotSeedling;

  /// No description provided for @cropCarrotFlowering.
  ///
  /// In en, this message translates to:
  /// **'Steady 45–70% moisture for straight long taproot swell'**
  String get cropCarrotFlowering;

  /// No description provided for @cropCarrotFruiting.
  ///
  /// In en, this message translates to:
  /// **'Cut water 5–7 days before harvest to boost sweetness and crunch'**
  String get cropCarrotFruiting;

  /// No description provided for @cropCarrotMethod.
  ///
  /// In en, this message translates to:
  /// **'Close-spaced drip tape on soft stone-free raised beds'**
  String get cropCarrotMethod;

  /// No description provided for @cropCarrotTexture.
  ///
  /// In en, this message translates to:
  /// **'Deep Loose Sandy Loam'**
  String get cropCarrotTexture;

  /// No description provided for @cropCarrotSoil.
  ///
  /// In en, this message translates to:
  /// **'Work soil 35 cm deep cleanly; hard clods cause forked roots.'**
  String get cropCarrotSoil;

  /// No description provided for @cropCarrotMulch.
  ///
  /// In en, this message translates to:
  /// **'Thin straw mulch protects sprouting seeds from crusting.'**
  String get cropCarrotMulch;

  /// No description provided for @cropCarrotNutrients.
  ///
  /// In en, this message translates to:
  /// **'Balanced P at sowing + potash during swell; avoid fresh manure.'**
  String get cropCarrotNutrients;

  /// No description provided for @cropCarrotD1Name.
  ///
  /// In en, this message translates to:
  /// **'Root Splitting & Cracking'**
  String get cropCarrotD1Name;

  /// No description provided for @cropCarrotD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Deep vertical splits running down the side of orange taproots'**
  String get cropCarrotD1Symptoms;

  /// No description provided for @cropCarrotD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Dry soil (<35%) suddenly soaked heavily >75% during root enlargement'**
  String get cropCarrotD1Cause;

  /// No description provided for @cropCarrotD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Lock Uno settings cleanly at 45–70% so soil moisture stays even'**
  String get cropCarrotD1Remedy;

  /// No description provided for @cropCarrotD2Name.
  ///
  /// In en, this message translates to:
  /// **'Root-Knot Nematodes (Galls & Forking)'**
  String get cropCarrotD2Name;

  /// No description provided for @cropCarrotD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Hairy beaded knots along tiny roots and stubby forked carrots'**
  String get cropCarrotD2Symptoms;

  /// No description provided for @cropCarrotD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Continuously soggy warm beds (>75%) multiplying nematodes'**
  String get cropCarrotD2Cause;

  /// No description provided for @cropCarrotD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Apply neem cake before sowing, keep 45–70% moisture, rotate crops'**
  String get cropCarrotD2Remedy;

  /// No description provided for @cropCarrotD3Name.
  ///
  /// In en, this message translates to:
  /// **'Alternaria Leaf Blight'**
  String get cropCarrotD3Name;

  /// No description provided for @cropCarrotD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Dark brown yellow-halo spots curling feathery tops brown'**
  String get cropCarrotD3Symptoms;

  /// No description provided for @cropCarrotD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Dense damp foliage watered overhead in humid weather'**
  String get cropCarrotD3Cause;

  /// No description provided for @cropCarrotD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Drip irrigate in the morning and thin crowded rows for airflow'**
  String get cropCarrotD3Remedy;

  /// No description provided for @cropSugarcaneName.
  ///
  /// In en, this message translates to:
  /// **'Sugarcane'**
  String get cropSugarcaneName;

  /// No description provided for @cropSugarcaneBestTime.
  ///
  /// In en, this message translates to:
  /// **'Morning or cooler late afternoon in deep furrows'**
  String get cropSugarcaneBestTime;

  /// No description provided for @cropSugarcaneSeedling.
  ///
  /// In en, this message translates to:
  /// **'Frequent light cycles (55–80%) for rapid sett germination (Day 1–45)'**
  String get cropSugarcaneSeedling;

  /// No description provided for @cropSugarcaneFlowering.
  ///
  /// In en, this message translates to:
  /// **'Grand growth peak water demand: maintain 60–85% through drip'**
  String get cropSugarcaneFlowering;

  /// No description provided for @cropSugarcaneFruiting.
  ///
  /// In en, this message translates to:
  /// **'Gradually dry back to 40–60% in last 3 weeks to concentrate sugar'**
  String get cropSugarcaneFruiting;

  /// No description provided for @cropSugarcaneMethod.
  ///
  /// In en, this message translates to:
  /// **'Subsurface/paired-row drip with trash mulching'**
  String get cropSugarcaneMethod;

  /// No description provided for @cropSugarcaneTexture.
  ///
  /// In en, this message translates to:
  /// **'Deep Clay-Loam'**
  String get cropSugarcaneTexture;

  /// No description provided for @cropSugarcaneSoil.
  ///
  /// In en, this message translates to:
  /// **'Deep aerated soil (pH 6.0–7.5) reaching 90+ cm with clear drainage.'**
  String get cropSugarcaneSoil;

  /// No description provided for @cropSugarcaneMulch.
  ///
  /// In en, this message translates to:
  /// **'Lay dried cane trash between rows to lock moisture & suppress weeds.'**
  String get cropSugarcaneMulch;

  /// No description provided for @cropSugarcaneNutrients.
  ///
  /// In en, this message translates to:
  /// **'Monthly N + K2O splits via drip from Day 30 to Day 180.'**
  String get cropSugarcaneNutrients;

  /// No description provided for @cropSugarcaneD1Name.
  ///
  /// In en, this message translates to:
  /// **'Red Rot (Colletotrichum)'**
  String get cropSugarcaneD1Name;

  /// No description provided for @cropSugarcaneD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Top 3rd/4th leaf yellows; split stalks show red pith with white cross-bands'**
  String get cropSugarcaneD1Symptoms;

  /// No description provided for @cropSugarcaneD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Stagnant floodwater carrying fungal spores across low-lying cane rows'**
  String get cropSugarcaneD1Cause;

  /// No description provided for @cropSugarcaneD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Drain stagnant furrows, use drip at 55–85%, plant disease-free setts'**
  String get cropSugarcaneD1Remedy;

  /// No description provided for @cropSugarcaneD2Name.
  ///
  /// In en, this message translates to:
  /// **'Sett Rot / Wilt in Saturated Soil'**
  String get cropSugarcaneD2Name;

  /// No description provided for @cropSugarcaneD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Planted cane buds blacken and rot before sprouting green shoots'**
  String get cropSugarcaneD2Symptoms;

  /// No description provided for @cropSugarcaneD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Over-irrigating freshly planted furrows (>85%) suffocates buds'**
  String get cropSugarcaneD2Cause;

  /// No description provided for @cropSugarcaneD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Keep initial 45 days strictly inside 55–80% with light morning cycles'**
  String get cropSugarcaneD2Remedy;

  /// No description provided for @cropSugarcaneD3Name.
  ///
  /// In en, this message translates to:
  /// **'Moisture-Stress Lodging & Short Internodes'**
  String get cropSugarcaneD3Name;

  /// No description provided for @cropSugarcaneD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Leaf spindles curl by 11 AM, internodes shorten, and canes dry fibrous'**
  String get cropSugarcaneD3Symptoms;

  /// No description provided for @cropSugarcaneD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Delaying irrigation beyond 65% depletion during hot summer elongation'**
  String get cropSugarcaneD3Cause;

  /// No description provided for @cropSugarcaneD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Place Uno probe 50–60 cm deep and sync thresholds to 55–85%'**
  String get cropSugarcaneD3Remedy;

  /// No description provided for @cropMaizeName.
  ///
  /// In en, this message translates to:
  /// **'Maize / Corn'**
  String get cropMaizeName;

  /// No description provided for @cropMaizeBestTime.
  ///
  /// In en, this message translates to:
  /// **'Early morning (6–9 AM); critical at knee-high & silking'**
  String get cropMaizeBestTime;

  /// No description provided for @cropMaizeSeedling.
  ///
  /// In en, this message translates to:
  /// **'Light germination irrigation (45–70%) without crusting soil'**
  String get cropMaizeSeedling;

  /// No description provided for @cropMaizeFlowering.
  ///
  /// In en, this message translates to:
  /// **'Critical tasseling & silking moisture peak (55–78%)'**
  String get cropMaizeFlowering;

  /// No description provided for @cropMaizeFruiting.
  ///
  /// In en, this message translates to:
  /// **'Grain milk & dough stages keep 45–68%, then stop at dry husk'**
  String get cropMaizeFruiting;

  /// No description provided for @cropMaizeMethod.
  ///
  /// In en, this message translates to:
  /// **'Ridge-and-furrow or drip line per crop row'**
  String get cropMaizeMethod;

  /// No description provided for @cropMaizeTexture.
  ///
  /// In en, this message translates to:
  /// **'Deep Well-Drained Loam'**
  String get cropMaizeTexture;

  /// No description provided for @cropMaizeSoil.
  ///
  /// In en, this message translates to:
  /// **'Deep fertile loam (pH 5.8–7.2); maize stalls within 48h if flooded.'**
  String get cropMaizeSoil;

  /// No description provided for @cropMaizeMulch.
  ///
  /// In en, this message translates to:
  /// **'Spread crop residue mulch between rows during dry summer heat.'**
  String get cropMaizeMulch;

  /// No description provided for @cropMaizeNutrients.
  ///
  /// In en, this message translates to:
  /// **'1/3 basal NPK + split nitrogen at V6 & tasseling with zinc sulfate.'**
  String get cropMaizeNutrients;

  /// No description provided for @cropMaizeD1Name.
  ///
  /// In en, this message translates to:
  /// **'Northern Corn Leaf Blight'**
  String get cropMaizeD1Name;

  /// No description provided for @cropMaizeD1Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Long cigar-shaped grey-green dead streaks running along lower leaves'**
  String get cropMaizeD1Symptoms;

  /// No description provided for @cropMaizeD1Cause.
  ///
  /// In en, this message translates to:
  /// **'Humid dew staying past midday from dense late irrigation'**
  String get cropMaizeD1Cause;

  /// No description provided for @cropMaizeD1Remedy.
  ///
  /// In en, this message translates to:
  /// **'Irrigate strictly at dawn in soil only, keep spacing airy'**
  String get cropMaizeD1Remedy;

  /// No description provided for @cropMaizeD2Name.
  ///
  /// In en, this message translates to:
  /// **'Downy Mildew / Waterlog Stunting'**
  String get cropMaizeD2Name;

  /// No description provided for @cropMaizeD2Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Pale yellow streaks from leaf base and stunted yellow seedlings'**
  String get cropMaizeD2Symptoms;

  /// No description provided for @cropMaizeD2Cause.
  ///
  /// In en, this message translates to:
  /// **'Poor furrow drainage holding moisture >80% during seedling stage'**
  String get cropMaizeD2Cause;

  /// No description provided for @cropMaizeD2Remedy.
  ///
  /// In en, this message translates to:
  /// **'Cut drainage outlets at row ends and stay inside 45–75% range'**
  String get cropMaizeD2Remedy;

  /// No description provided for @cropMaizeD3Name.
  ///
  /// In en, this message translates to:
  /// **'Tassel Blast & Poor Tip Fill'**
  String get cropMaizeD3Name;

  /// No description provided for @cropMaizeD3Symptoms.
  ///
  /// In en, this message translates to:
  /// **'Cob tips remain bare and empty with shriveled bleached tassels'**
  String get cropMaizeD3Symptoms;

  /// No description provided for @cropMaizeD3Cause.
  ///
  /// In en, this message translates to:
  /// **'Soil drying past 55% TAW depletion during the critical pollination week'**
  String get cropMaizeD3Cause;

  /// No description provided for @cropMaizeD3Remedy.
  ///
  /// In en, this message translates to:
  /// **'Maintain 45–75% Uno auto-schedule strictly through tasseling & silking'**
  String get cropMaizeD3Remedy;

  /// No description provided for @soil1Label.
  ///
  /// In en, this message translates to:
  /// **'Soil 1'**
  String get soil1Label;

  /// No description provided for @soil2Label.
  ///
  /// In en, this message translates to:
  /// **'Soil 2'**
  String get soil2Label;

  /// No description provided for @temperatureTitle.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperatureTitle;

  /// No description provided for @humidityTitle.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get humidityTitle;

  /// No description provided for @liveDebugLabel.
  ///
  /// In en, this message translates to:
  /// **'Last Packet'**
  String get liveDebugLabel;

  /// No description provided for @waitingJsonPacket.
  ///
  /// In en, this message translates to:
  /// **'Waiting for telemetry packet...'**
  String get waitingJsonPacket;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi', 'kn', 'te'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'te':
      return AppLocalizationsTe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
