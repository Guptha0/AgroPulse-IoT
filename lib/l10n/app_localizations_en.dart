// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'AgroPulse IoT';

  @override
  String get langEnglish => 'English';

  @override
  String get langKannada => 'ಕನ್ನಡ';

  @override
  String get langHindi => 'हिन्दी';

  @override
  String get langTelugu => 'తెలుగు';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get navHome => 'Home';

  @override
  String get navGuide => 'Plant Guide';

  @override
  String get navSettings => 'Settings';

  @override
  String get navActivityHelp => 'Activity & Help';

  @override
  String get statusConnected => 'Connected';

  @override
  String get statusDemo => 'Demo Mode';

  @override
  String get statusScanning => 'Scanning';

  @override
  String get statusConnecting => 'Connecting';

  @override
  String get statusDisconnected => 'Offline';

  @override
  String get statusError => 'Error';

  @override
  String get demoToggle => 'Demo';

  @override
  String get connectBtn => 'Connect';

  @override
  String get disconnectBtn => 'Disconnect';

  @override
  String get btConnectChipTitle => 'Bluetooth';

  @override
  String get btConnectChipSub => 'BLE / HC-05';

  @override
  String get wifiConnectChipTitle => 'Wi-Fi';

  @override
  String get wifiConnectChipSub => 'ESP32 Hotspot / IP';

  @override
  String connectedViaWifi(String address) {
    return 'Connected via Wi-Fi • $address';
  }

  @override
  String connectedViaBluetooth(String name) {
    return 'Connected via Bluetooth • $name';
  }

  @override
  String get noTelemetryYet => 'Waiting for sensor reading...';

  @override
  String updatedLive(String time) {
    return 'Updated $time (live)';
  }

  @override
  String updatedSecondsAgo(String time, int seconds) {
    return 'Updated $time (${seconds}s ago)';
  }

  @override
  String staleDataWarning(int seconds) {
    return 'Signal delayed (>${seconds}s) — awaiting live reading';
  }

  @override
  String get simPresetLabel => 'Test Scenario:';

  @override
  String get presetBalanced => 'Healthy Farm';

  @override
  String get presetDrySoil => 'Dry Soil';

  @override
  String get presetEmptyTank => 'Empty Tank';

  @override
  String get presetWetSoil => 'Wet Soil';

  @override
  String get btSheetTitle => 'Connect via Bluetooth';

  @override
  String get btSheetSubtitle =>
      'Supports ESP32 BLE (AgroPulse-ESP32) and Classic HC-05 / HC-06 (9600 baud).';

  @override
  String get wifiSheetTitle => 'Connect via Wi-Fi (ESP32)';

  @override
  String get wifiSheetSubtitle =>
      'Join the greenhouse Wi-Fi hotspot or enter your router IP, then tap Connect Now.';

  @override
  String get wifiHotspotCardTitle => 'ESP32 Hotspot Defaults';

  @override
  String get wifiSsidHint => 'Wi-Fi Name (SSID): AgroPulse-AP';

  @override
  String get wifiPasswordHint => 'Password: 12345678';

  @override
  String get wifiConnectNowBtn => 'Connect Now';

  @override
  String get recentWifiLabel => 'RECENT WI-FI ENDPOINTS';

  @override
  String get scanBtBtn => 'Scan Bluetooth';

  @override
  String get stopScanBtn => 'Stop';

  @override
  String get lastPairedLabel => 'LAST BLUETOOTH DEVICE';

  @override
  String bluetoothDevicesCount(int count) {
    return 'BLUETOOTH DEVICES ($count)';
  }

  @override
  String get noDevicesFoundHint =>
      'Tap \"Scan Bluetooth\" to find AgroPulse-ESP32 or paired HC-05 modules.';

  @override
  String get bridgeIpLabel => 'Host / IP Address';

  @override
  String get bridgePortLabel => 'Port';

  @override
  String get runOfflineDemoBtn => 'Try Offline Demo Without Hardware';

  @override
  String get pairedBadge => 'PAIRED';

  @override
  String get invalidHostPort => 'Enter a valid IP address and port (1–65535).';

  @override
  String get connectSubtitleDemo => 'Practice mode · No hardware needed';

  @override
  String connectSubtitleConnecting(String name) {
    return 'Connecting to $name...';
  }

  @override
  String get connectSubtitleScanning =>
      'Looking for nearby Bluetooth devices...';

  @override
  String get connectSubtitleOffline =>
      'Choose Bluetooth or Wi-Fi above, or switch Demo ON';

  @override
  String get awaitingTitle => 'Ready to Monitor Your Farm';

  @override
  String get awaitingBody =>
      'Connect via Bluetooth or Wi-Fi hotspot above, or turn on Demo Mode to test pumps and crop settings.';

  @override
  String get startDemoBtn => 'Start Demo Mode';

  @override
  String get heroOfflineTitle => 'Controller Not Connected';

  @override
  String get heroOfflineSubtitle =>
      'Choose \"Bluetooth\" or \"Wi-Fi\" at the top, or turn on \"Demo\" to see live soil and water levels.';

  @override
  String get heroTankEmptyTitle => 'Water Tank Empty — Refill Tank First';

  @override
  String get heroTankEmptySubtitle =>
      'Irrigation pump is locked safely so the motor does not burn out dry.';

  @override
  String get heroIrrigatingTitle => 'Soil is Dry — Watering Plant Now';

  @override
  String heroIrrigatingSubtitle(int stopPct) {
    return 'Irrigation pump is running until soil moisture reaches $stopPct%.';
  }

  @override
  String get heroDryPausedTitle => 'Soil Needs Water — Ready to Irrigate';

  @override
  String heroDryPausedSubtitle(int startPct) {
    return 'Moisture is below $startPct%. Switch to Automatic or turn on the Field Pump below.';
  }

  @override
  String get heroTankRefillingTitle => 'Water Tank Low — Refilling Tank Now';

  @override
  String get heroTankRefillingSubtitle =>
      'Tank refill pump is running to keep enough water ready for irrigation.';

  @override
  String get heroHealthyTitle => 'Soil is Healthy — No Water Needed';

  @override
  String get heroHealthySubtitle =>
      'Moisture and water tank are both in a safe range for your crops.';

  @override
  String get soilMoistureTitle => 'Soil Moisture';

  @override
  String get tankLevelTitle => 'Water Tank Level';

  @override
  String get soilBadgeDry => 'Dry · Needs Water';

  @override
  String get soilBadgeOptimal => 'Healthy';

  @override
  String get soilBadgeWet => 'Very Wet';

  @override
  String get badgeOffline => 'Offline';

  @override
  String get tankBadgeEmpty => 'Empty';

  @override
  String get tankBadgeLow => 'Low';

  @override
  String get tankBadgeMedium => 'Medium';

  @override
  String get tankBadgeFull => 'Full';

  @override
  String idealRangeLabel(int start, int stop) {
    return 'Target: $start%–$stop%';
  }

  @override
  String refillTriggerLabel(int low) {
    return 'Auto refill < $low';
  }

  @override
  String get refillingBadge => 'REFILLING';

  @override
  String get calibratedSoilLabel => 'SOIL WATER %';

  @override
  String get technicalDetailsTitle => 'Technical Details (Sensor Raw Values)';

  @override
  String get soilRawLabel => 'Soil Sensor Raw (A0)';

  @override
  String get tankRawLabel => 'Tank Sensor Raw (A1)';

  @override
  String get hysteresisBandLabel => 'Auto Watering Range';

  @override
  String get dryRunFloorLabel => 'Dry-Run Safety Cutoff';

  @override
  String get relayPin1Label => 'Irrigation Relay Pin';

  @override
  String get relayPin2Label => 'Tank Refill Relay Pin';

  @override
  String get pumpControlTitle => 'Water Pump Controls';

  @override
  String get modeAutoLabel => 'Automatic';

  @override
  String get modeAutoSub => 'Auto watering by sensor';

  @override
  String get modeManualLabel => 'Manual';

  @override
  String get modeManualSub => 'You turn ON / OFF';

  @override
  String get modeBadgeAuto => 'AUTO MODE';

  @override
  String get modeBadgeManual => 'MANUAL CONTROL';

  @override
  String get pump1Title => 'Field Irrigation Pump';

  @override
  String pump1SubAuto(int start, int stop) {
    return 'Turns ON below $start% · OFF at $stop%';
  }

  @override
  String get pump1SubManual => 'Tap button below to water crops now';

  @override
  String get pump1SubLocked => 'Locked: Tank is empty — refill tank first';

  @override
  String get pump2Title => 'Tank Refill Pump';

  @override
  String get pump2SubAuto => 'Auto refills when tank drops low';

  @override
  String get pump2SubManual => 'Tap button below to fill storage tank';

  @override
  String get turnOnWatering => 'Start Watering';

  @override
  String get turnOffWatering => 'Stop Watering';

  @override
  String get turnOnRefill => 'Start Tank Refill';

  @override
  String get turnOffRefill => 'Stop Tank Refill';

  @override
  String get pumpRunning => 'ON';

  @override
  String get pumpStopped => 'OFF';

  @override
  String get pumpLocked => 'LOCKED';

  @override
  String get dryRunBannerTitle => 'DRY-RUN PROTECTION ACTIVE';

  @override
  String dryRunBannerBody(int raw) {
    return 'Water tank is EMPTY (Raw: $raw <= 100). Field Irrigation Pump is locked out safely to prevent dry motor damage.';
  }

  @override
  String get toastConnectFirst =>
      'Connect your device or turn on Demo Mode first.';

  @override
  String get toastDryRunLocked =>
      'Safety Lock: Water tank is EMPTY! Refill the tank before starting irrigation.';

  @override
  String get toastSwitchToManual =>
      'Switch to Manual mode above to turn pumps ON or OFF yourself.';

  @override
  String get guideTitle => 'Irrigated Crop Guide';

  @override
  String get guideSubtitle =>
      'Tap any food crop to open full watering schedule, soil care, and disease prevention.';

  @override
  String get searchCropHint => 'Search irrigated crop or disease...';

  @override
  String get catAll => 'All Crops';

  @override
  String get catVegetables => 'Vegetables';

  @override
  String get catLeafy => 'Leafy Greens';

  @override
  String get catFruits => 'Fruit / Orchard Crops';

  @override
  String get waterNeedHigh => 'High Water';

  @override
  String get waterNeedModerate => 'Moderate Water';

  @override
  String get noCropsMatched => 'No crops match your search.';

  @override
  String cropThresholdsApplied(String crop, int start, int stop) {
    return 'Applied $crop thresholds ($start%–$stop%).';
  }

  @override
  String get detailAutoApplyTitle => 'Target Soil Moisture & Auto-Apply';

  @override
  String get detailCriticalDryLabel => 'Start Pump Below';

  @override
  String get detailStopTargetLabel => 'Stop Pump At';

  @override
  String get applyToControllerBtn => 'Apply to My Controller';

  @override
  String get detailScheduleTitle => 'Irrigation Schedule & Method';

  @override
  String get detailBestTimeLabel => 'Best Time to Water';

  @override
  String get detailSeedlingStage => 'Seedling Stage';

  @override
  String get detailFloweringStage => 'Flowering Stage';

  @override
  String get detailFruitingStage => 'Fruiting / Harvest Stage';

  @override
  String get detailMethodLabel => 'Recommended Method';

  @override
  String get detailSoilCareTitle => 'Soil & Nutrient Care';

  @override
  String get detailSoilDrainageLabel => 'Soil & Drainage';

  @override
  String get detailMulchLabel => 'Mulching to Retain Moisture';

  @override
  String get detailNutrientsLabel => 'Organic & NPK Feeding';

  @override
  String get detailDiseasesTitle => 'Common Diseases & Prevention';

  @override
  String get symptomsLabel => 'Early Visual Symptoms';

  @override
  String get detailCauseLabel => 'Moisture / Watering Cause';

  @override
  String get detailPreventionLabel => 'Prevention & Treatment';

  @override
  String get cropTomatoName => 'Tomato';

  @override
  String get cropTomatoBestTime =>
      'Early morning (6:00–8:30 AM) so leaves stay dry by midday';

  @override
  String get cropTomatoSeedling => 'Light root-zone watering every 1–2 days';

  @override
  String get cropTomatoFlowering =>
      'Steady irrigation every 2 days; avoid moisture stress';

  @override
  String get cropTomatoFruiting =>
      'Consistent watering every 1–2 days to prevent fruit cracking';

  @override
  String get cropTomatoMethod =>
      'Inline drip irrigation at root zone; never overhead spray';

  @override
  String get cropTomatoSoil =>
      'Well-drained loamy soil (pH 6.0–6.8); raised beds prevent root rot';

  @override
  String get cropTomatoMulch =>
      'Apply 5 cm dry straw or black silver mulch to cut evaporation by 40%';

  @override
  String get cropTomatoNutrients =>
      'Vermicompost at planting + calcium/potash top-dress at fruiting';

  @override
  String get cropTomatoD1Name => 'Early Blight (Alternaria)';

  @override
  String get cropTomatoD1Symptoms =>
      'Dark brown bull\'s-eye ring spots on lower older leaves turning yellow';

  @override
  String get cropTomatoD1Cause =>
      'Evening foliage wetting and splash from bare soil during flood watering';

  @override
  String get cropTomatoD1Remedy =>
      'Prune bottom leaves, switch strictly to morning drip, spray neem oil (3 ml/L) or copper oxychloride';

  @override
  String get cropTomatoD2Name => 'Blossom End Rot';

  @override
  String get cropTomatoD2Symptoms =>
      'Leathery black sunken patch at the bottom blossom end of green/ripening fruit';

  @override
  String get cropTomatoD2Cause =>
      'Sharp dry-to-wet moisture swings blocking calcium uptake to developing fruit';

  @override
  String get cropTomatoD2Remedy =>
      'Keep steady 45–75% moisture via automatic sensor hysteresis and supplement calcium nitrate';

  @override
  String get cropChiliName => 'Chili / Capsicum';

  @override
  String get cropChiliBestTime => 'Morning (6:30–9:00 AM)';

  @override
  String get cropChiliSeedling =>
      'Light watering every 2 days; keep top soil moist, never soggy';

  @override
  String get cropChiliFlowering =>
      'Moderate irrigation every 2–3 days; mild stress aids fruit set';

  @override
  String get cropChiliFruiting => 'Regular drip every 2 days during pod sizing';

  @override
  String get cropChiliMethod =>
      'Drip emitters or shallow furrow beside ridge (avoid stem collar flooding)';

  @override
  String get cropChiliSoil =>
      'Sandy-loam raised bed with fast drainage; intolerant of standing water';

  @override
  String get cropChiliMulch =>
      'Organic dry leaf or paddy straw mulch keeps roots cool in summer';

  @override
  String get cropChiliNutrients =>
      'FYM compost + neem cake base; balanced NPK 19:19:19 weekly fertigation';

  @override
  String get cropChiliD1Name => 'Phytophthora Root & Collar Rot';

  @override
  String get cropChiliD1Symptoms =>
      'Sudden whole-plant wilting while leaves remain green; dark water-soaked stem base';

  @override
  String get cropChiliD1Cause =>
      'Over-irrigation (>75% moisture) and stagnant water around root collar';

  @override
  String get cropChiliD1Remedy =>
      'Enforce 38–70% moisture cutoff, drain beds, drench root zone with Trichoderma viride';

  @override
  String get cropChiliD2Name => 'Leaf Curl & Thrips/Mite Complex';

  @override
  String get cropChiliD2Symptoms =>
      'Upward boat-shaped curling or crinkling of tender top leaves and stunted shoots';

  @override
  String get cropChiliD2Cause =>
      'Prolonged dry soil stress (<30%) weakens plant sap and triggers mite buildup';

  @override
  String get cropChiliD2Remedy =>
      'Maintain steady moisture, apply neem seed kernel extract (5%) or spinosad/wettable sulfur';

  @override
  String get cropOkraName => 'Okra (Bhindi)';

  @override
  String get cropOkraBestTime => 'Early morning (6:00–8:30 AM)';

  @override
  String get cropOkraSeedling =>
      'Every 3 days until seedlings reach 15 cm height';

  @override
  String get cropOkraFlowering => 'Every 2–3 days as flower buds open';

  @override
  String get cropOkraFruiting => 'Every 2 days during continuous pod harvest';

  @override
  String get cropOkraMethod =>
      'Drip line along crop row or alternate-furrow irrigation';

  @override
  String get cropOkraSoil =>
      'Fertile sandy-loam to clay-loam with good drainage (pH 6.0–7.5)';

  @override
  String get cropOkraMulch =>
      'Rice husk or dried grass mulch between rows preserves root moisture';

  @override
  String get cropOkraNutrients =>
      'Compost + Azospirillum at sowing; nitrogen split dose at 30 days';

  @override
  String get cropOkraD1Name => 'Powdery Mildew';

  @override
  String get cropOkraD1Symptoms =>
      'White flour-like patches coating upper and lower surfaces of older leaves';

  @override
  String get cropOkraD1Cause =>
      'High greenhouse humidity combined with stagnant damp soil';

  @override
  String get cropOkraD1Remedy =>
      'Keep 40–70% moisture, improve spacing/airflow, spray sour buttermilk or wettable sulfur (2 g/L)';

  @override
  String get cropOkraD2Name => 'Yellow Vein Mosaic & Wilt';

  @override
  String get cropOkraD2Symptoms =>
      'Bright yellow network of veins with dwarfed pale pods and slow growth';

  @override
  String get cropOkraD2Cause =>
      'Irregular moisture stress plus whitefly pressure in warm dry spells';

  @override
  String get cropOkraD2Remedy =>
      'Rogue infected plants early, keep steady irrigation, use yellow sticky traps and neem oil';

  @override
  String get cropBrinjalName => 'Brinjal (Eggplant)';

  @override
  String get cropBrinjalBestTime => 'Morning (6:00–9:00 AM)';

  @override
  String get cropBrinjalSeedling =>
      'Every 2–3 days for 2 weeks after transplanting';

  @override
  String get cropBrinjalFlowering => 'Every 2 days to prevent flower drop';

  @override
  String get cropBrinjalFruiting =>
      'Consistent moisture every 2 days for glossy, non-bitter fruits';

  @override
  String get cropBrinjalMethod =>
      'Drip irrigation at base or ridge-and-furrow avoiding stem contact';

  @override
  String get cropBrinjalSoil =>
      'Deep well-drained loamy soil; avoid heavy clay basins';

  @override
  String get cropBrinjalMulch =>
      'Straw mulch reduces soil splash and stabilizes soil temperature';

  @override
  String get cropBrinjalNutrients =>
      'Well-rotted compost + wood ash/potash during fruiting flushes';

  @override
  String get cropBrinjalD1Name => 'Bacterial Wilt';

  @override
  String get cropBrinjalD1Symptoms =>
      'Sudden drooping of green leaves without yellowing; white ooze in stem water test';

  @override
  String get cropBrinjalD1Cause =>
      'Warm waterlogged soil (>75%) allows soil bacteria to invade roots fast';

  @override
  String get cropBrinjalD1Remedy =>
      'Keep 42–72% moisture, apply Pseudomonas fluorescens/Trichoderma, remove wilted plants immediately';

  @override
  String get cropBrinjalD2Name => 'Phomopsis Blight & Fruit Rot';

  @override
  String get cropBrinjalD2Symptoms =>
      'Circular grey-brown leaf lesions and sunken pale-brown fruit rot';

  @override
  String get cropBrinjalD2Cause =>
      'Heavy splashing irrigation wetting lower fruits and stems';

  @override
  String get cropBrinjalD2Remedy =>
      'Use drip irrigation only, stake heavy branches off soil, apply bio-fungicide or copper spray';

  @override
  String get cropCucumberName => 'Cucumber';

  @override
  String get cropCucumberBestTime =>
      'Early morning (never leave foliage wet overnight)';

  @override
  String get cropCucumberSeedling =>
      'Light daily or alternate-day drip for shallow roots';

  @override
  String get cropCucumberFlowering =>
      'Daily moderate drip; pollination fails under dry stress';

  @override
  String get cropCucumberFruiting =>
      'Daily irrigation because fruits are 95% water and bitter if dry';

  @override
  String get cropCucumberMethod =>
      'Drip tape along trellis base with gentle flow';

  @override
  String get cropCucumberSoil =>
      'Light, humus-rich, fast-draining sandy loam on raised beds';

  @override
  String get cropCucumberMulch =>
      'Silver-black plastic or clean straw mulch prevents soil-borne fruit rot';

  @override
  String get cropCucumberNutrients =>
      'Rich compost + weekly liquid seaweed or 19:19:19 + potassium boost';

  @override
  String get cropCucumberD1Name => 'Downy Mildew';

  @override
  String get cropCucumberD1Symptoms =>
      'Angular yellow mosaic patches bounded by leaf veins with grey-purple fuzz underneath';

  @override
  String get cropCucumberD1Cause =>
      'Nighttime leaf wetness and stagnant greenhouse humidity above 80%';

  @override
  String get cropCucumberD1Remedy =>
      'Irrigate early morning only (50–80%), open greenhouse vents, spray potassium bicarbonate or neem';

  @override
  String get cropCucumberD2Name => 'Pythium Root & Cottony Leak';

  @override
  String get cropCucumberD2Symptoms =>
      'Water-soaked collapsing vines at soil line or white cottony mold on touching fruits';

  @override
  String get cropCucumberD2Cause =>
      'Over-saturated soggy beds (>85%) with poor drainage';

  @override
  String get cropCucumberD2Remedy =>
      'Trellis vines vertically, keep moisture <=80%, drench soil with Trichoderma harzianum';

  @override
  String get cropSpinachName => 'Spinach & Leafy Greens';

  @override
  String get cropSpinachBestTime => 'Early morning (6:00–8:00 AM)';

  @override
  String get cropSpinachSeedling =>
      'Gentle daily mist or light drip to prevent crusting';

  @override
  String get cropSpinachFlowering =>
      'Consistent light watering every 1–2 days to prevent early bolting';

  @override
  String get cropSpinachFruiting =>
      'Light morning irrigation before harvest keeps leaves crisp';

  @override
  String get cropSpinachMethod =>
      'Micro-sprinkler in morning or closely spaced drip lines';

  @override
  String get cropSpinachSoil =>
      'Loose, fertile silt-loam with rapid surface drainage';

  @override
  String get cropSpinachMulch =>
      'Fine compost top-dressing retains shallow surface moisture';

  @override
  String get cropSpinachNutrients =>
      'Nitrogen-rich vermicompost or cow-dung slurry every 15 days';

  @override
  String get cropSpinachD1Name => 'Damping Off & Pythium Root Rot';

  @override
  String get cropSpinachD1Symptoms =>
      'Young seedlings pinch and fall over at soil line with slimy brown stems';

  @override
  String get cropSpinachD1Cause =>
      'Standing surface water and cool soggy beds (>85%)';

  @override
  String get cropSpinachD1Remedy =>
      'Stop watering at 80%, thin crowded seedlings for airflow, apply Trichoderma bio-agent';

  @override
  String get cropSpinachD2Name => 'Cercospora Leaf Spot';

  @override
  String get cropSpinachD2Symptoms =>
      'Small circular light-tan spots with dark margins ruining market leaf quality';

  @override
  String get cropSpinachD2Cause =>
      'Late afternoon sprinkling keeping tender leaves damp overnight';

  @override
  String get cropSpinachD2Remedy =>
      'Water strictly in early morning (55–80% band) and spray diluted compost tea or neem';

  @override
  String get cropOnionName => 'Onion';

  @override
  String get cropOnionBestTime => 'Morning (6:30–9:00 AM)';

  @override
  String get cropOnionSeedling =>
      'Light watering every 2–3 days for shallow fibrous roots';

  @override
  String get cropOnionFlowering =>
      'Steady irrigation every 3 days during vegetative leaf & bulb growth';

  @override
  String get cropOnionFruiting =>
      'Reduce watering as tops fall over (stop 10 days before harvest)';

  @override
  String get cropOnionMethod =>
      'Drip tape or narrow raised-bed micro-sprinkler (early stage)';

  @override
  String get cropOnionSoil =>
      'Friable sandy-loam without hardpan; zero waterlogging tolerance';

  @override
  String get cropOnionMulch =>
      'Chopped straw keeps shallow roots cool and suppresses weeds';

  @override
  String get cropOnionNutrients =>
      'Sulfur-enriched compost + balanced NPK early; stop nitrogen at bulb maturity';

  @override
  String get cropOnionD1Name => 'Purple Blotch (Alternaria)';

  @override
  String get cropOnionD1Symptoms =>
      'Water-soaked sunken lesions on leaves turning purple with yellow halos';

  @override
  String get cropOnionD1Cause =>
      'Persistent dew/overhead watering combined with soggy beds (>75%)';

  @override
  String get cropOnionD1Remedy =>
      'Keep 45–70% moisture via drip, avoid late evening watering, spray neem or copper fungicide';

  @override
  String get cropOnionD2Name => 'Basal Bulb Rot';

  @override
  String get cropOnionD2Symptoms =>
      'Yellowing leaf tips dying back and soft watery rot at bulb base';

  @override
  String get cropOnionD2Cause =>
      'Wet soil late in bulb maturity (>70%) encourages Fusarium rot';

  @override
  String get cropOnionD2Remedy =>
      'Lower stop threshold during bulb curing, improve bed drainage, treat with Trichoderma';

  @override
  String get cropBananaName => 'Banana';

  @override
  String get cropBananaBestTime => 'Morning (6:00–10:00 AM)';

  @override
  String get cropBananaSeedling =>
      'Every 2 days around sucker base during root establishment';

  @override
  String get cropBananaFlowering =>
      'High steady drip daily/alternate-day during shooting';

  @override
  String get cropBananaFruiting =>
      'Regular heavy drip every 1–2 days for full bunch filling';

  @override
  String get cropBananaMethod =>
      'Ring-basin drip irrigation (2 emitters per plant)';

  @override
  String get cropBananaSoil =>
      'Deep, rich loamy soil with 1 m drainage depth (zero water stagnation)';

  @override
  String get cropBananaMulch =>
      'Thick banana trash & dried leaf mulch preserves high soil moisture';

  @override
  String get cropBananaNutrients =>
      'Heavy feeder: FYM + potash (MOP/wood ash) and bio-fertilizer';

  @override
  String get cropBananaD1Name => 'Panama Wilt (Fusarium)';

  @override
  String get cropBananaD1Symptoms =>
      'Oldest lower leaves turn bright yellow from margin inward and snap at petiole';

  @override
  String get cropBananaD1Cause =>
      'Acidic poorly drained basins with stagnant water (>85%)';

  @override
  String get cropBananaD1Remedy =>
      'Keep 55–80% drip moisture without flooding, apply lime + Trichoderma + Pseudomonas';

  @override
  String get cropBananaD2Name => 'Sigatoka Leaf Spot';

  @override
  String get cropBananaD2Symptoms =>
      'Pale yellow streaks on upper leaves turning dark brown/black dead patches';

  @override
  String get cropBananaD2Cause =>
      'High canopy humidity and dense unpruned suckers with wet soil';

  @override
  String get cropBananaD2Remedy =>
      'De-sucker excess shoots, remove badly spotted leaves, improve basin drainage';

  @override
  String get cropPapayaName => 'Papaya';

  @override
  String get cropPapayaBestTime => 'Early morning (6:00–8:30 AM)';

  @override
  String get cropPapayaSeedling =>
      'Light watering every 2–3 days away from main stem';

  @override
  String get cropPapayaFlowering =>
      'Steady moderate drip every 2–3 days to prevent flower drop';

  @override
  String get cropPapayaFruiting =>
      'Every 2 days in summer; reduce by half in cool or rainy weather';

  @override
  String get cropPapayaMethod =>
      'Double-ring drip placed 30–45 cm away from trunk collar';

  @override
  String get cropPapayaSoil =>
      'Very well-drained sandy-loam; even 24h waterlogging can kill roots';

  @override
  String get cropPapayaMulch =>
      'Ring mulch 15 cm outside trunk (never pile wet mulch against bark)';

  @override
  String get cropPapayaNutrients =>
      'Compost + boron/zinc micronutrients + potash for sweet fruit set';

  @override
  String get cropPapayaD1Name => 'Collar & Root Rot (Pythium)';

  @override
  String get cropPapayaD1Symptoms =>
      'Water-soaked spongy bark rot at soil line, yellowing leaves, and trunk toppling';

  @override
  String get cropPapayaD1Cause =>
      'Water pooling around stem collar (>72% moisture) during flood irrigation';

  @override
  String get cropPapayaD1Remedy =>
      'Keep strict 45–70% drip band 30 cm off trunk, mound soil for runoff, drench Bordeaux/Trichoderma';

  @override
  String get cropPapayaD2Name => 'Powdery Mildew';

  @override
  String get cropPapayaD2Symptoms =>
      'White powdery patches on leaf undersides causing premature leaf drop';

  @override
  String get cropPapayaD2Cause =>
      'Humid microclimate under dense canopy with frequent overhead misting';

  @override
  String get cropPapayaD2Remedy =>
      'Water roots only, prune dying lower petioles, spray wettable sulfur (2 g/L) or neem oil';

  @override
  String get settingsCropPresetsTitle => 'Quick Crop Presets';

  @override
  String get settingsCropPresetsSub =>
      'Tap an irrigated crop to set ideal start and stop watering levels.';

  @override
  String get settingsIrrigationTitle => 'Automatic Watering Levels';

  @override
  String get settingsIrrigationSub =>
      'Set when the field pump turns ON and turns OFF.';

  @override
  String get soilStartLabel => 'Start Watering Below';

  @override
  String get soilStopLabel => 'Stop Watering At';

  @override
  String get settingsTankTitle => 'Water Tank Refill Levels';

  @override
  String get settingsTankSub =>
      'Controls when the tank refill pump turns ON and stops.';

  @override
  String get tankLowLabel => 'Start Refill Below';

  @override
  String get tankFullLabel => 'Stop Refill At';

  @override
  String get safetyFloorNote =>
      'Safety rule: Tank raw <= 100 always locks out irrigation pump.';

  @override
  String get settingsCalibrationTitle => 'Sensor Calibration (Raw Values)';

  @override
  String get settingsCalibrationSub =>
      'Advanced setup: adjust raw sensor numbers only when replacing your soil probe.';

  @override
  String get dryRawLabel => 'Dry Air Reading (0%)';

  @override
  String get wetRawLabel => 'Submerged in Water (100%)';

  @override
  String liveCalPreview(int raw, int pct) {
    return 'Current sensor raw $raw = $pct% with these numbers';
  }

  @override
  String get serialPayloadPreview => 'COMMAND SENT TO DEVICE';

  @override
  String get resetDefaultsBtn => 'Reset Defaults';

  @override
  String get saveAndSyncBtn => 'Save & Send to Device';

  @override
  String get saveAndSyncUnsavedBtn => 'Save & Send to Device *';

  @override
  String get savedLocallyNote =>
      'Saved on phone. Connect your device to send settings.';

  @override
  String get syncedSuccessNote =>
      'Settings saved and sent to your greenhouse device!';

  @override
  String get defaultsRestoredNote =>
      'Default numbers restored. Tap \"Save & Send to Device\" to apply.';

  @override
  String get errSoilStartRange =>
      'Start Watering % must be between 5% and 90%.';

  @override
  String get errSoilStopRange => 'Stop Watering % must be between 10% and 98%.';

  @override
  String get errSoilHysteresis =>
      'Stop Watering % must be at least 5% higher than Start %.';

  @override
  String get errDryRawRange => 'Dry Raw value must be between 100 and 1023.';

  @override
  String get errWetRawRange => 'Wet Raw value must be between 0 and 900.';

  @override
  String get errCalSpan => 'Dry Raw and Wet Raw must differ by at least 50.';

  @override
  String get errTankLowRange => 'Tank Low Limit must stay above 100 (101–850).';

  @override
  String get errTankFullGap =>
      'Tank Full Limit must exceed Tank Low Limit by at least 40.';

  @override
  String get activityTabLabel => 'History';

  @override
  String get checklistTabLabel => 'Hardware Checklist';

  @override
  String get clearBtn => 'Clear';

  @override
  String get noActivityYet => 'No pump events recorded yet.';

  @override
  String get waitingSerialFrames => 'Waiting for 9600-baud serial messages...';

  @override
  String get sendSerialHint => 'Type command (e.g. MODE:MANUAL)';

  @override
  String get txBtn => 'Send';

  @override
  String get filterAll => 'All';

  @override
  String get filterRx => 'Incoming';

  @override
  String get filterTx => 'Sent';

  @override
  String get liveScroll => 'Live';

  @override
  String get pausedScroll => 'Paused';

  @override
  String get serialMonitorTitle => 'Raw Serial Monitor (Technical Debug)';

  @override
  String get checklistHeader => 'Hardware & Safety Verification Checklist';

  @override
  String get checklistSub =>
      'Check each protection item before powering your pumps so the Uno and ESP32 stay safe.';

  @override
  String checklistProgress(int done, int total) {
    return '$done of $total safety checks verified';
  }

  @override
  String get wiringDiagramTitle => 'Quick Pin & Power Summary';

  @override
  String get wiringUnoToEsp =>
      'Uno D11 (TX, 5V) -> 1kΩ -> ESP32 GPIO16 (RX2) -> 2kΩ -> GND | Uno D10 <- ESP32 GPIO17';

  @override
  String get wiringRelays =>
      'Relay 1 (Irrigation): Uno D7 (Active-LOW) | Relay 2 (Refill): Uno D8 (Active-LOW)';

  @override
  String get wiringSensors =>
      'Soil Sensor: A0 | Tank Sensor: A1 | OLED (0x3C): A4 (SDA), A5 (SCL) | Buttons: D2, D3';

  @override
  String get chkLevelShifterTitle =>
      '1kΩ + 2kΩ Voltage Divider on Uno TX -> ESP32 RX2';

  @override
  String get chkLevelShifterDesc =>
      'Steps Uno 5V TX (D11) down to 3.3V before ESP32 GPIO16 so the ESP32 UART pin is never damaged.';

  @override
  String get chkFlybackTitle => '1N4007 Flyback Diodes & Pump Capacitors';

  @override
  String get chkFlybackDesc =>
      'Place a 1N4007 diode (stripe to +) plus 100–470µF electrolytic & 0.1µF ceramic capacitors across each DC pump to stop voltage spikes from resetting the Uno or freezing the OLED.';

  @override
  String get chkExternalPowerTitle =>
      'Dedicated Pump Supply & Relay JD-VCC Isolation';

  @override
  String get chkExternalPowerDesc =>
      'Power pumps and relay coils from a separate 5V–12V supply (never Uno 5V pin), remove JD-VCC jumper for isolation, and tie GND cleanly.';

  @override
  String get chkWaterproofTitle => 'Waterproof Sensor Electronics & Probe Tips';

  @override
  String get chkWaterproofDesc =>
      'Seal the exposed top circuit board of the capacitive soil sensor (A0) with heat-shrink or conformal coating against greenhouse moisture.';

  @override
  String get chkManualButtonsTitle =>
      'Physical Field Override Buttons (D2 & D3) Verified';

  @override
  String get chkManualButtonsDesc =>
      'Optional tactile buttons wired to D2 (Pump 1 toggle) and D3 (short: Pump 2, hold 1.5s: AUTO) with GND allow manual farm control even without your phone.';

  @override
  String get actInitialized =>
      'App ready. Connect Bluetooth or Wi-Fi, or enable Demo Mode.';

  @override
  String get actDemoStarted => 'Demo Mode started (simulated farm hardware).';

  @override
  String get actDemoStopped => 'Demo Mode stopped.';

  @override
  String actConnected(String name, int baud) {
    return 'Connected to $name ($baud baud).';
  }

  @override
  String actConnecting(String name) {
    return 'Connecting to $name...';
  }

  @override
  String get actDisconnected => 'Disconnected from controller.';

  @override
  String actPump1On(int soilPct) {
    return 'Field Irrigation Pump turned ON (Soil: $soilPct%)';
  }

  @override
  String actPump1Off(int soilPct) {
    return 'Field Irrigation Pump turned OFF (Soil: $soilPct%)';
  }

  @override
  String actPump2On(int tankRaw) {
    return 'Tank Refill Pump turned ON (Tank Raw: $tankRaw)';
  }

  @override
  String actPump2Off(int tankRaw) {
    return 'Tank Refill Pump turned OFF (Tank Raw: $tankRaw)';
  }

  @override
  String actDryRunLocked(int tankRaw) {
    return 'SAFETY LOCK: Water tank EMPTY (Raw: $tankRaw) — Irrigation pump stopped.';
  }

  @override
  String actDryRunCleared(int tankRaw) {
    return 'Water tank refilled (Raw: $tankRaw) — Dry-run lock cleared.';
  }

  @override
  String actModeChanged(String mode) {
    return 'Control mode switched to $mode.';
  }

  @override
  String actThresholdsSynced(int start, int stop, int low, int full) {
    return 'Synced watering limits (Soil $start%–$stop%, Tank $low–$full).';
  }

  @override
  String get actThresholdsSavedLocal =>
      'Saved watering limits on phone (connect device to sync).';

  @override
  String get actBlockedPump1 =>
      'Blocked irrigation start: Water tank is EMPTY (<= 100).';

  @override
  String get actAckCfg =>
      'Device confirmed: Watering thresholds saved to memory.';

  @override
  String get actAckCal =>
      'Device confirmed: Sensor calibration saved to memory.';

  @override
  String actAckMode(String mode) {
    return 'Device confirmed: Switched to $mode mode.';
  }

  @override
  String actAckPump(String detail) {
    return 'Device confirmed: $detail';
  }

  @override
  String actControllerErr(String code) {
    return 'Device warning: $code';
  }

  @override
  String get actStaleCleared =>
      'No live reading for over 4 seconds — cleared old numbers.';

  @override
  String actScenarioApplied(String label) {
    return 'Test scenario applied: $label';
  }

  @override
  String get detailBotanicalTitle => 'Botanical & Soil Taxonomy';

  @override
  String get detailScientificLabel => 'Scientific Name';

  @override
  String get detailFamilyLabel => 'Botanical Family';

  @override
  String get detailLifeCycleLabel => 'Life Cycle';

  @override
  String get detailHarvestLabel => 'Harvest Cycle';

  @override
  String get lifeCycleAnnual => 'Annual';

  @override
  String get lifeCycleBiennial => 'Biennial Crop';

  @override
  String get lifeCyclePerennial => 'Perennial';

  @override
  String harvestDaysFormat(String days) {
    return '$days days';
  }

  @override
  String get detailEnvSoilTitle => 'Environment & Soil Probe Guide';

  @override
  String get detailMoistureTargetMetric => 'Soil Moisture';

  @override
  String get detailProbeDepthMetric => 'Probe Depth';

  @override
  String get detailTempRangeMetric => 'Optimal Temp';

  @override
  String get detailAirHumidityMetric => 'Air Humidity';

  @override
  String get detailIdealPhMetric => 'Ideal Soil pH';

  @override
  String get detailTextureSalinityMetric => 'Soil & Salinity';

  @override
  String get detailSunlightMetric => 'Daily Sunlight';

  @override
  String sunlightHoursFormat(String hours) {
    return '$hours hrs/day';
  }

  @override
  String get salinityLow => 'Low Salt Tol.';

  @override
  String get salinityModerate => 'Mod. Salt Tol.';

  @override
  String get salinityHigh => 'High Salt Tol.';

  @override
  String get detailFaoScheduleTitle => 'FAO-56 Stage Irrigation Table';

  @override
  String get detailSeasonalWaterLabel => 'Seasonal Water';

  @override
  String get detailDepletionFactorLabel => 'Depletion Trigger (p)';

  @override
  String depletionTriggerValue(int pct) {
    return '$pct% TAW limit';
  }

  @override
  String get stageInitialTitle => 'Initial / Establishment';

  @override
  String get stageMidTitle => 'Mid-Season (Flowering & Fruit)';

  @override
  String get stageLateTitle => 'Late / Ripening';

  @override
  String get kcFactorLabel => 'Kc';

  @override
  String get stageTargetMoistureLabel => 'Target Moisture';

  @override
  String get riskOverWatering => 'Over-Watering Risk';

  @override
  String get riskIrregularMoisture => 'Irregular Moisture';

  @override
  String get riskFungalBacterial => 'Fungal / Bacterial';

  @override
  String get cropTomatoTexture => 'Well-Drained Loam';

  @override
  String get cropChiliTexture => 'Sandy Loam';

  @override
  String get cropOkraTexture => 'Deep Loamy Soil';

  @override
  String get cropBrinjalTexture => 'Fertile Silt Loam';

  @override
  String get cropCucumberTexture => 'Rich Organic Loam';

  @override
  String get cropSpinachTexture => 'Moist Fertile Loam';

  @override
  String get cropOnionTexture => 'Friable Sandy Loam';

  @override
  String get cropBananaTexture => 'Deep Alluvial Loam';

  @override
  String get cropPapayaTexture => 'Drained Red Loam';

  @override
  String get cropTomatoD3Name => 'Fusarium Wilt';

  @override
  String get cropTomatoD3Symptoms =>
      'Lower leaves yellow on one side first, brown stem sap vessels, midday wilt';

  @override
  String get cropTomatoD3Cause =>
      'Warm waterlogged root zone (>80% moisture) lets soil fungus enter roots';

  @override
  String get cropTomatoD3Remedy =>
      'Keep steady 45–75% drip moisture, avoid ponding, drench Trichoderma viride';

  @override
  String get cropChiliD3Name => 'Anthracnose (Fruit Dieback)';

  @override
  String get cropChiliD3Symptoms =>
      'Sunken dark concentric rings on green or ripening red chili pods';

  @override
  String get cropChiliD3Cause =>
      'Overhead sprinkler splash in humid canopy spreading spores across fruits';

  @override
  String get cropChiliD3Remedy =>
      'Water at root zone only in morning, remove rotted pods, spray neem or copper';

  @override
  String get cropOkraD3Name => 'Root-Knot & Basal Rot';

  @override
  String get cropOkraD3Symptoms =>
      'Patchy stunted yellow plants with swollen root knots dying rapidly after watering';

  @override
  String get cropOkraD3Cause =>
      'Persistently soaked root zone (>80%) damages root tips and feeds soil pathogens';

  @override
  String get cropOkraD3Remedy =>
      'Raise beds for runoff, maintain 45–75% cycle, mix neem cake and bio-agent';

  @override
  String get cropBrinjalD3Name => 'Blossom Drop & Little Leaf';

  @override
  String get cropBrinjalD3Symptoms =>
      'Buds and flowers drop early or cluster into tiny pale stunted shoots';

  @override
  String get cropBrinjalD3Cause =>
      'Erratic dry-to-flood irrigation shocks during hot flowering periods';

  @override
  String get cropBrinjalD3Remedy =>
      'Keep uniform 45–75% drip schedule, apply straw mulch, remove infected shoots';

  @override
  String get cropCucumberD3Name => 'Bitter Fruit & Blossom Abort';

  @override
  String get cropCucumberD3Symptoms =>
      'Dark bitter tips on cucumbers or yellowing baby fruits shriveling mid-vine';

  @override
  String get cropCucumberD3Cause =>
      'Moisture depletion beyond FAO p=50% threshold during rapid fruit swell';

  @override
  String get cropCucumberD3Remedy =>
      'Keep moisture strictly in 55–80% band with morning drip and steady calcium/potash';

  @override
  String get cropSpinachD3Name => 'Early Bolting & Tip Burn';

  @override
  String get cropSpinachD3Symptoms =>
      'Plants shoot seed stalks early and crisp brown burn appears along leaf edges';

  @override
  String get cropSpinachD3Cause =>
      'Shallow feeder roots (20–35 cm) drying out past FAO p=20% limit in midday heat';

  @override
  String get cropSpinachD3Remedy =>
      'Keep top 25 cm cool in 60–85% range with frequent light morning irrigations';

  @override
  String get cropOnionD3Name => 'Bulb Splitting & Tip Dieback';

  @override
  String get cropOnionD3Symptoms =>
      'Split double bulbs, dry burnt leaf tips, and uneven neck thickness';

  @override
  String get cropOnionD3Cause =>
      'Sudden heavy irrigation after letting dry shallow bulbs stress past 30% p-limit';

  @override
  String get cropOnionD3Remedy =>
      'Irrigate steadily every 2–3 days at 40–65%, then taper gently 15 days pre-harvest';

  @override
  String get cropBananaD3Name => 'Choke-Throat & Bunch Stress';

  @override
  String get cropBananaD3Symptoms =>
      'Bunch emerges jammed inside pseudostem or fingers remain short and thin';

  @override
  String get cropBananaD3Cause =>
      'Root-zone moisture deficit (>35% TAW depletion) during shooting stage';

  @override
  String get cropBananaD3Remedy =>
      'Hold steady 60–85% basin moisture with drip + thick trash mulch year-round';

  @override
  String get cropPapayaD3Name => 'Waterlog Chlorosis & Flower Drop';

  @override
  String get cropPapayaD3Symptoms =>
      'Entire crown turns pale yellow and female flowers drop within days of heavy rain/irrigation';

  @override
  String get cropPapayaD3Cause =>
      'Papaya roots lack oxygen quickly in wet soil (>72%), halting nutrient uptake';

  @override
  String get cropPapayaD3Remedy =>
      'Maintain 45–70% ring-drip outside trunk zone on mounded beds with drainage trenches';

  @override
  String get cloudConnectChipTitle => 'Cloud';

  @override
  String get cloudConnectChipSub => 'Internet / MQTT';

  @override
  String get wifiLocalSub => 'Local LAN / AP';

  @override
  String connectedViaCloud(String deviceId) {
    return 'Connected via Cloud • $deviceId';
  }

  @override
  String get cloudDeviceOnlineBadge => 'Controller Online';

  @override
  String get cloudDeviceOfflineBadge => 'Controller Offline (LWT)';

  @override
  String get cloudSheetTitle => 'Connect via Cloud Internet (MQTT)';

  @override
  String get cloudSheetSubtitle =>
      'Control pumps and monitor soil from anywhere over 4G/5G or home Wi-Fi.';

  @override
  String get mqttBrokerLabel => 'MQTT Broker Host';

  @override
  String get mqttDeviceIdLabel => 'Controller Device ID';

  @override
  String get mqttUseTlsLabel => 'Use TLS Security (Port 8883)';

  @override
  String get mqttUserLabel => 'Username (optional)';

  @override
  String get mqttPassLabel => 'Password (optional)';

  @override
  String get connectCloudBtn => 'Connect Cloud MQTT';

  @override
  String get invalidMqttConfig =>
      'Enter a valid MQTT broker host, port, and device ID.';

  @override
  String get espProvisionTitle => 'Configure ESP32 Router & Cloud';

  @override
  String get espProvisionSub =>
      'Push farm router Wi-Fi + MQTT broker details over BLE or Local Wi-Fi into ESP32 NVS memory.';

  @override
  String get routerSsidLabel => 'Farm Wi-Fi Router Name (SSID)';

  @override
  String get routerPassLabel => 'Router Password';

  @override
  String get sendToEsp32Btn => 'Save to ESP32 Memory';

  @override
  String get provisionRequiresLocal =>
      'Connect via Bluetooth or Local Wi-Fi first to push router settings to ESP32.';

  @override
  String get invalidProvisionInput =>
      'Enter Wi-Fi SSID, MQTT broker host, and device ID.';

  @override
  String get wifiSavedFeedback => 'Sent Wi-Fi & Cloud config to ESP32 bridge!';

  @override
  String get weatherCardTitle => 'Farm Weather & FAO ET₀';

  @override
  String get weatherOfflineHint =>
      'Connect internet for live temperature, rain probability, and FAO-56 ET₀.';

  @override
  String get weatherRefreshBtn => 'Refresh';

  @override
  String get weatherEt0Label => 'Today ET₀';

  @override
  String get weatherRain12hLabel => '12h Rain Risk';

  @override
  String get rainSkipBannerTitle => 'Rain Forecast — Skip Manual Watering';

  @override
  String rainSkipBannerBody(int prob, String mm) {
    return '$prob% rain chance ($mm mm expected in 12h). Pause manual watering to save water and prevent root rot.';
  }

  @override
  String get farmLocationTitle => 'Farm Weather Location';

  @override
  String get changeLocationBtn => 'Change Location';

  @override
  String get locationLatLabel => 'Latitude';

  @override
  String get locationLonLabel => 'Longitude';

  @override
  String get locationNameLabel => 'Farm / Village Name';

  @override
  String get saveLocationBtn => 'Save Location';

  @override
  String get historyChartsTitle => 'Soil & Tank Trend History';

  @override
  String get historyWindow24h => '24 Hours';

  @override
  String get historyWindow7d => '7 Days';

  @override
  String get historySoilSeries => 'Soil Moisture %';

  @override
  String get historyTankSeries => 'Tank Level %';

  @override
  String get historyEmptyMsg =>
      'No trend points recorded yet — live readings save automatically.';

  @override
  String historySamplesCount(int count) {
    return '$count readings';
  }

  @override
  String get stageDevTitle => 'Crop Development';

  @override
  String get cropwatParamsTitle => 'FAO CROPWAT Irrigation Parameters';

  @override
  String cropwatDaysSuffix(int days) {
    return '$days d';
  }

  @override
  String get cropwatDailyEtcLabel => 'ETc / day';

  @override
  String get cropwatTawLabel => 'TAW (mm/m)';

  @override
  String get cropwatRawLabel => 'RAW (mm)';

  @override
  String get cropwatKyLabel => 'Yield Factor (Ky)';

  @override
  String get cropwatMaxRootLabel => 'Max Root Zr';

  @override
  String get cropwatEffLabel => 'Method Eff.';

  @override
  String get calcTitle => 'Field Water & Pump Runtime Calculator';

  @override
  String get calcPlotAreaLabel => 'Plot Area (m²)';

  @override
  String get calcPumpFlowLabel => 'Pump Flow Rate (L/min)';

  @override
  String calcEt0SourceLive(String et0) {
    return 'Live Open-Meteo ET₀: $et0 mm/day';
  }

  @override
  String get calcEt0SourceOffline => 'Weather ET₀ Estimate (mm/day)';

  @override
  String get calcEt0Cool => 'Cool 3.5';

  @override
  String get calcEt0Moderate => 'Mod 5.0';

  @override
  String get calcEt0Hot => 'Hot 6.8';

  @override
  String get calcDailyLitersLabel => 'Daily Water';

  @override
  String get calcRuntimeLabel => 'Pump Runtime / Cycle';

  @override
  String get calcIntervalLabel => 'Water Every';

  @override
  String calcLitersUnit(String liters) {
    return '$liters L/day';
  }

  @override
  String calcMinutesUnit(String mins) {
    return '$mins min';
  }

  @override
  String calcDaysUnit(String days) {
    return '$days days';
  }

  @override
  String get advisoryPanelTitle => 'Online Live Advisory & Extended Agronomy';

  @override
  String get advisoryOfflineNote =>
      'Connect internet once to fetch live pest risk, seasonal NPK splits & harvest tips (cached offline afterwards).';

  @override
  String get advisoryLoading =>
      'Checking hyperlocal weather risk & crop advisory...';

  @override
  String get advisoryRefreshBtn => 'Refresh Live Advice';

  @override
  String get advisoryFertigationLabel => 'NPK Fertigation Plan';

  @override
  String get advisoryCompanionLabel => 'Companion & Harvest Notes';

  @override
  String get advisoryBotanicalLabel => 'Botanical Reference';

  @override
  String get tapPhotoZoomHint => 'Tap photo to inspect';

  @override
  String get settingsAppearanceTitle => 'App Appearance';

  @override
  String get settingsAppearanceSub =>
      'Use sunny outdoor Light mode, low-glare Dark mode, or match phone settings.';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeQuickToggleTooltip => 'Switch Theme';

  @override
  String get tankShortLabel => 'Tank';

  @override
  String get waitingTelemetryBeforePump =>
      'Waiting for live sensor reading before manual pump control.';

  @override
  String get refreshTooltip => 'Refresh & Reconnect';

  @override
  String get openWifiSettingsBtn => 'Open Phone Wi-Fi Settings';

  @override
  String get autoReconnectTitle => 'Auto-Reconnect Link';

  @override
  String get autoReconnectSub =>
      'Automatically retry Bluetooth or Wi-Fi when the signal drops unexpectedly.';

  @override
  String reconnectingStatus(int attempt, int maxAttempts) {
    return 'Reconnecting ($attempt/$maxAttempts)...';
  }

  @override
  String get wifiConnectHintManual =>
      'Join Wi-Fi \"AgroPulse-AP\" (password: 12345678) in phone settings first if auto-join fails.';

  @override
  String get catFieldCrops => 'Field Crops';

  @override
  String get selfHealingStatus => 'Reconnecting / Refreshing...';

  @override
  String get fixRetryBtn => 'Fix / Retry';

  @override
  String get howToFixBtn => 'Help';

  @override
  String get closeBtn => 'Close';

  @override
  String get deleteBtn => 'Delete';

  @override
  String get errHelpHeader => 'HOW TO FIX';

  @override
  String get errHelpWifiTitle => 'Wi-Fi Bridge Unreachable';

  @override
  String get errHelpWifiSummary =>
      'The app could not reach your ESP32 over local Wi-Fi or internet cloud.';

  @override
  String get errHelpWifiStep1 =>
      'Verify the ESP32 is powered on and close enough to your phone.';

  @override
  String get errHelpWifiStep2 =>
      'Open Phone Wi-Fi Settings and join \"AgroPulse-AP\" (password: 12345678).';

  @override
  String get errHelpWifiStep3 =>
      'Confirm IP is 192.168.4.1 and Port is 8888, then tap Fix / Retry.';

  @override
  String get errHelpBtTitle => 'Bluetooth Disconnected';

  @override
  String get errHelpBtSummary =>
      'Bluetooth link to AgroPulse-ESP32 or HC-05 dropped or was out of range.';

  @override
  String get errHelpBtStep1 =>
      'Keep Bluetooth turned ON and stay within 8–10 meters of the controller box.';

  @override
  String get errHelpBtStep2 =>
      'Ensure Android Nearby Devices / Location permission is allowed for AgroPulse IoT.';

  @override
  String get errHelpBtStep3 =>
      'Tap Fix / Retry or re-select \"AgroPulse-ESP32\" from the Bluetooth scanner.';

  @override
  String get errHelpDryRunTitle => 'Tank Empty — Dry-Run Safety Lock';

  @override
  String get errHelpDryRunSummary =>
      'Field Irrigation Pump (D7) is locked OFF to prevent motor overheating when tank ADC <= 100.';

  @override
  String get errHelpDryRunStep1 =>
      'Refill your main water storage tank until water covers the A1 level probe (ADC > 120).';

  @override
  String get errHelpDryRunStep2 =>
      'If Pump 2 (Refill) is wired, wait in AUTO mode or switch to MANUAL to turn ON Pump 2.';

  @override
  String get errHelpDryRunStep3 =>
      'Check A1 level probe wires if the tank is visibly full but reading stays <= 100.';

  @override
  String get errHelpStaleTitle => 'No Live Sensor Data Received';

  @override
  String get errHelpStaleSummary =>
      'No valid DATA frame arrived from Arduino Uno in over 4 seconds.';

  @override
  String get errHelpStaleStep1 =>
      'Tap the Refresh button or Fix / Retry to request a fresh sensor frame.';

  @override
  String get errHelpStaleStep2 =>
      'Check Uno D10/D11 wiring to ESP32 GPIO17/GPIO16 (and the 1k/2k voltage divider).';

  @override
  String get errHelpStaleStep3 =>
      'Confirm Arduino Uno & ESP32 share a common GND and both boards have stable 5V power.';

  @override
  String get errHelpTimeoutTitle => 'Pump / Settings Command Timed Out';

  @override
  String get errHelpTimeoutSummary =>
      'The button command took too long to transmit over the wireless link.';

  @override
  String get errHelpTimeoutStep1 =>
      'Switch mode to MANUAL first if turning pumps ON or OFF from your phone.';

  @override
  String get errHelpTimeoutStep2 =>
      'Tap Fix / Retry to refresh the wireless socket/GATT link cleanly.';

  @override
  String get errHelpTimeoutStep3 =>
      'Move closer to ESP32 or switch between Wi-Fi and Bluetooth if signal is noisy.';

  @override
  String get addCustomCropBtn => 'Add Crop';

  @override
  String get addCustomCropTitle => 'Add Custom Crop';

  @override
  String get editCustomCropTitle => 'Edit Custom Crop';

  @override
  String get customCropBadge => 'Custom';

  @override
  String get customCropNameLabel => 'Crop Name';

  @override
  String get customCropNameHint => 'e.g., Strawberry, Coriander, Turmeric';

  @override
  String get customCropCategoryLabel => 'Crop Category';

  @override
  String get customCropNotesLabel =>
      'Irrigation, Soil Depth & Disease Notes (Optional)';

  @override
  String get customCropNotesHint =>
      'e.g., Probe 25 cm deep; drip every morning for 15 min';

  @override
  String get saveCustomCropBtn => 'Save Custom Crop';

  @override
  String get customCropNameRequired => 'Please enter a crop name.';

  @override
  String get customCropHysteresisErr =>
      'Stop % must be at least 5% higher than Start % to protect the pump.';

  @override
  String get deleteCustomCropTitle => 'Delete Custom Crop?';

  @override
  String deleteCustomCropMsg(String name) {
    return 'Remove \"$name\" from your offline Plant Guide and presets?';
  }

  @override
  String get customCropDefaultBestTime =>
      'Early morning (6–9 AM) for lower evaporation';

  @override
  String customCropDefaultFlowering(String band) {
    return 'Keep steady $band moisture during flowering & fruit set';
  }

  @override
  String customCropDefaultFruiting(String band) {
    return 'Avoid sharp wet-dry cycles; maintain $band until maturity';
  }

  @override
  String get customCropDefaultMethod =>
      'Root-zone drip irrigation with surface mulch';

  @override
  String get customCropDefaultTexture => 'Well-Drained Loam';

  @override
  String get customCropDefaultSoil =>
      'Loosen top 25 cm root bed and avoid standing water after rain.';

  @override
  String get customCropDefaultMulch =>
      'Apply 5 cm organic straw or dry leaves to reduce soil heat & moisture loss.';

  @override
  String get customCropDefaultNutrients =>
      'Enrich with compost/FYM and split balanced NPK through drip lines.';

  @override
  String get customCropD1Name => 'Root Rot / Waterlogging Stress';

  @override
  String get customCropD1Symptoms =>
      'Lower leaves yellow cleanly and plants wilt softly despite wet soil';

  @override
  String customCropD1Cause(int stopPct) {
    return 'Running irrigation consistently above $stopPct% saturates root air pockets';
  }

  @override
  String customCropD1Remedy(int startPct, int stopPct) {
    return 'Use controller automation between $startPct%–$stopPct% and improve bed drainage';
  }

  @override
  String get customCropD2Name => 'Moisture-Deficit Leaf Curl & Wilt';

  @override
  String get customCropD2Symptoms =>
      'Leaf margins roll inward at noon and blossoms/shoots slow down';

  @override
  String customCropD2Cause(int startPct) {
    return 'Soil dropping well below $startPct% under peak afternoon sunlight';
  }

  @override
  String customCropD2Remedy(int startPct, int stopPct) {
    return 'Apply thresholds ($startPct%–$stopPct%) to Uno and mulch the root zone';
  }

  @override
  String get customCropD3Name => 'Fungal Leaf Spot / Powdery Mildew';

  @override
  String get customCropD3Symptoms =>
      'Brown circular spots or white powdery coating on mature foliage';

  @override
  String get customCropD3Cause =>
      'Evening overhead watering that leaves foliage damp overnight';

  @override
  String get customCropD3Remedy =>
      'Water strictly at soil root zone in morning and prune crowded lower leaves';

  @override
  String get helpCenterTitle => 'Troubleshooting & Bug Report';

  @override
  String get helpCenterSub =>
      'Tap a common issue for step-by-step fixes, or send diagnostics to support.';

  @override
  String get helpTopicWifi => 'Wi-Fi Issue';

  @override
  String get helpTopicBluetooth => 'Bluetooth Drop';

  @override
  String get helpTopicDryRun => 'Tank Empty Lock';

  @override
  String get helpTopicNoData => 'No Sensor Data';

  @override
  String get helpTopicButtons => 'Buttons / Timeout';

  @override
  String get reportBugBtn => 'Report a Bug / Send Diagnostics';

  @override
  String get bugReportTitle => 'Report a Bug';

  @override
  String get bugReportSub =>
      'Recent serial frames, app language, active transport, and error status are attached automatically.';

  @override
  String get bugCategoryLabel => 'Issue Category';

  @override
  String get bugCatButtons => 'Button not working';

  @override
  String get bugCatConnectivity => 'Wi-Fi / Bluetooth issue';

  @override
  String get bugCatSensors => 'Wrong sensor reading';

  @override
  String get bugCatUiCrash => 'App crash / UI issue';

  @override
  String get bugCatOther => 'Other';

  @override
  String get bugDescLabel => 'What happened? (Optional)';

  @override
  String get bugDescHint =>
      'e.g., Tapped Manual Pump 1 on Wi-Fi and nothing changed';

  @override
  String get bugDiagnosticsPreviewLabel => 'ATTACHED DIAGNOSTIC SUMMARY';

  @override
  String get copyReportBtn => 'Copy Report';

  @override
  String get shareReportBtn => 'Share Report';

  @override
  String get bugReportCopiedMsg => 'Diagnostic bug report copied to clipboard.';

  @override
  String get bugReportShareFallbackMsg =>
      'Share menu unavailable — report copied to clipboard instead.';

  @override
  String get aboutTagline =>
      'Smart Irrigation · Healthy Crops · Better Tomorrow';

  @override
  String get cropPotatoName => 'Potato';

  @override
  String get cropPotatoBestTime => 'Cool morning (6–9 AM); light ridging';

  @override
  String get cropPotatoSeedling =>
      'Light furrow/drip moisture until sprout emergence (Day 1–25)';

  @override
  String get cropPotatoFlowering =>
      'Peak uniform tuber initiation drip every 3–4 days (55–80%)';

  @override
  String get cropPotatoFruiting =>
      'Stop watering 10–12 days pre-harvest to cure skin';

  @override
  String get cropPotatoMethod =>
      'Drip on raised ridges or light alternate furrows';

  @override
  String get cropPotatoTexture => 'Loose Sandy Loam';

  @override
  String get cropPotatoSoil =>
      'Loose deep beds (pH 5.5–6.5); never let water pool in ridges.';

  @override
  String get cropPotatoMulch =>
      '5 cm paddy straw between ridges keeps tuber zone cool.';

  @override
  String get cropPotatoNutrients =>
      'Basal P/K + split N & SOP potash at Day 25 and Day 45.';

  @override
  String get cropPotatoD1Name => 'Late Blight (Phytophthora)';

  @override
  String get cropPotatoD1Symptoms =>
      'Water-soaked dark green/brown patches on leaf tips with white mold underneath';

  @override
  String get cropPotatoD1Cause =>
      'Humid foliage (>80% RH) & wet nights caused by evening irrigation';

  @override
  String get cropPotatoD1Remedy =>
      'Water only via morning drip, earth up ridges, spray copper fungicide';

  @override
  String get cropPotatoD2Name => 'Black Scurf & Stem Rot';

  @override
  String get cropPotatoD2Symptoms =>
      'Brown sunken stem lesions and black crust specks on harvested tubers';

  @override
  String get cropPotatoD2Cause =>
      'Waterlogged ridges keeping soil moisture >82% for several days';

  @override
  String get cropPotatoD2Remedy =>
      'Keep 55–80% drip cycle, open furrow outlets, treat seed with Trichoderma';

  @override
  String get cropPotatoD3Name => 'Hollow Heart & Knobby Tubers';

  @override
  String get cropPotatoD3Symptoms =>
      'Cracked, bumpy tubers with empty brown cavities inside center';

  @override
  String get cropPotatoD3Cause =>
      'Dry soil shock (<45%) followed by heavy flood irrigation during bulking';

  @override
  String get cropPotatoD3Remedy =>
      'Use AUTO hysteresis 55–80% so tuber growth stays uniform';

  @override
  String get cropCabbageName => 'Cabbage';

  @override
  String get cropCabbageBestTime => 'Early morning (6–9 AM) for firm heads';

  @override
  String get cropCabbageSeedling =>
      'Light daily root wetting for 15–25 days post-transplant';

  @override
  String get cropCabbageFlowering =>
      'Keep steady 55–80% during leaf-cupping & head filling';

  @override
  String get cropCabbageFruiting =>
      'Avoid sudden heavy rain/watering on tight heads or heads split';

  @override
  String get cropCabbageMethod => 'Micro-drip lines along twin rows (60x45 cm)';

  @override
  String get cropCabbageTexture => 'Fertile Clay-Loam';

  @override
  String get cropCabbageSoil =>
      'Firm moisture-holding loam (pH 6.0–7.0) with good furrow drainage.';

  @override
  String get cropCabbageMulch =>
      'Organic grass/leaf mulch reduces stem evaporation by 25%.';

  @override
  String get cropCabbageNutrients =>
      'Weekly 19:19:19 + calcium nitrate; add boron 0.15% at cupping.';

  @override
  String get cropCabbageD1Name => 'Black Rot (Xanthomonas)';

  @override
  String get cropCabbageD1Symptoms =>
      'Yellow V-shaped dead patches at leaf margins with blackened leaf veins';

  @override
  String get cropCabbageD1Cause =>
      'Overhead sprinkler splash carrying bacteria from soil to wet leaves';

  @override
  String get cropCabbageD1Remedy =>
      'Irrigate strictly at soil via drip, remove yellow lower leaves, neem spray';

  @override
  String get cropCabbageD2Name => 'Clubroot & Damping-Off';

  @override
  String get cropCabbageD2Symptoms =>
      'Wilted purple-tinted seedlings with swollen club-shaped roots';

  @override
  String get cropCabbageD2Cause =>
      'Standing water in acidic wet soil (>82%) around shallow feeder roots';

  @override
  String get cropCabbageD2Remedy =>
      'Keep 55–80% drip cycle, check pH 6.5–7.0, drench Trichoderma';

  @override
  String get cropCabbageD3Name => 'Head Splitting & Tip Burn';

  @override
  String get cropCabbageD3Symptoms =>
      'Mature tight cabbage heads split open radially after irrigation';

  @override
  String get cropCabbageD3Cause =>
      'Letting soil dry <45% then flooding suddenly past 80%';

  @override
  String get cropCabbageD3Remedy =>
      'Hold steady 55–80% range via Uno automation and harvest heads promptly';

  @override
  String get cropCauliflowerName => 'Cauliflower';

  @override
  String get cropCauliflowerBestTime =>
      'Cool morning (6–9 AM); never wet open curds late evening';

  @override
  String get cropCauliflowerSeedling =>
      'Steady light moisture (55–75%) during root establishment';

  @override
  String get cropCauliflowerFlowering =>
      'Even 55–78% irrigation during curd initiation & white swell';

  @override
  String get cropCauliflowerFruiting =>
      'Avoid flooding tight white curds; blanch outer leaves softly';

  @override
  String get cropCauliflowerMethod =>
      'Drip on raised ridges; zero overhead spray after curd appears';

  @override
  String get cropCauliflowerTexture => 'Rich Well-Drained Loam';

  @override
  String get cropCauliflowerSoil =>
      'Deep organic loam (pH 6.0–7.0) with strict ridge drainage.';

  @override
  String get cropCauliflowerMulch =>
      'Dry leaf/straw mulch stabilizes root heat at curd set.';

  @override
  String get cropCauliflowerNutrients =>
      'Balanced NPK + calcium nitrate + trace boron & molybdenum.';

  @override
  String get cropCauliflowerD1Name => 'Curd Brown Rot & Hollow Stem';

  @override
  String get cropCauliflowerD1Symptoms =>
      'Rust-brown water-soaked curd spots and bitter brownish center cavity';

  @override
  String get cropCauliflowerD1Cause =>
      'Moisture fluctuations blocking boron uptake during rapid curd growth';

  @override
  String get cropCauliflowerD1Remedy =>
      'Maintain steady 50–75% drip cycle and foliar spray borax 0.2%';

  @override
  String get cropCauliflowerD2Name => 'Downy Mildew on Curds';

  @override
  String get cropCauliflowerD2Symptoms =>
      'Yellow angular leaf spots and black speckles beneath snowy curds';

  @override
  String get cropCauliflowerD2Cause =>
      'Nighttime canopy humidity from late afternoon irrigation';

  @override
  String get cropCauliflowerD2Remedy =>
      'Irrigate strictly before 9 AM, space rows cleanly, avoid wet foliage';

  @override
  String get cropCauliflowerD3Name => 'Buttoning (Tiny Undersized Curds)';

  @override
  String get cropCauliflowerD3Symptoms =>
      'Plants produce tiny coin-sized premature heads with weak leaf cover';

  @override
  String get cropCauliflowerD3Cause =>
      'Early water stress (<40%) shocking young roots in weeks 2–4';

  @override
  String get cropCauliflowerD3Remedy =>
      'Keep continuous 50–75% schedule right from transplanting Day 1';

  @override
  String get cropCarrotName => 'Carrot';

  @override
  String get cropCarrotBestTime => 'Early morning (6–9 AM) light uniform soak';

  @override
  String get cropCarrotSeedling =>
      'Gentle fine mist/drip to keep top 5 cm moist for germination';

  @override
  String get cropCarrotFlowering =>
      'Steady 45–70% moisture for straight long taproot swell';

  @override
  String get cropCarrotFruiting =>
      'Cut water 5–7 days before harvest to boost sweetness and crunch';

  @override
  String get cropCarrotMethod =>
      'Close-spaced drip tape on soft stone-free raised beds';

  @override
  String get cropCarrotTexture => 'Deep Loose Sandy Loam';

  @override
  String get cropCarrotSoil =>
      'Work soil 35 cm deep cleanly; hard clods cause forked roots.';

  @override
  String get cropCarrotMulch =>
      'Thin straw mulch protects sprouting seeds from crusting.';

  @override
  String get cropCarrotNutrients =>
      'Balanced P at sowing + potash during swell; avoid fresh manure.';

  @override
  String get cropCarrotD1Name => 'Root Splitting & Cracking';

  @override
  String get cropCarrotD1Symptoms =>
      'Deep vertical splits running down the side of orange taproots';

  @override
  String get cropCarrotD1Cause =>
      'Dry soil (<35%) suddenly soaked heavily >75% during root enlargement';

  @override
  String get cropCarrotD1Remedy =>
      'Lock Uno settings cleanly at 45–70% so soil moisture stays even';

  @override
  String get cropCarrotD2Name => 'Root-Knot Nematodes (Galls & Forking)';

  @override
  String get cropCarrotD2Symptoms =>
      'Hairy beaded knots along tiny roots and stubby forked carrots';

  @override
  String get cropCarrotD2Cause =>
      'Continuously soggy warm beds (>75%) multiplying nematodes';

  @override
  String get cropCarrotD2Remedy =>
      'Apply neem cake before sowing, keep 45–70% moisture, rotate crops';

  @override
  String get cropCarrotD3Name => 'Alternaria Leaf Blight';

  @override
  String get cropCarrotD3Symptoms =>
      'Dark brown yellow-halo spots curling feathery tops brown';

  @override
  String get cropCarrotD3Cause =>
      'Dense damp foliage watered overhead in humid weather';

  @override
  String get cropCarrotD3Remedy =>
      'Drip irrigate in the morning and thin crowded rows for airflow';

  @override
  String get cropSugarcaneName => 'Sugarcane';

  @override
  String get cropSugarcaneBestTime =>
      'Morning or cooler late afternoon in deep furrows';

  @override
  String get cropSugarcaneSeedling =>
      'Frequent light cycles (55–80%) for rapid sett germination (Day 1–45)';

  @override
  String get cropSugarcaneFlowering =>
      'Grand growth peak water demand: maintain 60–85% through drip';

  @override
  String get cropSugarcaneFruiting =>
      'Gradually dry back to 40–60% in last 3 weeks to concentrate sugar';

  @override
  String get cropSugarcaneMethod =>
      'Subsurface/paired-row drip with trash mulching';

  @override
  String get cropSugarcaneTexture => 'Deep Clay-Loam';

  @override
  String get cropSugarcaneSoil =>
      'Deep aerated soil (pH 6.0–7.5) reaching 90+ cm with clear drainage.';

  @override
  String get cropSugarcaneMulch =>
      'Lay dried cane trash between rows to lock moisture & suppress weeds.';

  @override
  String get cropSugarcaneNutrients =>
      'Monthly N + K2O splits via drip from Day 30 to Day 180.';

  @override
  String get cropSugarcaneD1Name => 'Red Rot (Colletotrichum)';

  @override
  String get cropSugarcaneD1Symptoms =>
      'Top 3rd/4th leaf yellows; split stalks show red pith with white cross-bands';

  @override
  String get cropSugarcaneD1Cause =>
      'Stagnant floodwater carrying fungal spores across low-lying cane rows';

  @override
  String get cropSugarcaneD1Remedy =>
      'Drain stagnant furrows, use drip at 55–85%, plant disease-free setts';

  @override
  String get cropSugarcaneD2Name => 'Sett Rot / Wilt in Saturated Soil';

  @override
  String get cropSugarcaneD2Symptoms =>
      'Planted cane buds blacken and rot before sprouting green shoots';

  @override
  String get cropSugarcaneD2Cause =>
      'Over-irrigating freshly planted furrows (>85%) suffocates buds';

  @override
  String get cropSugarcaneD2Remedy =>
      'Keep initial 45 days strictly inside 55–80% with light morning cycles';

  @override
  String get cropSugarcaneD3Name =>
      'Moisture-Stress Lodging & Short Internodes';

  @override
  String get cropSugarcaneD3Symptoms =>
      'Leaf spindles curl by 11 AM, internodes shorten, and canes dry fibrous';

  @override
  String get cropSugarcaneD3Cause =>
      'Delaying irrigation beyond 65% depletion during hot summer elongation';

  @override
  String get cropSugarcaneD3Remedy =>
      'Place Uno probe 50–60 cm deep and sync thresholds to 55–85%';

  @override
  String get cropMaizeName => 'Maize / Corn';

  @override
  String get cropMaizeBestTime =>
      'Early morning (6–9 AM); critical at knee-high & silking';

  @override
  String get cropMaizeSeedling =>
      'Light germination irrigation (45–70%) without crusting soil';

  @override
  String get cropMaizeFlowering =>
      'Critical tasseling & silking moisture peak (55–78%)';

  @override
  String get cropMaizeFruiting =>
      'Grain milk & dough stages keep 45–68%, then stop at dry husk';

  @override
  String get cropMaizeMethod => 'Ridge-and-furrow or drip line per crop row';

  @override
  String get cropMaizeTexture => 'Deep Well-Drained Loam';

  @override
  String get cropMaizeSoil =>
      'Deep fertile loam (pH 5.8–7.2); maize stalls within 48h if flooded.';

  @override
  String get cropMaizeMulch =>
      'Spread crop residue mulch between rows during dry summer heat.';

  @override
  String get cropMaizeNutrients =>
      '1/3 basal NPK + split nitrogen at V6 & tasseling with zinc sulfate.';

  @override
  String get cropMaizeD1Name => 'Northern Corn Leaf Blight';

  @override
  String get cropMaizeD1Symptoms =>
      'Long cigar-shaped grey-green dead streaks running along lower leaves';

  @override
  String get cropMaizeD1Cause =>
      'Humid dew staying past midday from dense late irrigation';

  @override
  String get cropMaizeD1Remedy =>
      'Irrigate strictly at dawn in soil only, keep spacing airy';

  @override
  String get cropMaizeD2Name => 'Downy Mildew / Waterlog Stunting';

  @override
  String get cropMaizeD2Symptoms =>
      'Pale yellow streaks from leaf base and stunted yellow seedlings';

  @override
  String get cropMaizeD2Cause =>
      'Poor furrow drainage holding moisture >80% during seedling stage';

  @override
  String get cropMaizeD2Remedy =>
      'Cut drainage outlets at row ends and stay inside 45–75% range';

  @override
  String get cropMaizeD3Name => 'Tassel Blast & Poor Tip Fill';

  @override
  String get cropMaizeD3Symptoms =>
      'Cob tips remain bare and empty with shriveled bleached tassels';

  @override
  String get cropMaizeD3Cause =>
      'Soil drying past 55% TAW depletion during the critical pollination week';

  @override
  String get cropMaizeD3Remedy =>
      'Maintain 45–75% Uno auto-schedule strictly through tasseling & silking';

  @override
  String get soil1Label => 'Soil 1';

  @override
  String get soil2Label => 'Soil 2';

  @override
  String get temperatureTitle => 'Temperature';

  @override
  String get humidityTitle => 'Humidity';

  @override
  String get liveDebugLabel => 'Last Packet';

  @override
  String get waitingJsonPacket => 'Waiting for telemetry packet...';
}
