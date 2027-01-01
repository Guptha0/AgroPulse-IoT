// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get appTitle => 'ఆగ్రోపల్స్ IoT';

  @override
  String get langEnglish => 'English';

  @override
  String get langKannada => 'ಕನ್ನಡ';

  @override
  String get langHindi => 'हिन्दी';

  @override
  String get langTelugu => 'తెలుగు';

  @override
  String get selectLanguage => 'భాషను ఎంచుకోండి';

  @override
  String get navHome => 'హోమ్';

  @override
  String get navGuide => 'పంట మార్గదర్శి';

  @override
  String get navSettings => 'సెట్టింగులు';

  @override
  String get navActivityHelp => 'చర్యలు & సహాయం';

  @override
  String get statusConnected => 'కనెక్ట్ అయింది';

  @override
  String get statusDemo => 'డెమో మోడ్';

  @override
  String get statusScanning => 'వెతుకుతోంది';

  @override
  String get statusConnecting => 'కనెక్ట్ అవుతోంది';

  @override
  String get statusDisconnected => 'ఆఫ్‌లైన్';

  @override
  String get statusError => 'లోపం';

  @override
  String get demoToggle => 'డెమో';

  @override
  String get connectBtn => 'కనెక్ట్';

  @override
  String get disconnectBtn => 'డిస్‌కనెక్ట్';

  @override
  String get btConnectChipTitle => 'బ్లూటూత్';

  @override
  String get btConnectChipSub => 'BLE / HC-05';

  @override
  String get wifiConnectChipTitle => 'వై-ఫై';

  @override
  String get wifiConnectChipSub => 'ESP32 హాట్‌స్పాట్ / IP';

  @override
  String connectedViaWifi(String address) {
    return 'వై-ఫై ద్వారా కనెక్ట్ • $address';
  }

  @override
  String connectedViaBluetooth(String name) {
    return 'బ్లూటూత్ ద్వారా కనెక్ట్ • $name';
  }

  @override
  String get noTelemetryYet => 'సెన్సార్ రీడింగ్ కోసం వేచి ఉంది...';

  @override
  String updatedLive(String time) {
    return 'అప్‌డేట్ $time (లైవ్)';
  }

  @override
  String updatedSecondsAgo(String time, int seconds) {
    return 'అప్‌డేట్ $time ($seconds సె. క్రితం)';
  }

  @override
  String staleDataWarning(int seconds) {
    return 'సిగ్నల్ ఆలస్యం (>${seconds}s) — లైవ్ డేటా కోసం వేచి ఉంది';
  }

  @override
  String get simPresetLabel => 'పరీక్ష స్థితి:';

  @override
  String get presetBalanced => 'ఆరోగ్యకరమైన తోట';

  @override
  String get presetDrySoil => 'పొడి నేల';

  @override
  String get presetEmptyTank => 'ఖాళీ ట్యాంక్';

  @override
  String get presetWetSoil => 'తడి నేల';

  @override
  String get btSheetTitle => 'బ్లూటూత్ ద్వారా కనెక్ట్ చేయండి';

  @override
  String get btSheetSubtitle =>
      'ESP32 BLE (AgroPulse-ESP32) మరియు HC-05 / HC-06 (9600 baud) సపోర్ట్ చేస్తుంది.';

  @override
  String get wifiSheetTitle => 'వై-ఫై ద్వారా కనెక్ట్ చేయండి (ESP32)';

  @override
  String get wifiSheetSubtitle =>
      'గ్రీన్‌హౌస్ వై-ఫై హాట్‌స్పాట్‌లో చేరండి లేదా రూటర్ IP నమోదు చేసి \"ఇప్పుడే కనెక్ట్ చేయండి\" నొక్కండి.';

  @override
  String get wifiHotspotCardTitle => 'ESP32 హాట్‌స్పాట్ వివరాలు';

  @override
  String get wifiSsidHint => 'వై-ఫై పేరు (SSID): AgroPulse-AP';

  @override
  String get wifiPasswordHint => 'పాస్‌వర్డ్: 12345678';

  @override
  String get wifiConnectNowBtn => 'ఇప్పుడే కనెక్ట్ చేయండి';

  @override
  String get recentWifiLabel => 'ఇటీవలి వై-ఫై పరికరాలు';

  @override
  String get scanBtBtn => 'బ్లూటూత్ స్కాన్';

  @override
  String get stopScanBtn => 'ఆపండి';

  @override
  String get lastPairedLabel => 'చివరి బ్లూటూత్ పరికరం';

  @override
  String bluetoothDevicesCount(int count) {
    return 'బ్లూటూత్ పరికరాలు ($count)';
  }

  @override
  String get noDevicesFoundHint =>
      'AgroPulse-ESP32 లేదా HC-05 వెతకడానికి \"బ్లూటూత్ స్కాన్\" నొక్కండి.';

  @override
  String get bridgeIpLabel => 'హోస్ట్ / IP చిరునామా';

  @override
  String get bridgePortLabel => 'పోర్ట్';

  @override
  String get runOfflineDemoBtn => 'హార్డ్‌వేర్ లేకుండా డెమో మోడ్ ప్రయత్నించండి';

  @override
  String get pairedBadge => 'జతచేయబడింది';

  @override
  String get invalidHostPort =>
      'సరైన IP చిరునామా మరియు పోర్ట్ (1–65535) నమోదు చేయండి.';

  @override
  String get connectSubtitleDemo => 'ప్రాక్టీస్ మోడ్ · హార్డ్‌వేర్ అవసరం లేదు';

  @override
  String connectSubtitleConnecting(String name) {
    return '$name కి కనెక్ట్ అవుతోంది...';
  }

  @override
  String get connectSubtitleScanning =>
      'దగ్గరలోని బ్లూటూత్ పరికరాలను వెతుకుతోంది...';

  @override
  String get connectSubtitleOffline =>
      'పైన బ్లూటూత్ లేదా వై-ఫై ఎంచుకోండి, లేదా డెమో ఆన్ చేయండి';

  @override
  String get awaitingTitle => 'మీ పొలాన్ని పర్యవేక్షించడానికి సిద్ధంగా ఉంది';

  @override
  String get awaitingBody =>
      'పైన బ్లూటూత్ లేదా వై-ఫై ద్వారా కనెక్ట్ చేయండి, లేదా పంపులను పరీక్షించడానికి డెమో మోడ్ ఆన్ చేయండి.';

  @override
  String get startDemoBtn => 'డెమో ప్రారంభించండి';

  @override
  String get heroOfflineTitle => 'కంట్రోలర్ కనెక్ట్ కాలేదు';

  @override
  String get heroOfflineSubtitle =>
      'నేల తేమ మరియు ట్యాంక్ నీరు చూడటానికి పైన \"బ్లూటూత్\" లేదా \"వై-ఫై\" ఎంచుకోండి, లేదా \"డెమో\" ఆన్ చేయండి.';

  @override
  String get heroTankEmptyTitle =>
      'నీటి ట్యాంక్ ఖాళీగా ఉంది — ముందు ట్యాంక్ నింపండి';

  @override
  String get heroTankEmptySubtitle =>
      'మోటార్ పొడిగా నడిచి కాలిపోకుండా నీటి పంపు సురక్షితంగా లాక్ చేయబడింది.';

  @override
  String get heroIrrigatingTitle =>
      'నేల పొడిగా ఉంది — ఇప్పుడు మొక్కలకు నీరు అందుతోంది';

  @override
  String heroIrrigatingSubtitle(int stopPct) {
    return 'నేల తేమ $stopPct% చేరే వరకు నీటి పంపు నడుస్తూ ఉంటుంది.';
  }

  @override
  String get heroDryPausedTitle => 'నేలకు నీరు అవసరం — నీరు పెట్టడానికి సిద్ధం';

  @override
  String heroDryPausedSubtitle(int startPct) {
    return 'తేమ $startPct% కంటే తక్కువగా ఉంది. ఆటో మోడ్ ఉంచండి లేదా కింద పంపు ఆన్ చేయండి.';
  }

  @override
  String get heroTankRefillingTitle =>
      'ట్యాంక్ నీరు తక్కువగా ఉంది — ఇప్పుడు ట్యాంక్ నిండుతోంది';

  @override
  String get heroTankRefillingSubtitle =>
      'నీటిపారుదలకు సరిపడా నీరు ఉండేలా ట్యాంక్ రీఫిల్ పంపు నడుస్తోంది.';

  @override
  String get heroHealthyTitle => 'నేల ఆరోగ్యంగా ఉంది — నీరు అవసరం లేదు';

  @override
  String get heroHealthySubtitle =>
      'మీ పంటలకు నేల తేమ మరియు ట్యాంక్ నీరు రెండూ సురక్షిత స్థాయిలో ఉన్నాయి.';

  @override
  String get soilMoistureTitle => 'నేల తేమ';

  @override
  String get tankLevelTitle => 'నీటి ట్యాంక్ మట్టం';

  @override
  String get soilBadgeDry => 'పొడి · నీరు కావాలి';

  @override
  String get soilBadgeOptimal => 'ఆరోగ్యకరం';

  @override
  String get soilBadgeWet => 'ఎక్కువ తడి';

  @override
  String get badgeOffline => 'ఆఫ్‌లైన్';

  @override
  String get tankBadgeEmpty => 'ఖాళీ';

  @override
  String get tankBadgeLow => 'తక్కువ';

  @override
  String get tankBadgeMedium => 'మధ్యస్థం';

  @override
  String get tankBadgeFull => 'నిండుగా';

  @override
  String idealRangeLabel(int start, int stop) {
    return 'లక్ష్యం: $start%–$stop%';
  }

  @override
  String refillTriggerLabel(int low) {
    return 'ఆటో రీఫిల్ < $low';
  }

  @override
  String get refillingBadge => 'నిండుతోంది';

  @override
  String get calibratedSoilLabel => 'నేల నీటి %';

  @override
  String get technicalDetailsTitle => 'సాంకేతిక వివరాలు (సెన్సార్ రా విలువలు)';

  @override
  String get soilRawLabel => 'నేల సెన్సార్ రా (A0)';

  @override
  String get tankRawLabel => 'ట్యాంక్ సెన్సార్ రా (A1)';

  @override
  String get hysteresisBandLabel => 'ఆటో నీటిపారుదల పరిధి';

  @override
  String get dryRunFloorLabel => 'డ్రై-రన్ భద్రతా పరిమితి';

  @override
  String get relayPin1Label => 'నీటిపారుదల రిలే పిన్';

  @override
  String get relayPin2Label => 'ట్యాంక్ రీఫిల్ రిలే పిన్';

  @override
  String get pumpControlTitle => 'నీటి పంపు నియంత్రణ';

  @override
  String get modeAutoLabel => 'ఆటోమేటిక్ (AUTO)';

  @override
  String get modeAutoSub => 'సెన్సార్ ద్వారా స్వయంచాలకంగా';

  @override
  String get modeManualLabel => 'మాన్యువల్ (MANUAL)';

  @override
  String get modeManualSub => 'మీరే ON / OFF చేయండి';

  @override
  String get modeBadgeAuto => 'ఆటో మోడ్';

  @override
  String get modeBadgeManual => 'మాన్యువల్ నియంత్రణ';

  @override
  String get pump1Title => 'పంట నీటిపారుదల పంపు';

  @override
  String pump1SubAuto(int start, int stop) {
    return '$start% కంటే తక్కువైతే ON · $stop% వద్ద OFF';
  }

  @override
  String get pump1SubManual =>
      'ఇప్పుడు పంటకు నీరు పెట్టడానికి కింద బటన్ నొక్కండి';

  @override
  String get pump1SubLocked =>
      'లాక్ అయింది: ట్యాంక్ ఖాళీగా ఉంది — ముందు ట్యాంక్ నింపండి';

  @override
  String get pump2Title => 'ట్యాంక్ నింపే పంపు';

  @override
  String get pump2SubAuto => 'ట్యాంక్ నీరు తగ్గినప్పుడు స్వయంగా నిండుతుంది';

  @override
  String get pump2SubManual => 'నిల్వ ట్యాంక్ నింపడానికి కింద బటన్ నొక్కండి';

  @override
  String get turnOnWatering => 'నీరు పెట్టడం ప్రారంభించండి';

  @override
  String get turnOffWatering => 'నీరు పెట్టడం ఆపండి';

  @override
  String get turnOnRefill => 'ట్యాంక్ నింపడం ప్రారంభించండి';

  @override
  String get turnOffRefill => 'ట్యాంక్ నింపడం ఆపండి';

  @override
  String get pumpRunning => 'ఆన్ (ON)';

  @override
  String get pumpStopped => 'ఆఫ్ (OFF)';

  @override
  String get pumpLocked => 'లాక్';

  @override
  String get dryRunBannerTitle => 'డ్రై-రన్ రక్షణ సక్రియంగా ఉంది';

  @override
  String dryRunBannerBody(int raw) {
    return 'నీటి ట్యాంక్ ఖాళీగా ఉంది (Raw: $raw <= 100). మోటార్ దెబ్బతినకుండా ఉండటానికి పంట నీటి పంపు సురక్షితంగా లాక్ చేయబడింది.';
  }

  @override
  String get toastConnectFirst =>
      'ముందు మీ పరికరాన్ని కనెక్ట్ చేయండి లేదా డెమో మోడ్ ఆన్ చేయండి.';

  @override
  String get toastDryRunLocked =>
      'భద్రతా లాక్: ట్యాంక్ ఖాళీగా ఉంది! నీరు పెట్టే ముందు ట్యాంక్ నింపండి.';

  @override
  String get toastSwitchToManual =>
      'పంపులను మీరే ఆన్/ఆఫ్ చేయడానికి పైన మాన్యువల్ (MANUAL) మోడ్ ఎంచుకోండి.';

  @override
  String get guideTitle => 'నీటిపారుదల పంటల మార్గదర్శి';

  @override
  String get guideSubtitle =>
      'పూర్తి నీటిపారుదల షెడ్యూల్, నేల సంరక్షణ మరియు తెగుళ్ల నివారణ చూడటానికి ఏదైనా పంటను నొక్కండి.';

  @override
  String get searchCropHint => 'పంట లేదా తెగులును వెతకండి...';

  @override
  String get catAll => 'అన్ని పంటలు';

  @override
  String get catVegetables => 'కూరగాయలు';

  @override
  String get catLeafy => 'ఆకుకూరలు';

  @override
  String get catFruits => 'పండ్ల / తోట పంటలు';

  @override
  String get waterNeedHigh => 'ఎక్కువ నీరు';

  @override
  String get waterNeedModerate => 'మధ్యస్థ నీరు';

  @override
  String get noCropsMatched => 'మీ శోధనకు సరిపోయే పంటలు లేవు.';

  @override
  String cropThresholdsApplied(String crop, int start, int stop) {
    return '$crop తేమ పరిమితులు ($start%–$stop%) వర్తింపజేయబడ్డాయి.';
  }

  @override
  String get detailAutoApplyTitle => 'లక్ష్య నేల తేమ & ఆటో-అప్లై';

  @override
  String get detailCriticalDryLabel => 'పంప్ ఆన్ స్థాయి (క్రింద)';

  @override
  String get detailStopTargetLabel => 'పంప్ ఆఫ్ స్థాయి (లక్ష్యం)';

  @override
  String get applyToControllerBtn => 'నా కంట్రోలర్‌కు వర్తింపజేయండి';

  @override
  String get detailScheduleTitle => 'నీటిపారుదల షెడ్యూల్ & పద్ధతి';

  @override
  String get detailBestTimeLabel => 'నీరు పెట్టడానికి ఉత్తమ సమయం';

  @override
  String get detailSeedlingStage => 'నారు దశ';

  @override
  String get detailFloweringStage => 'పూత దశ';

  @override
  String get detailFruitingStage => 'కాయ / కోత దశ';

  @override
  String get detailMethodLabel => 'సూచించిన నీటిపారుదల పద్ధతి';

  @override
  String get detailSoilCareTitle => 'నేల & పోషక సంరక్షణ';

  @override
  String get detailSoilDrainageLabel => 'నేల & నీటి పారుదల';

  @override
  String get detailMulchLabel => 'తేమ నిలుపుదలకు మల్చింగ్';

  @override
  String get detailNutrientsLabel => 'సేంద్రీయ & NPK పోషణ';

  @override
  String get detailDiseasesTitle => 'సాధారణ తెగుళ్లు & నివారణ';

  @override
  String get symptomsLabel => 'ప్రారంభ లక్షణాలు';

  @override
  String get detailCauseLabel => 'తేమ / నీటి కారణం';

  @override
  String get detailPreventionLabel => 'నివారణ & చికిత్స';

  @override
  String get cropTomatoName => 'టమోటా';

  @override
  String get cropTomatoBestTime => 'ఉదయం పూట (6:00–8:30 AM) ఆకులు త్వరగా ఆరేలా';

  @override
  String get cropTomatoSeedling => 'ప్రతి 1–2 రోజులకు వేరు వద్ద తేలికపాటి నీరు';

  @override
  String get cropTomatoFlowering =>
      'ప్రతి 2 రోజులకు స్థిరమైన నీరు; తేమ ఒత్తిడి రానివ్వకండి';

  @override
  String get cropTomatoFruiting =>
      'కాయలు పగలకుండా ప్రతి 1–2 రోజులకు క్రమం తప్పని నీరు';

  @override
  String get cropTomatoMethod =>
      'వేరు వద్ద ఇన్‌లైన్ డ్రిప్ నీటిపారుదల; పైనుండి చల్లకండి';

  @override
  String get cropTomatoSoil =>
      'నీరు బాగా పోయే లోమీ నేల (pH 6.0–6.8); ఎత్తైన మడులు వేయండి';

  @override
  String get cropTomatoMulch =>
      '5 సెం.మీ ఎండు గడ్డి లేదా సిల్వర్-బ్లాక్ మల్చ్ ఆవిరిని 40% తగ్గిస్తుంది';

  @override
  String get cropTomatoNutrients =>
      'నాటేటప్పుడు వర్మీకంపోస్ట్ + కాయ దశలో కాల్షియం/పొటాష్ వేయండి';

  @override
  String get cropTomatoD1Name => 'ముందస్తు ఆకు మాడు (ఆల్టర్నేరియా)';

  @override
  String get cropTomatoD1Symptoms =>
      'కింది పాత ఆకులపై ముదురు వలయపు మచ్చలు వచ్చి పసుపు రంగులోకి మారడం';

  @override
  String get cropTomatoD1Cause =>
      'సాయంత్రం ఆకులు తడవడం మరియు వరద నీటితో మట్టి తుళ్లడం';

  @override
  String get cropTomatoD1Remedy =>
      'కింది ఆకులు కత్తిరించండి, ఉదయం మాత్రమే డ్రిప్ ఇవ్వండి, వేప నూనె (3 ml/L) పిచికారీ చేయండి';

  @override
  String get cropTomatoD2Name => 'కాయ అడుగు కుళ్ళు (బ్లాసమ్ ఎండ్ రాట్)';

  @override
  String get cropTomatoD2Symptoms =>
      'పచ్చి లేదా పండుతున్న కాయ అడుగు భాగంలో నల్లటి గుంట పడిన కుళ్ళు';

  @override
  String get cropTomatoD2Cause =>
      'నేల బాగా ఆరి ఒక్కసారిగా ఎక్కువ నీరు పోయడం వల్ల కాల్షియం అందకపోవడం';

  @override
  String get cropTomatoD2Remedy =>
      'సెన్సార్‌తో 45–75% స్థిర తేమ ఉంచండి మరియు కాల్షియం నైట్రేట్ అందించండి';

  @override
  String get cropChiliName => 'మిరప / క్యాప్సికం';

  @override
  String get cropChiliBestTime => 'ఉదయం (6:30–9:00 AM)';

  @override
  String get cropChiliSeedling =>
      'ప్రతి 2 రోజులకు తేలికపాటి నీరు; పై నేల తేమగా ఉండి బురద కాకూడదు';

  @override
  String get cropChiliFlowering =>
      'ప్రతి 2–3 రోజులకు మధ్యస్థ నీరు; కొంత విరామం పూత నిలబడటానికి సహాయపడుతుంది';

  @override
  String get cropChiliFruiting =>
      'కాయ పెరిగేటప్పుడు ప్రతి 2 రోజులకు క్రమం తప్పని డ్రిప్';

  @override
  String get cropChiliMethod =>
      'బోదె పక్కన డ్రిప్ లేదా లోతులేని కాలువ (మొదలు వద్ద నీరు నిలవకూడదు)';

  @override
  String get cropChiliSoil => 'వేగంగా నీరు పోయే ఇసుక-లోమ్ ఎత్తైన మడులు';

  @override
  String get cropChiliMulch =>
      'వేసవిలో వేర్లు చల్లగా ఉండటానికి ఎండు ఆకులు లేదా వరి గడ్డి మల్చ్ వేయండి';

  @override
  String get cropChiliNutrients =>
      'పశువుల ఎరువు + వేప పిండి; వారానికోసారి NPK 19:19:19 ఫెర్టిగేషన్';

  @override
  String get cropChiliD1Name => 'ఫైటోఫ్తోరా వేరు & కాండం కుళ్ళు';

  @override
  String get cropChiliD1Symptoms =>
      'ఆకులు పచ్చగా ఉండగానే మొక్క ఒక్కసారిగా వాడిపోయి కాండం మొదలు నల్లబడటం';

  @override
  String get cropChiliD1Cause =>
      '75% కంటే ఎక్కువ తేమ మరియు కాండం చుట్టూ నీరు నిలిచిపోవడం';

  @override
  String get cropChiliD1Remedy =>
      '38–70% పరిమితి ఉంచండి, నీరు బయటకు పంపండి, వేర్లకు ట్రైకోడెర్మా విరిడి ద్రావణం పోయండి';

  @override
  String get cropChiliD2Name => 'ఆకు ముడత & తామర/నల్లి సమస్య';

  @override
  String get cropChiliD2Symptoms =>
      'పై లేత ఆకులు పడవలా పైకి ముడుచుకోవడం మరియు మొగ్గలు గిడసబారడం';

  @override
  String get cropChiliD2Cause =>
      'నేల ఎక్కువగా ఎండిపోవడం (<30%) వల్ల మొక్క బలహీనపడి నల్లి పెరుగుతుంది';

  @override
  String get cropChiliD2Remedy =>
      'స్థిరమైన తేమ ఉంచండి, 5% వేప గింజల కషాయం లేదా సల్ఫర్ పిచికారీ చేయండి';

  @override
  String get cropOkraName => 'బెండకాయ';

  @override
  String get cropOkraBestTime => 'ఉదయం పూట (6:00–8:30 AM)';

  @override
  String get cropOkraSeedling => 'నారు 15 సెం.మీ పెరిగే వరకు ప్రతి 3 రోజులకు';

  @override
  String get cropOkraFlowering =>
      'పూత మొగ్గలు విచ్చుకునేటప్పుడు ప్రతి 2–3 రోజులకు';

  @override
  String get cropOkraFruiting => 'వరుస కాయ కోత సమయంలో ప్రతి 2 రోజులకు';

  @override
  String get cropOkraMethod =>
      'వరుస వెంట డ్రిప్ లైన్ లేదా ప్రత్యామ్నాయ కాలువ నీటిపారుదల';

  @override
  String get cropOkraSoil =>
      'నీరు బాగా పోయే సారవంతమైన ఇసుక-లోమ్ నేల (pH 6.0–7.5)';

  @override
  String get cropOkraMulch =>
      'వరుసల మధ్య వరి పొట్టు లేదా ఎండు గడ్డి వేరు తేమను కాపాడుతుంది';

  @override
  String get cropOkraNutrients =>
      'విత్తేటప్పుడు కంపోస్ట్ + అజోస్పైరిల్లమ్; 30 రోజులకు నత్రజని పైపాటు';

  @override
  String get cropOkraD1Name => 'బూడిద తెగులు';

  @override
  String get cropOkraD1Symptoms =>
      'పాత ఆకుల పైభాగం మరియు కింద తెల్లటి పిండి లాంటి పొర';

  @override
  String get cropOkraD1Cause =>
      'గ్రీన్‌హౌస్‌లో ఎక్కువ ఉక్కపోత మరియు నిరంతర తడి నేల';

  @override
  String get cropOkraD1Remedy =>
      '40–70% తేమ ఉంచండి, మొక్కల మధ్య గాలి తగిలేలా చూసి పుల్లటి మజ్జిగ లేదా సల్ఫర్ (2 g/L) చల్లండి';

  @override
  String get cropOkraD2Name => 'పసుపు ఈనెల వైరస్ (మొసాయిక్)';

  @override
  String get cropOkraD2Symptoms =>
      'ఆకు ఈనెలు పసుపు రంగులోకి మారి చిన్న పాలిపోయిన కాయలు రావడం';

  @override
  String get cropOkraD2Cause =>
      'తేమలో హెచ్చుతగ్గులు మరియు వేడిలో తెల్లదోమ వ్యాప్తి';

  @override
  String get cropOkraD2Remedy =>
      'వ్యాధి సోకిన మొక్కలను వెంటనే తీసివేసి, స్థిరమైన నీరు మరియు పసుపు జిగురు అట్టలు/వేప నూనె వాడండి';

  @override
  String get cropBrinjalName => 'వంకాయ';

  @override
  String get cropBrinjalBestTime => 'ఉదయం (6:00–9:00 AM)';

  @override
  String get cropBrinjalSeedling => 'నాటిన 2 వారాల పాటు ప్రతి 2–3 రోజులకు';

  @override
  String get cropBrinjalFlowering => 'పూలు రాలకుండా ప్రతి 2 రోజులకు';

  @override
  String get cropBrinjalFruiting =>
      'మెరిసే, చేదులేని కాయల కోసం ప్రతి 2 రోజులకు స్థిర తేమ';

  @override
  String get cropBrinjalMethod =>
      'మొక్క మొదలు వద్ద డ్రిప్ లేదా బోదె-కాలువ పద్ధతి';

  @override
  String get cropBrinjalSoil =>
      'లోతైన నీరు పోయే లోమీ నేల; నీరు నిలిచే బంకమట్టి వద్దు';

  @override
  String get cropBrinjalMulch =>
      'ఎండు గడ్డి మల్చ్ మట్టి తుళ్లడాన్ని ఆపి నేల ఉష్ణోగ్రతను స్థిరంగా ఉంచుతుంది';

  @override
  String get cropBrinjalNutrients =>
      'బాగా మాగిన పశువుల ఎరువు + కాయ దశలో బూడిద లేదా పొటాష్';

  @override
  String get cropBrinjalD1Name => 'బాక్టీరియా వాడు తెగులు';

  @override
  String get cropBrinjalD1Symptoms =>
      'ఆకులు పసుపు రంగులోకి మారకుండానే ఒక్కసారిగా వాలిపోవడం; కాండం నీటిలో పెడితే తెల్ల స్రావం';

  @override
  String get cropBrinjalD1Cause =>
      'వేడి నేలలో నీరు నిలవడం (>75%) వల్ల బాక్టీరియా వేర్లలోకి వేగంగా వ్యాపిస్తుంది';

  @override
  String get cropBrinjalD1Remedy =>
      '42–72% తేమ ఉంచండి, సూడోమోనాస్/ట్రైకోడెర్మా వేసి వాడిన మొక్కలను వెంటనే తొలగించండి';

  @override
  String get cropBrinjalD2Name => 'ఫోమోప్సిస్ మచ్చ & కాయ కుళ్ళు';

  @override
  String get cropBrinjalD2Symptoms =>
      'ఆకులపై బూడిద-గోధుమ గుండ్రని మచ్చలు మరియు కాయలపై మృదు కుళ్ళు';

  @override
  String get cropBrinjalD2Cause =>
      'భారీ నీటి చల్లుడు వల్ల కింది కాయలపై మట్టి నీరు పడటం';

  @override
  String get cropBrinjalD2Remedy =>
      'డ్రిప్ మాత్రమే వాడండి, బరువైన కొమ్మలకు ఊతం ఇచ్చి బయో-ఫంగిసైడ్ పిచికారీ చేయండి';

  @override
  String get cropCucumberName => 'దోసకాయ';

  @override
  String get cropCucumberBestTime => 'ఉదయం పూట (రాత్రి ఆకులు తడిగా ఉంచకండి)';

  @override
  String get cropCucumberSeedling =>
      'పై వేర్ల కోసం రోజూ లేదా రోజు విడిచి తేలికపాటి డ్రిప్';

  @override
  String get cropCucumberFlowering =>
      'రోజూ మధ్యస్థ డ్రిప్; ఎండితే పరపరాగ సంపర్కం తగ్గుతుంది';

  @override
  String get cropCucumberFruiting =>
      'కాయలు చేదు రాకుండా రోజూ క్రమం తప్పని నీరు అవసరం';

  @override
  String get cropCucumberMethod =>
      'పందిరి వరుస అడుగున నిదానంగా నీరిచ్చే డ్రిప్ టేప్';

  @override
  String get cropCucumberSoil =>
      'తేలికపాటి, సేంద్రీయ పదార్థం ఉండి త్వరగా నీరు పోయే ఎత్తైన మడులు';

  @override
  String get cropCucumberMulch =>
      'సిల్వర్-బ్లాక్ ప్లాస్టిక్ లేదా శుభ్రమైన గడ్డి మల్చ్ కాయ కుళ్ళును నివారిస్తుంది';

  @override
  String get cropCucumberNutrients =>
      'సమృద్ధ కంపోస్ట్ + వారానికోసారి 19:19:19 మరియు పొటాష్ పోషణ';

  @override
  String get cropCucumberD1Name => 'మంచు బూజు (డౌనీ మిల్డ్యూ)';

  @override
  String get cropCucumberD1Symptoms =>
      'ఆకు పైభాగంలో పసుపు చతురస్ర మచ్చలు, కింద బూడిద-ఊదా పొర';

  @override
  String get cropCucumberD1Cause =>
      'రాత్రంతా ఆకులపై తడి ఉండటం మరియు 80% పైన గాలి ఆడని తేమ';

  @override
  String get cropCucumberD1Remedy =>
      'ఉదయమే నీరు పెట్టండి (50–80%), గ్రీన్‌హౌస్ గాలి ప్రసరణ పెంచి వేప నూనె చల్లండి';

  @override
  String get cropCucumberD2Name => 'పితియం వేరు & దూది కుళ్ళు';

  @override
  String get cropCucumberD2Symptoms =>
      'నేల వద్ద తీగ మెత్తబడి పడిపోవడం లేదా నేలకు తగిలే కాయలపై తెల్ల బూజు';

  @override
  String get cropCucumberD2Cause =>
      'నీరు బయటకు పోకుండా మడులు అతిగా తడిగా ఉండటం (>85%)';

  @override
  String get cropCucumberD2Remedy =>
      'తీగలను పందిరిపైకి ఎక్కించండి, తేమ <=80% ఉంచి ట్రైకోడెర్మా హార్జియానం వేయండి';

  @override
  String get cropSpinachName => 'పాలకూర & ఆకుకూరలు';

  @override
  String get cropSpinachBestTime => 'ఉదయం పూట (6:00–8:00 AM)';

  @override
  String get cropSpinachSeedling =>
      'మట్టి గట్టిపడకుండా రోజూ సున్నితమైన తుంపర లేదా డ్రిప్';

  @override
  String get cropSpinachFlowering =>
      'త్వరగా విత్తన కాడలు రాకుండా ప్రతి 1–2 రోజులకు తేలికపాటి నీరు';

  @override
  String get cropSpinachFruiting =>
      'కోతకు ముందు ఉదయం తేలికపాటి నీరు ఆకులను తాజాగా ఉంచుతుంది';

  @override
  String get cropSpinachMethod =>
      'ఉదయం మైక్రో-స్ప్రింక్లర్ లేదా దగ్గరగా వేసిన డ్రిప్ లైన్లు';

  @override
  String get cropSpinachSoil =>
      'పైభాగంలో నీరు నిలవని గుల్లగా ఉండే సారవంతమైన నేల';

  @override
  String get cropSpinachMulch =>
      'సన్నని కంపోస్ట్ పైపొర ఉపరితల తేమను నిలుపుతుంది';

  @override
  String get cropSpinachNutrients =>
      'ప్రతి 15 రోజులకు నత్రజని అధికంగా ఉన్న వర్మీకంపోస్ట్ లేదా జీవామృతం';

  @override
  String get cropSpinachD1Name => 'నారు కుళ్ళు (డ్యాంపింగ్ ఆఫ్)';

  @override
  String get cropSpinachD1Symptoms =>
      'లేత మొక్కలు నేల వద్ద కాండం కుళ్ళి వాలిపోవడం';

  @override
  String get cropSpinachD1Cause =>
      'నేల ఉపరితలంపై నీరు నిలవడం మరియు అతి తడి (>85%)';

  @override
  String get cropSpinachD1Remedy =>
      '80% వద్ద నీరు ఆపండి, ఒత్తైన మొక్కలను పల్చన చేసి ట్రైకోడెర్మా వాడండి';

  @override
  String get cropSpinachD2Name => 'సెర్కోస్పోరా ఆకు మచ్చ';

  @override
  String get cropSpinachD2Symptoms =>
      'ఆకులపై ముదురు అంచులతో చిన్న లేత గోధుమ గుండ్రని మచ్చలు';

  @override
  String get cropSpinachD2Cause =>
      'సాయంత్రం నీరు చల్లడం వల్ల రాత్రంతా ఆకులు తడిగా ఉండటం';

  @override
  String get cropSpinachD2Remedy =>
      'ఉదయమే 55–80% వరకు నీరు ఇచ్చి వేప లేదా కంపోస్ట్ ద్రావణం చల్లండి';

  @override
  String get cropOnionName => 'ఉల్లిపాయ';

  @override
  String get cropOnionBestTime => 'ఉదయం (6:30–9:00 AM)';

  @override
  String get cropOnionSeedling =>
      'పై వేర్ల కోసం ప్రతి 2–3 రోజులకు తేలికపాటి నీరు';

  @override
  String get cropOnionFlowering =>
      'ఆకు మరియు గడ్డ పెరుగుదలలో ప్రతి 3 రోజులకు స్థిరమైన నీరు';

  @override
  String get cropOnionFruiting =>
      'ఆకులు వాలిన తర్వాత నీరు తగ్గించండి (తవ్వకానికి 10 రోజుల ముందు ఆపండి)';

  @override
  String get cropOnionMethod => 'ఎత్తైన మడులపై డ్రిప్ టేప్ నీటిపారుదల';

  @override
  String get cropOnionSoil =>
      'గట్టి పొర లేని గుల్ల ఇసుక-లోమ్ నేల; నీరు నిలబడితే కుళ్ళుతుంది';

  @override
  String get cropOnionMulch =>
      'సన్నని ఎండు గడ్డి వేర్లను చల్లగా ఉంచి కలుపును తగ్గిస్తుంది';

  @override
  String get cropOnionNutrients =>
      'సల్ఫర్ కలిగిన కంపోస్ట్ + తొలి దశలో NPK; గడ్డ పక్వ దశలో నత్రజని ఆపండి';

  @override
  String get cropOnionD1Name => 'ఊదా మచ్చ (పర్పుల్ బ్లాచ్)';

  @override
  String get cropOnionD1Symptoms =>
      'ఆకులపై పసుపు అంచుతో గుంట పడిన ఊదా రంగు మచ్చలు';

  @override
  String get cropOnionD1Cause =>
      'మంచు/పైనుండి నీటితో పాటు అతి తడి మడులు (>75%)';

  @override
  String get cropOnionD1Remedy =>
      'డ్రిప్ ద్వారా 45–70% తేమ ఉంచండి, సాయంత్రం నీరు వద్దు, వేప/రాగి మందు చల్లండి';

  @override
  String get cropOnionD2Name => 'గడ్డ అడుగు కుళ్ళు';

  @override
  String get cropOnionD2Symptoms =>
      'ఆకుల చివర్లు పసుపుగా ఎండిపోయి గడ్డ అడుగు భాగం మెత్తగా కుళ్ళిపోవడం';

  @override
  String get cropOnionD2Cause =>
      'గడ్డ పరిపక్వ దశలో ఎక్కువ తేమ (>70%) ఫ్యూజేరియం కుళ్ళును పెంచుతుంది';

  @override
  String get cropOnionD2Remedy =>
      'గడ్డ కట్టే సమయంలో తేమ పరిమితి తగ్గించి నీటి పారుదల & ట్రైకోడెర్మా మెరుగుపరచండి';

  @override
  String get cropBananaName => 'అరటి';

  @override
  String get cropBananaBestTime => 'ఉదయం (6:00–10:00 AM)';

  @override
  String get cropBananaSeedling =>
      'వేర్లు నాటుకునే వరకు ప్రతి 2 రోజులకు పిలక చుట్టూ నీరు';

  @override
  String get cropBananaFlowering =>
      'గెల వేసే దశలో రోజూ లేదా రోజు విడిచి స్థిరమైన డ్రిప్';

  @override
  String get cropBananaFruiting =>
      'కాయలు నిండుగా ఊరడానికి ప్రతి 1–2 రోజులకు తగినంత డ్రిప్';

  @override
  String get cropBananaMethod =>
      'మొక్కకు 2 డ్రిప్పర్లతో వృత్తాకార బేసిన్ డ్రిప్ నీటిపారుదల';

  @override
  String get cropBananaSoil => '1 మీటర్ లోతు వరకు నీరు పోయే సారవంతమైన లోమీ నేల';

  @override
  String get cropBananaMulch =>
      'అరటి ఎండు ఆకుల మందపాటి మల్చ్ ఎక్కువ తేమను నిలుపుతుంది';

  @override
  String get cropBananaNutrients =>
      'ఎక్కువ పోషకాలు కావాలి: పశువుల ఎరువు + పొటాష్ (MOP/బూడిద) & జీవ ఎరువులు';

  @override
  String get cropBananaD1Name => 'పనామా వాడు (ఫ్యూజేరియం విల్ట్)';

  @override
  String get cropBananaD1Symptoms =>
      'కింది పాత ఆకులు అంచు నుండి పసుపు రంగులోకి మారి మొదలు వద్ద విరిగి వేలాడతాయి';

  @override
  String get cropBananaD1Cause =>
      'నీరు నిలిచే ఆమ్ల పాదులు (>85% తేమ) వ్యాధిని వేగంగా వ్యాపిస్తాయి';

  @override
  String get cropBananaD1Remedy =>
      'వరద నీరు ఆపి 55–80% డ్రిప్ ఇవ్వండి, సున్నం + ట్రైకోడెర్మా & సూడోమోనాస్ వేయండి';

  @override
  String get cropBananaD2Name => 'సిగటోకా ఆకు మచ్చ';

  @override
  String get cropBananaD2Symptoms =>
      'పై ఆకులపై లేత పసుపు గీతలు ముదురు గోధుమ-నలుపు ఎండు మచ్చలుగా మారడం';

  @override
  String get cropBananaD2Cause => 'అధిక గాలి తేమ మరియు అదనపు పిలకలు తీయకపోవడం';

  @override
  String get cropBananaD2Remedy =>
      'అదనపు పిలకలను కత్తిరించండి, తీవ్రమైన ఆకులను తొలగించి నీటి పారుదల సరిచేయండి';

  @override
  String get cropPapayaName => 'బొప్పాయి';

  @override
  String get cropPapayaBestTime => 'ఉదయం పూట (6:00–8:30 AM)';

  @override
  String get cropPapayaSeedling =>
      'ప్రధాన కాండానికి దూరంగా ప్రతి 2–3 రోజులకు తేలికపాటి నీరు';

  @override
  String get cropPapayaFlowering =>
      'పూత రాలకుండా ప్రతి 2–3 రోజులకు మధ్యస్థ డ్రిప్';

  @override
  String get cropPapayaFruiting =>
      'వేసవిలో ప్రతి 2 రోజులకు; చలి/వర్షాకాలంలో సగానికి తగ్గించండి';

  @override
  String get cropPapayaMethod =>
      'కాండం నుండి 30–45 సెం.మీ దూరంలో డబుల్-రింగ్ డ్రిప్';

  @override
  String get cropPapayaSoil =>
      'చాలా బాగా నీరు పోయే ఇసుక-లోమ్; 24 గంటలు నీరు నిలిచినా వేర్లు చనిపోతాయి';

  @override
  String get cropPapayaMulch =>
      'కాండం నుండి 15 సెం.మీ బయట రింగ్ మల్చ్ వేయండి (కాండానికి తడి తగలకుండా)';

  @override
  String get cropPapayaNutrients =>
      'కంపోస్ట్ + బోరాన్/జింక్ సూక్ష్మ పోషకాలు + తీపి పండ్లకు పొటాష్';

  @override
  String get cropPapayaD1Name => 'కాండం మొదలు & వేరు కుళ్ళు';

  @override
  String get cropPapayaD1Symptoms =>
      'నేల వద్ద బెరడు మెత్తగా కుళ్ళి ఆకులు పసుపు రంగులోకి మారి చెట్టు పడిపోవడం';

  @override
  String get cropPapayaD1Cause =>
      'వరద నీటితో కాండం చుట్టూ నీరు నిలవడం (>72% తేమ)';

  @override
  String get cropPapayaD1Remedy =>
      'కాండానికి 30 సెం.మీ దూరంలో 45–70% డ్రిప్ ఇవ్వండి, మట్టి ఎగదోసి ట్రైకోడెర్మా పోయండి';

  @override
  String get cropPapayaD2Name => 'బూడిద తెగులు';

  @override
  String get cropPapayaD2Symptoms =>
      'ఆకుల కింద తెల్లటి పొడి మచ్చలు ఏర్పడి ఆకులు ముందే రాలిపోవడం';

  @override
  String get cropPapayaD2Cause =>
      'దట్టమైన ఆకుల కింద ఉక్కపోత మరియు పైనుండి నీటి జల్లులు';

  @override
  String get cropPapayaD2Remedy =>
      'వేరు వద్ద మాత్రమే నీరు పోయండి, ఎండిన ఆకు కాడలు తీసి సల్ఫర్ (2 g/L) లేదా వేప నూనె చల్లండి';

  @override
  String get settingsCropPresetsTitle => 'త్వరిత పంట ఎంపికలు';

  @override
  String get settingsCropPresetsSub =>
      'సరైన నీరు ప్రారంభం మరియు ఆపు స్థాయిలను సెట్ చేయడానికి పంటను నొక్కండి.';

  @override
  String get settingsIrrigationTitle => 'ఆటోమేటిక్ నీటిపారుదల స్థాయిలు';

  @override
  String get settingsIrrigationSub =>
      'పంట పంపు ఎప్పుడు ON మరియు OFF కావాలో సెట్ చేయండి.';

  @override
  String get soilStartLabel => 'దీనికంటే తగ్గితే నీరు ఆన్ చేయండి';

  @override
  String get soilStopLabel => 'ఇక్కడికి చేరితే నీరు ఆపండి';

  @override
  String get settingsTankTitle => 'ట్యాంక్ నీటి నింపే పరిమితులు';

  @override
  String get settingsTankSub =>
      'ట్యాంక్ రీఫిల్ పంపు ఎప్పుడు ఆన్ మరియు ఆఫ్ కావాలో నియంత్రిస్తుంది.';

  @override
  String get tankLowLabel => 'దీనికంటే తగ్గితే ట్యాంక్ నింపండి';

  @override
  String get tankFullLabel => 'ఇక్కడికి చేరితే నింపడం ఆపండి';

  @override
  String get safetyFloorNote =>
      'భద్రతా నియమం: ట్యాంక్ రా <= 100 వద్ద పంట పంపు ఎల్లప్పుడూ లాక్ అవుతుంది.';

  @override
  String get settingsCalibrationTitle => 'సెన్సార్ కాలిబ్రేషన్ (రా విలువలు)';

  @override
  String get settingsCalibrationSub =>
      'సాంకేతిక సెటప్: కొత్త నేల సెన్సార్ మార్చినప్పుడు మాత్రమే రా విలువలు మార్చండి.';

  @override
  String get dryRawLabel => 'పొడి గాలి రీడింగ్ (0%)';

  @override
  String get wetRawLabel => 'నీటిలో ముంచిన విలువ (100%)';

  @override
  String liveCalPreview(int raw, int pct) {
    return 'ప్రస్తుత సెన్సార్ రా $raw = ఈ సెట్టింగ్‌లో $pct%';
  }

  @override
  String get serialPayloadPreview => 'పరికరానికి పంపే కమాండ్';

  @override
  String get resetDefaultsBtn => 'డిఫాల్ట్ విలువలు';

  @override
  String get saveAndSyncBtn => 'సేవ్ చేసి పరికరానికి పంపండి';

  @override
  String get saveAndSyncUnsavedBtn => 'సేవ్ చేసి పరికరానికి పంపండి *';

  @override
  String get savedLocallyNote =>
      'ఫోన్‌లో సేవ్ అయింది. పరికరానికి పంపడానికి కనెక్ట్ చేయండి.';

  @override
  String get syncedSuccessNote =>
      'సెట్టింగులు సేవ్ అయి మీ గ్రీన్‌హౌస్ పరికరానికి పంపబడ్డాయి!';

  @override
  String get defaultsRestoredNote =>
      'డిఫాల్ట్ విలువలు పునరుద్ధరించబడ్డాయి. వర్తింపజేయడానికి \"సేవ్ చేసి పరికరానికి పంపండి\" నొక్కండి.';

  @override
  String get errSoilStartRange => 'ప్రారంభ % 5% మరియు 90% మధ్య ఉండాలి.';

  @override
  String get errSoilStopRange => 'ఆపు % 10% మరియు 98% మధ్య ఉండాలి.';

  @override
  String get errSoilHysteresis =>
      'ఆపు % ప్రారంభ % కంటే కనీసం 5% ఎక్కువగా ఉండాలి.';

  @override
  String get errDryRawRange => 'డ్రై రా విలువ 100 నుండి 1023 మధ్య ఉండాలి.';

  @override
  String get errWetRawRange => 'వెట్ రా విలువ 0 నుండి 900 మధ్య ఉండాలి.';

  @override
  String get errCalSpan =>
      'డ్రై మరియు వెట్ రా విలువల మధ్య కనీసం 50 తేడా ఉండాలి.';

  @override
  String get errTankLowRange =>
      'ట్యాంక్ లో లిమిట్ 100 కంటే ఎక్కువ (101–850) ఉండాలి.';

  @override
  String get errTankFullGap =>
      'ట్యాంక్ ఫుల్ లిమిట్ లో లిమిట్ కంటే కనీసం 40 ఎక్కువ ఉండాలి.';

  @override
  String get activityTabLabel => 'చరిత్ర';

  @override
  String get checklistTabLabel => 'హార్డ్‌వేర్ జాబితా';

  @override
  String get clearBtn => 'తుడవండి';

  @override
  String get noActivityYet => 'ఇంకా పంపు సంఘటనలు నమోదు కాలేదు.';

  @override
  String get waitingSerialFrames =>
      '9600-baud సీరియల్ సందేశాల కోసం వేచి ఉంది...';

  @override
  String get sendSerialHint => 'కమాండ్ టైప్ చేయండి (ఉదా. MODE:MANUAL)';

  @override
  String get txBtn => 'పంపు';

  @override
  String get filterAll => 'అన్నీ';

  @override
  String get filterRx => 'వచ్చినవి';

  @override
  String get filterTx => 'పంపినవి';

  @override
  String get liveScroll => 'లైవ్';

  @override
  String get pausedScroll => 'ఆగింది';

  @override
  String get serialMonitorTitle => 'రా సీరియల్ మానిటర్ (సాంకేతిక పరీక్ష)';

  @override
  String get checklistHeader => 'హార్డ్‌వేర్ & భద్రతా తనిఖీ జాబితా';

  @override
  String get checklistSub =>
      'Uno మరియు ESP32 సురక్షితంగా ఉండటానికి పంపులకు పవర్ ఇచ్చే ముందు ప్రతి రక్షణను తనిఖీ చేయండి.';

  @override
  String checklistProgress(int done, int total) {
    return '$total లో $done భద్రతా తనిఖీలు పూర్తయ్యాయి';
  }

  @override
  String get wiringDiagramTitle => 'త్వరిత పిన్ & పవర్ సారాంశం';

  @override
  String get wiringUnoToEsp =>
      'Uno D11 (TX, 5V) -> 1kΩ -> ESP32 GPIO16 (RX2) -> 2kΩ -> GND | Uno D10 <- ESP32 GPIO17';

  @override
  String get wiringRelays =>
      'రిలే 1 (నీటిపారుదల): Uno D7 (Active-LOW) | రిలే 2 (ట్యాంక్): Uno D8 (Active-LOW)';

  @override
  String get wiringSensors =>
      'నేల సెన్సార్: A0 | ట్యాంక్ సెన్సార్: A1 | OLED (0x3C): A4/A5 | బటన్లు: D2, D3';

  @override
  String get chkLevelShifterTitle =>
      'Uno TX -> ESP32 RX2 మధ్య 1kΩ + 2kΩ వోల్టేజ్ డివైడర్';

  @override
  String get chkLevelShifterDesc =>
      'ESP32 GPIO16 దెబ్బతినకుండా Uno 5V TX (D11) సిగ్నల్‌ను 3.3V కు తగ్గిస్తుంది.';

  @override
  String get chkFlybackTitle => '1N4007 ఫ్లైబ్యాక్ డయోడ్లు & పంపు కెపాసిటర్లు';

  @override
  String get chkFlybackDesc =>
      'వోల్టేజ్ స్పైక్స్ వల్ల Uno రీసెట్ కాకుండా ప్రతి DC పంపు వద్ద 1N4007 డయోడ్ మరియు 100–470µF + 0.1µF కెపాసిటర్లు అమర్చండి.';

  @override
  String get chkExternalPowerTitle =>
      'ప్రత్యేక పంపు పవర్ & రిలే JD-VCC ఐసోలేషన్';

  @override
  String get chkExternalPowerDesc =>
      'పంపులు మరియు రిలే కాయిల్స్‌కు ప్రత్యేక 5V–12V సరఫరా వాడండి (Uno 5V పిన్ కాదు), JD-VCC జంపర్ తీసి GND కలపండి.';

  @override
  String get chkWaterproofTitle => 'సెన్సార్ ఎలక్ట్రానిక్స్ వాటర్‌ప్రూఫింగ్';

  @override
  String get chkWaterproofDesc =>
      'గ్రీన్‌హౌస్ తేమ నుండి రక్షణ కోసం నేల సెన్సార్ (A0) పైభాగ సర్క్యూట్‌కు హీట్-ష్రింక్ లేదా కోటింగ్ వేయండి.';

  @override
  String get chkManualButtonsTitle => 'భౌతిక మాన్యువల్ బటన్లు (D2 & D3) తనిఖీ';

  @override
  String get chkManualButtonsDesc =>
      'D2 (పంపు 1) మరియు D3 (నొక్కడం: పంపు 2, 1.5s పట్టుకోవడం: AUTO) బటన్లు ఫోన్ లేకుండానే నియంత్రణ ఇస్తాయి.';

  @override
  String get actInitialized =>
      'యాప్ సిద్ధంగా ఉంది. బ్లూటూత్ లేదా వై-ఫై కనెక్ట్ చేయండి, లేదా డెమో ఆన్ చేయండి.';

  @override
  String get actDemoStarted => 'డెమో మోడ్ ప్రారంభమైంది (అనుకరణ హార్డ్‌వేర్).';

  @override
  String get actDemoStopped => 'డెమో మోడ్ ఆపివేయబడింది.';

  @override
  String actConnected(String name, int baud) {
    return '$name కి కనెక్ట్ అయింది ($baud baud).';
  }

  @override
  String actConnecting(String name) {
    return '$name కి కనెక్ట్ అవుతోంది...';
  }

  @override
  String get actDisconnected => 'కంట్రోలర్ నుండి డిస్‌కనెక్ట్ అయింది.';

  @override
  String actPump1On(int soilPct) {
    return 'పంట నీటిపారుదల పంపు ఆన్ అయింది (నేల: $soilPct%)';
  }

  @override
  String actPump1Off(int soilPct) {
    return 'పంట నీటిపారుదల పంపు ఆఫ్ అయింది (నేల: $soilPct%)';
  }

  @override
  String actPump2On(int tankRaw) {
    return 'ట్యాంక్ రీఫిల్ పంపు ఆన్ అయింది (ట్యాంక్ Raw: $tankRaw)';
  }

  @override
  String actPump2Off(int tankRaw) {
    return 'ట్యాంక్ రీఫిల్ పంపు ఆఫ్ అయింది (ట్యాంక్ Raw: $tankRaw)';
  }

  @override
  String actDryRunLocked(int tankRaw) {
    return 'భద్రతా లాక్: ట్యాంక్ ఖాళీ (Raw: $tankRaw) — నీటి పంపు ఆపబడింది.';
  }

  @override
  String actDryRunCleared(int tankRaw) {
    return 'ట్యాంక్ నిండింది (Raw: $tankRaw) — డ్రై-రన్ లాక్ తొలగించబడింది.';
  }

  @override
  String actModeChanged(String mode) {
    return 'నియంత్రణ మోడ్ $mode కు మార్చబడింది.';
  }

  @override
  String actThresholdsSynced(int start, int stop, int low, int full) {
    return 'నీటిపారుదల పరిమితులు పంపబడ్డాయి (నేల $start%–$stop%, ట్యాంక్ $low–$full).';
  }

  @override
  String get actThresholdsSavedLocal =>
      'పరిమితులు ఫోన్‌లో సేవ్ చేయబడ్డాయి (పంపడానికి పరికరం కనెక్ట్ చేయండి).';

  @override
  String get actBlockedPump1 =>
      'నీరు ఆపబడింది: నీటి ట్యాంక్ ఖాళీగా ఉంది (<= 100).';

  @override
  String get actAckCfg =>
      'పరికరం నిర్ధారించింది: నీటిపారుదల పరిమితులు మెమరీలో సేవ్ అయ్యాయి.';

  @override
  String get actAckCal =>
      'పరికరం నిర్ధారించింది: సెన్సార్ కాలిబ్రేషన్ మెమరీలో సేవ్ అయింది.';

  @override
  String actAckMode(String mode) {
    return 'పరికరం నిర్ధారించింది: $mode మోడ్ ప్రారంభమైంది.';
  }

  @override
  String actAckPump(String detail) {
    return 'పరికరం నిర్ధారించింది: $detail';
  }

  @override
  String actControllerErr(String code) {
    return 'పరికరం హెచ్చరిక: $code';
  }

  @override
  String get actStaleCleared =>
      '4 సెకన్లుగా లైవ్ డేటా రాలేదు — పాత విలువలు తొలగించబడ్డాయి.';

  @override
  String actScenarioApplied(String label) {
    return 'పరీక్ష స్థితి వర్తింపజేయబడింది: $label';
  }

  @override
  String get detailBotanicalTitle => 'వృక్షశాస్త్ర & నేల వివరాలు';

  @override
  String get detailScientificLabel => 'శాస్త్రీయ నామం';

  @override
  String get detailFamilyLabel => 'వృక్ష కుటుంబం';

  @override
  String get detailLifeCycleLabel => 'జీవిత చక్రం';

  @override
  String get detailHarvestLabel => 'పంట కాలం';

  @override
  String get lifeCycleAnnual => 'వార్షిక పంట';

  @override
  String get lifeCycleBiennial => 'ద్వివార్షిక పంట';

  @override
  String get lifeCyclePerennial => 'బహువార్షిక';

  @override
  String harvestDaysFormat(String days) {
    return '$days రోజులు';
  }

  @override
  String get detailEnvSoilTitle => 'వాతావరణం & నేల సెన్సార్ గైడ్';

  @override
  String get detailMoistureTargetMetric => 'నేల తేమ';

  @override
  String get detailProbeDepthMetric => 'సెన్సార్ లోతు';

  @override
  String get detailTempRangeMetric => 'సరైన ఉష్ణోగ్రత';

  @override
  String get detailAirHumidityMetric => 'గాలి తేమ';

  @override
  String get detailIdealPhMetric => 'అనువైన నేల pH';

  @override
  String get detailTextureSalinityMetric => 'నేల & లవణీయత';

  @override
  String get detailSunlightMetric => 'రోజువారీ ఎండ';

  @override
  String sunlightHoursFormat(String hours) {
    return '$hours గం/రోజు';
  }

  @override
  String get salinityLow => 'తక్కువ లవణ సహనం';

  @override
  String get salinityModerate => 'మధ్యస్థ లవణ సహనం';

  @override
  String get salinityHigh => 'అధిక లవణ సహనం';

  @override
  String get detailFaoScheduleTitle => 'FAO-56 దశలవారీ నీటిపారుదల పట్టిక';

  @override
  String get detailSeasonalWaterLabel => 'సీజన్ నీరు';

  @override
  String get detailDepletionFactorLabel => 'తేమ తగ్గుదల పరిమితి (p)';

  @override
  String depletionTriggerValue(int pct) {
    return '$pct% TAW పరిమితి';
  }

  @override
  String get stageInitialTitle => 'ప్రారంభ / నారు దశ';

  @override
  String get stageMidTitle => 'మధ్య దశ (పూత & కాయ)';

  @override
  String get stageLateTitle => 'చివరి / పక్వ దశ';

  @override
  String get kcFactorLabel => 'Kc';

  @override
  String get stageTargetMoistureLabel => 'లక్ష్య తేమ';

  @override
  String get riskOverWatering => 'అధిక నీటి ప్రమాదం';

  @override
  String get riskIrregularMoisture => 'అసమాన తేమ';

  @override
  String get riskFungalBacterial => 'ఫంగల్ / బ్యాక్టీరియల్';

  @override
  String get cropTomatoTexture => 'నీరు నిలవని లోమ్ నేల';

  @override
  String get cropChiliTexture => 'ఇసుక లోమ్ నేల';

  @override
  String get cropOkraTexture => 'లోతైన లోమ్ నేల';

  @override
  String get cropBrinjalTexture => 'సారవంతమైన ఒండ్రు లోమ్';

  @override
  String get cropCucumberTexture => 'సేంద్రీయ లోమ్ నేల';

  @override
  String get cropSpinachTexture => 'తేమ గల సారవంతమైన నేల';

  @override
  String get cropOnionTexture => 'వదులు ఇసుక లోమ్';

  @override
  String get cropBananaTexture => 'లోతైన ఒండ్రు నేల';

  @override
  String get cropPapayaTexture => 'నీరు పోయే ఎర్ర లోమ్';

  @override
  String get cropTomatoD3Name => 'ఫ్యూజేరియం వడలు తెగులు';

  @override
  String get cropTomatoD3Symptoms =>
      'క్రింది ఆకులు ఒకవైపు పసుపు రంగులోకి మారి మధ్యాహ్నం మొక్క వాలిపోతుంది';

  @override
  String get cropTomatoD3Cause =>
      'వేడి నీరు నిలిచే వేర్ల మండలం (>80% తేమ) ఫంగస్ లోపలికి వెళ్లడానికి కారణం';

  @override
  String get cropTomatoD3Remedy =>
      '45–75% డ్రిప్ తేమ ఉంచండి, నీరు నిలవనీయకండి, ట్రైకోడెర్మా విరిడి పోయండి';

  @override
  String get cropChiliD3Name => 'ఆంథ్రాక్నోస్ (కాయ కుళ్ళు)';

  @override
  String get cropChiliD3Symptoms =>
      'పచ్చి లేదా పండు మిరపకాయలపై లోతుగా నల్లని వలయాకార మచ్చలు';

  @override
  String get cropChiliD3Cause =>
      'తేమ వాతావరణంలో పైనుండి నీరు చల్లడం వల్ల బీజాంశాలు కాయలకు వ్యాపిస్తాయి';

  @override
  String get cropChiliD3Remedy =>
      'ఉదయం మాత్రమే వేర్లకు నీరు ఇవ్వండి, కుళ్ళిన కాయలు తీసి వేప నూనె చల్లండి';

  @override
  String get cropOkraD3Name => 'వేరు కణుపులు & మొదలు కుళ్ళు';

  @override
  String get cropOkraD3Symptoms =>
      'మొక్కలు ఎదగక పసుపు రంగులోకి మారి వేర్లపై కణుపులు కనిపిస్తాయి';

  @override
  String get cropOkraD3Cause =>
      'ఎప్పుడూ నానిన నేల (>80%) వేర్లను దెబ్బతీసి మట్టి వ్యాధులను పెంచుతుంది';

  @override
  String get cropOkraD3Remedy =>
      'ఎత్తు మడులు వేయండి, 45–75% తేమ ఉంచండి, వేప పిండి మరియు ట్రైకోడెర్మా కలపండి';

  @override
  String get cropBrinjalD3Name => 'పూత రాలడం & చిన్నాకు తెగులు';

  @override
  String get cropBrinjalD3Symptoms =>
      'మొగ్గలు, పూలు ముందుగానే రాలడం లేదా చిన్న పసుపు ఆకుల గుత్తులు రావడం';

  @override
  String get cropBrinjalD3Cause =>
      'వేడి పూత సమయంలో ఎండిన మట్టికి అకస్మాత్తుగా ఎక్కువ నీరు ఇవ్వడం';

  @override
  String get cropBrinjalD3Remedy =>
      'సమానంగా 45–75% డ్రిప్ ఇవ్వండి, గడ్డి మల్చింగ్ వేయండి, సోకిన కొమ్మలు తీయండి';

  @override
  String get cropCucumberD3Name => 'చేదు కాయలు & పిందె రాలడం';

  @override
  String get cropCucumberD3Symptoms =>
      'దోసకాయ చివర చేదుగా ఉండటం లేదా చిన్న కాయలు పసుపుగా ఎండిపోవడం';

  @override
  String get cropCucumberD3Cause =>
      'కాయ ఊరే దశలో FAO p=50% పరిమితి మించి నీటి కొరత రావడం';

  @override
  String get cropCucumberD3Remedy =>
      'ఉదయం డ్రిప్‌తో 55–80% తేమ ఉంచి కాల్షియం-పొటాష్ పోషణ ఇవ్వండి';

  @override
  String get cropSpinachD3Name => 'త్వరగా విత్తన కాడలు & అంచు మాడు';

  @override
  String get cropSpinachD3Symptoms =>
      'ఆకుకూర త్వరగా గింజ కాడలు వేసి ఆకుల అంచులు గోధుమ రంగులో ఎండుతాయి';

  @override
  String get cropSpinachD3Cause =>
      'లోతు లేని వేర్లు (20–35 సెం.మీ) మధ్యాహ్నం ఎండలో p=20% మించి ఎండిపోవడం';

  @override
  String get cropSpinachD3Remedy =>
      'పై 25 సెం.మీ నేలను 60–85% లో చల్లగా ఉంచేందుకు ఉదయం తేలికపాటి నీరు ఇవ్వండి';

  @override
  String get cropOnionD3Name => 'గడ్డ చీలడం & ఆకు కొస ఎండడం';

  @override
  String get cropOnionD3Symptoms =>
      'రెండుగా చీలిన ఉల్లి గడ్డలు మరియు ఆకుల చివరలు ఎండిపోవడం';

  @override
  String get cropOnionD3Cause =>
      '30% p-పరిమితి మించి ఎండిన తర్వాత ఒక్కసారిగా ఎక్కువ నీరు పోయడం';

  @override
  String get cropOnionD3Remedy =>
      '40–65% వద్ద ప్రతి 2–3 రోజులకు సమానంగా నీరు ఇచ్చి కోతకు 15 రోజుల ముందు తగ్గించండి';

  @override
  String get cropBananaD3Name => 'గెల ఇరుక్కుపోవడం (చోక్-థ్రోట్)';

  @override
  String get cropBananaD3Symptoms =>
      'అరటి గెల కాండంలో ఇరుక్కుపోవడం లేదా కాయలు చిన్నవిగా సన్నగా ఉండటం';

  @override
  String get cropBananaD3Cause =>
      'గెల వేసే దశలో వేర్ల వద్ద 35% మించి నీటి కొరత ఏర్పడటం';

  @override
  String get cropBananaD3Remedy =>
      'సంవత్సరం పొడవునా డ్రిప్ (60–85% తేమ) మరియు దట్టమైన ఆకుల మల్చింగ్ ఉంచండి';

  @override
  String get cropPapayaD3Name => 'నీరు నిలిచి పసుపు ఆకులు & పూత రాలడం';

  @override
  String get cropPapayaD3Symptoms =>
      'భారీ వర్షం లేదా అధిక నీటి తర్వాత పై ఆకులు పసుపుగా మారి పూలు రాలిపోతాయి';

  @override
  String get cropPapayaD3Cause =>
      'తడి నేలలో (>72%) బొప్పాయి వేర్లకు గాలి ఆడక పోషకాల గ్రహింపు ఆగిపోతుంది';

  @override
  String get cropPapayaD3Remedy =>
      'కాండం నుండి 30 సెం.మీ దూరం 45–70% రింగ్-డ్రిప్ ఇచ్చి మురుగు కాలువలు ఉంచండి';

  @override
  String get cloudConnectChipTitle => 'క్లౌడ్';

  @override
  String get cloudConnectChipSub => 'ఇంటర్నెట్ / MQTT';

  @override
  String get wifiLocalSub => 'లోకల్ LAN / AP';

  @override
  String connectedViaCloud(String deviceId) {
    return 'క్లౌడ్ ద్వారా కనెక్ట్ అయింది • $deviceId';
  }

  @override
  String get cloudDeviceOnlineBadge => 'కంట్రోలర్ ఆన్‌లైన్';

  @override
  String get cloudDeviceOfflineBadge => 'కంట్రోలర్ ఆఫ్‌లైన్ (LWT)';

  @override
  String get cloudSheetTitle => 'క్లౌడ్ ఇంటర్నెట్ ద్వారా కనెక్ట్ చేయండి (MQTT)';

  @override
  String get cloudSheetSubtitle =>
      '4G/5G లేదా ఇంటి Wi-Fi ద్వారా ఎక్కడి నుండైనా పంప్‌లను నియంత్రించండి.';

  @override
  String get mqttBrokerLabel => 'MQTT బ్రోకర్ హోస్ట్';

  @override
  String get mqttDeviceIdLabel => 'కంట్రోలర్ పరికరం ID';

  @override
  String get mqttUseTlsLabel => 'TLS భద్రత వాడండి (పోర్ట్ 8883)';

  @override
  String get mqttUserLabel => 'యూజర్‌నేమ్ (ఐచ్ఛికం)';

  @override
  String get mqttPassLabel => 'పాస్‌వర్డ్ (ఐచ్ఛికం)';

  @override
  String get connectCloudBtn => 'క్లౌడ్ MQTT కనెక్ట్';

  @override
  String get invalidMqttConfig =>
      'సరైన MQTT బ్రోకర్ హోస్ట్, పోర్ట్ మరియు పరికరం ID నమోదు చేయండి.';

  @override
  String get espProvisionTitle => 'ESP32 రూటర్ & క్లౌడ్ సెటప్';

  @override
  String get espProvisionSub =>
      'BLE లేదా లోకల్ Wi-Fi ద్వారా పొలం Wi-Fi + MQTT వివరాలను ESP32 మెమరీలో సేవ్ చేయండి.';

  @override
  String get routerSsidLabel => 'పొలం Wi-Fi రూటర్ పేరు (SSID)';

  @override
  String get routerPassLabel => 'రూటర్ పాస్‌వర్డ్';

  @override
  String get sendToEsp32Btn => 'ESP32 మెమరీలో సేవ్ చేయండి';

  @override
  String get provisionRequiresLocal =>
      'ESP32 కు రూటర్ సెట్టింగ్ పంపడానికి ముందుగా బ్లూటూత్ లేదా లోకల్ Wi-Fi కనెక్ట్ చేయండి.';

  @override
  String get invalidProvisionInput =>
      'Wi-Fi SSID, MQTT బ్రోకర్ హోస్ట్ మరియు పరికరం ID నమోదు చేయండి.';

  @override
  String get wifiSavedFeedback =>
      'Wi-Fi & క్లౌడ్ సెట్టింగ్ ESP32 బ్రిడ్జ్‌కు పంపబడింది!';

  @override
  String get weatherCardTitle => 'పొలం వాతావరణం & FAO ET₀';

  @override
  String get weatherOfflineHint =>
      'లైవ్ ఉష్ణోగ్రత, వర్ష సూచన మరియు FAO-56 ET₀ కోసం ఇంటర్నెట్ కనెక్ట్ చేయండి.';

  @override
  String get weatherRefreshBtn => 'రిఫ్రెష్';

  @override
  String get weatherEt0Label => 'నేటి ET₀';

  @override
  String get weatherRain12hLabel => '12గం వర్షం ప్రమాదం';

  @override
  String get rainSkipBannerTitle => 'వర్షం సూచన — నీరు పెట్టడం ఆపండి';

  @override
  String rainSkipBannerBody(int prob, String mm) {
    return 'రాబోయే 12 గంటల్లో $prob% వర్ష అవకాశం ($mm మి.మీ). నీరు ఆదా చేయడానికి మరియు వేరు కుళ్ళు నివారించడానికి పంప్ ఆపండి.';
  }

  @override
  String get farmLocationTitle => 'పొలం వాతావరణ ప్రాంతం';

  @override
  String get changeLocationBtn => 'ప్రాంతం మార్చండి';

  @override
  String get locationLatLabel => 'అక్షాంశం (Lat)';

  @override
  String get locationLonLabel => 'రేఖాంశం (Lon)';

  @override
  String get locationNameLabel => 'పొలం / గ్రామం పేరు';

  @override
  String get saveLocationBtn => 'ప్రాంతం సేవ్';

  @override
  String get historyChartsTitle => 'నేల & ట్యాంక్ ట్రెండ్ చరిత్ర';

  @override
  String get historyWindow24h => '24 గంటలు';

  @override
  String get historyWindow7d => '7 రోజులు';

  @override
  String get historySoilSeries => 'నేల తేమ %';

  @override
  String get historyTankSeries => 'ట్యాంక్ స్థాయి %';

  @override
  String get historyEmptyMsg =>
      'ఇంకా చరిత్ర లేదు — లైవ్ రీడింగ్‌లు ఆటోమేటిక్‌గా సేవ్ అవుతాయి.';

  @override
  String historySamplesCount(int count) {
    return '$count రీడింగ్‌లు';
  }

  @override
  String get stageDevTitle => 'పంట ఎదుగుదల దశ';

  @override
  String get cropwatParamsTitle => 'FAO CROPWAT నీటిపారుదల వివరాలు';

  @override
  String cropwatDaysSuffix(int days) {
    return '$days రో';
  }

  @override
  String get cropwatDailyEtcLabel => 'ETc / రోజు';

  @override
  String get cropwatTawLabel => 'TAW (మి.మీ/మీ)';

  @override
  String get cropwatRawLabel => 'RAW (మి.మీ)';

  @override
  String get cropwatKyLabel => 'దిగుబడి గుణకం (Ky)';

  @override
  String get cropwatMaxRootLabel => 'గరిష్ట వేరు Zr';

  @override
  String get cropwatEffLabel => 'పద్ధతి సామర్థ్యం';

  @override
  String get calcTitle => 'పొలం నీరు & పంప్ సమయం క్యాలిక్యులేటర్';

  @override
  String get calcPlotAreaLabel => 'పొలం విస్తీర్ణం (m²)';

  @override
  String get calcPumpFlowLabel => 'పంప్ ప్రవాహం (లీ/నిమి)';

  @override
  String calcEt0SourceLive(String et0) {
    return 'లైవ్ Open-Meteo ET₀: $et0 మి.మీ/రోజు';
  }

  @override
  String get calcEt0SourceOffline => 'వాతావరణ ET₀ అంచనా (మి.మీ/రోజు)';

  @override
  String get calcEt0Cool => 'చల్లని 3.5';

  @override
  String get calcEt0Moderate => 'మధ్యస్థ 5.0';

  @override
  String get calcEt0Hot => 'వేడి 6.8';

  @override
  String get calcDailyLitersLabel => 'రోజువారీ నీరు';

  @override
  String get calcRuntimeLabel => 'పంప్ నడిచే సమయం';

  @override
  String get calcIntervalLabel => 'నీటి విరామం';

  @override
  String calcLitersUnit(String liters) {
    return '$liters లీ/రోజు';
  }

  @override
  String calcMinutesUnit(String mins) {
    return '$mins నిమి';
  }

  @override
  String calcDaysUnit(String days) {
    return '$days రోజులు';
  }

  @override
  String get advisoryPanelTitle => 'ఆన్‌లైన్ లైవ్ సలహా & అదనపు వ్యవసాయ సమాచారం';

  @override
  String get advisoryOfflineNote =>
      'లైవ్ తెగులు హెచ్చరిక మరియు NPK ఎరువుల ప్రణాళిక కోసం ఇంటర్నెట్ కనెక్ట్ చేయండి (తర్వాత ఆఫ్‌లైన్‌లో ఉంటుంది).';

  @override
  String get advisoryLoading =>
      'స్థానిక వాతావరణ ప్రమాదం & పంట సలహా తనిఖీ చేస్తోంది...';

  @override
  String get advisoryRefreshBtn => 'లైవ్ సలహా రిఫ్రెష్';

  @override
  String get advisoryFertigationLabel => 'NPK ఫెర్టిగేషన్ ప్రణాళిక';

  @override
  String get advisoryCompanionLabel => 'సహ-పంట & కోత సూచనలు';

  @override
  String get advisoryBotanicalLabel => 'వృక్షశాస్త్ర సమాచారం';

  @override
  String get tapPhotoZoomHint => 'జూమ్ చేయడానికి ఫోటో నొక్కండి';

  @override
  String get settingsAppearanceTitle => 'యాప్ థీమ్ (రూపం)';

  @override
  String get settingsAppearanceSub =>
      'బయట ఎండలో స్పష్టమైన లైట్ మోడ్, డార్క్ మోడ్ లేదా ఫోన్ సెట్టింగ్ ఎంచుకోండి.';

  @override
  String get themeSystem => 'సిస్టమ్';

  @override
  String get themeLight => 'లైట్';

  @override
  String get themeDark => 'డార్క్';

  @override
  String get themeQuickToggleTooltip => 'థీమ్ మార్చండి';

  @override
  String get tankShortLabel => 'ట్యాంక్';

  @override
  String get waitingTelemetryBeforePump =>
      'మాన్యువల్ పంప్ నియంత్రణకు ముందు లైవ్ సెన్సార్ రీడింగ్ కోసం వేచి ఉంది.';

  @override
  String get refreshTooltip => 'రిఫ్రెష్ & మళ్ళీ కనెక్ట్';

  @override
  String get openWifiSettingsBtn => 'ఫోన్ Wi-Fi సెట్టింగులు తెరవండి';

  @override
  String get autoReconnectTitle => 'ఆటో-రీకనెక్ట్ లింక్';

  @override
  String get autoReconnectSub =>
      'సిగ్నల్ ఆగిపోయినప్పుడు బ్లూటూత్ లేదా Wi-Fi ని ఆటోమేటిక్‌గా మళ్ళీ ప్రయత్నించండి.';

  @override
  String reconnectingStatus(int attempt, int maxAttempts) {
    return 'మళ్ళీ కనెక్ట్ అవుతోంది ($attempt/$maxAttempts)...';
  }

  @override
  String get wifiConnectHintManual =>
      'ఆటో-జాయిన్ కాకపోతే ఫోన్ సెట్టింగులలో \"AgroPulse-AP\" (పాస్‌వర్డ్: 12345678) కు కనెక్ట్ చేయండి.';

  @override
  String get catFieldCrops => 'క్షేత్ర పంటలు';

  @override
  String get selfHealingStatus => 'తిరిగి కనెక్ట్ / రీఫ్రెష్ అవుతోంది...';

  @override
  String get fixRetryBtn => 'సరిచేయి / మళ్ళీ ప్రయత్నించు';

  @override
  String get howToFixBtn => 'సహాయం';

  @override
  String get closeBtn => 'మూసివేయండి';

  @override
  String get deleteBtn => 'తొలగించు';

  @override
  String get errHelpHeader => 'ఎలా సరిచేయాలి';

  @override
  String get errHelpWifiTitle => 'Wi-Fi బ్రిడ్జ్ అందుబాటులో లేదు';

  @override
  String get errHelpWifiSummary =>
      'స్థానిక Wi-Fi లేదా ఇంటర్నెట్ ద్వారా మీ ESP32ని చేరుకోలేకపోయింది.';

  @override
  String get errHelpWifiStep1 =>
      'ESP32 ఆన్‌లో ఉందని మరియు ఫోన్‌కు దగ్గరగా ఉందని నిర్ధారించుకోండి.';

  @override
  String get errHelpWifiStep2 =>
      'ఫోన్ Wi-Fi సెట్టింగ్స్ తెరిచి \"AgroPulse-AP\" (పాస్‌వర్డ్: 12345678)లో చేరండి.';

  @override
  String get errHelpWifiStep3 =>
      'IP 192.168.4.1 మరియు పోర్ట్ 8888 ఉన్నాయో చూసి మళ్ళీ ప్రయత్నించు నొక్కండి.';

  @override
  String get errHelpBtTitle => 'బ్లూటూత్ డిస్‌కనెక్ట్ అయింది';

  @override
  String get errHelpBtSummary =>
      'AgroPulse-ESP32 లేదా HC-05 బ్లೂటూత్ లింక్ తెగిపోయింది లేదా దూరంగా ఉంది.';

  @override
  String get errHelpBtStep1 =>
      'బ్లూటూత్ ఆన్‌లో ఉంచి కంట్రోలర్ బాక్స్‌కు 8–10 మీటర్ల లోపు ఉండండి.';

  @override
  String get errHelpBtStep2 =>
      'AgroPulse IoT కి Nearby Devices / Location అనుమతి ఉందో లేదో చూడండి.';

  @override
  String get errHelpBtStep3 =>
      'మళ్ళీ ప్రయత్నించు నొక్కండి లేదా బ్లూటూత్ స్కానర్ నుండి \"AgroPulse-ESP32\" ఎంచుకోండి.';

  @override
  String get errHelpDryRunTitle => 'ట్యాంక్ ఖాళీ — డ్రై-రన్ రక్షణ లాక్';

  @override
  String get errHelpDryRunSummary =>
      'ట్యాంక్ స్థాయి <= 100 ఉన్నందున మోటార్ పాడవకుండా పంపు (D7) లాక్ చేయబడింది.';

  @override
  String get errHelpDryRunStep1 =>
      'A1 సెన్సార్ మునిగే వరకు (ADC > 120) నీటి ట్యాంక్ నింపండి.';

  @override
  String get errHelpDryRunStep2 =>
      'పంపు 2 కనెక్ట్ అయి ఉంటే AUTO మోడ్‌లో వేచి ఉండండి లేదా MANUALలో పంపు 2 ఆన్ చేయండి.';

  @override
  String get errHelpDryRunStep3 =>
      'ట్యాంక్ నిండుగా ఉన్నా రీడింగ్ <= 100 వస్తుంటే A1 సెన్సార్ వైర్లు తనిఖీ చేయండి.';

  @override
  String get errHelpStaleTitle => 'లైవ్ సెన్సార్ డేటా అందడం లేదు';

  @override
  String get errHelpStaleSummary =>
      '4 సెకన్లకు పైగా Arduino Uno నుండి సరైన DATA ఫ్రేమ్ రాలేదు.';

  @override
  String get errHelpStaleStep1 =>
      'తాజా సెన్సార్ డేటా కోసం రీఫ్రెష్ లేదా మళ్ళీ ప్రయత్నించు నొక్కండి.';

  @override
  String get errHelpStaleStep2 =>
      'Uno D10/D11 నుండి ESP32 GPIO17/GPIO16 వైరింగ్ (1k/2k డివైడర్‌తో) తనిఖీ చేయండి.';

  @override
  String get errHelpStaleStep3 =>
      'రెండు బోర్డులకు ఉమ్మడి GND మరియు స్థిరమైన 5V పవర్ ఉందో లేదో నిర్ధారించుకోండి.';

  @override
  String get errHelpTimeoutTitle => 'పంపు / సెట్టింగ్స్ కమాండ్ సమయం ముగిసింది';

  @override
  String get errHelpTimeoutSummary =>
      'వైర్‌లెస్ లింక్ ద్వారా బటన్ కమాండ్ పంపడం ఆలస్యమైంది.';

  @override
  String get errHelpTimeoutStep1 =>
      'ఫోన్ నుండి పంపులు ఆన్/ఆఫ్ చేయడానికి ముందుగా MANUAL మోడ్ ఎంచుకోండి.';

  @override
  String get errHelpTimeoutStep2 =>
      'కనెక్షన్ రిఫ్రెష్ చేయడానికి మళ్ళీ ప్రయత్నించు నొక్కండి.';

  @override
  String get errHelpTimeoutStep3 =>
      'ESP32 దగ్గరకు వెళ్ళండి లేదా సిగ్నల్ తక్కువగా ఉంటే Wi-Fi / Bluetooth మార్చండి.';

  @override
  String get addCustomCropBtn => 'పంటను జోడించు';

  @override
  String get addCustomCropTitle => 'కస్టమ్ పంటను జోడించండి';

  @override
  String get editCustomCropTitle => 'కస్టమ్ పంటను సవరించండి';

  @override
  String get customCropBadge => 'కస్టమ్';

  @override
  String get customCropNameLabel => 'పంట పేరు';

  @override
  String get customCropNameHint => 'ఉదా., స్ట్రాబెర్రీ, కొత్తిమీర, పసుపు';

  @override
  String get customCropCategoryLabel => 'పంట వర్గం';

  @override
  String get customCropNotesLabel =>
      'నీటిపారుదల, నేల లోతు & తెగులు నోట్స్ (ఐచ్ఛికం)';

  @override
  String get customCropNotesHint =>
      'ఉదా., సెన్సార్ 25 సెం.మీ లోతు; రోజూ ఉదయం 15 నిమిషాలు డ్రిప్';

  @override
  String get saveCustomCropBtn => 'పంటను సేవ్ చేయండి';

  @override
  String get customCropNameRequired => 'దయచేసి పంట పేరు నమోదు చేయండి.';

  @override
  String get customCropHysteresisErr =>
      'పంపు రక్షణ కోసం స్టాప్ % తప్పనిసరిగా స్టార్ట్ % కంటే కనీసం 5% ఎక్కువ ఉండాలి.';

  @override
  String get deleteCustomCropTitle => 'కస్టమ్ పంటను తొలగించాలా?';

  @override
  String deleteCustomCropMsg(String name) {
    return 'మీ ఆఫ్‌లైన్ గైడ్ నుండి \"$name\"ని తీసివేయాలా?';
  }

  @override
  String get customCropDefaultBestTime =>
      'తక్కువ ఆవిరి నష్టం కోసం ఉదయం (6–9 గంటలు)';

  @override
  String customCropDefaultFlowering(String band) {
    return 'పూత మరియు పిందె దశలో $band స్థిరమైన తేమ ఉంచండి';
  }

  @override
  String customCropDefaultFruiting(String band) {
    return 'తడి-పొడి హెచ్చుతగ్గులు లేకుండా కోత వరకు $band కొనసాగించండి';
  }

  @override
  String get customCropDefaultMethod =>
      'మల్చింగ్‌తో వేరు భాగానికి డ్రిప్ నీటిపారుదల';

  @override
  String get customCropDefaultTexture => 'నీరు బాగా ఇంకే ఒండ్రు నేల';

  @override
  String get customCropDefaultSoil =>
      'పై 25 సెం.మీ నేలను గుల్లగా ఉంచి నీరు నిలవకుండా చూడండి.';

  @override
  String get customCropDefaultMulch =>
      'తేమ తగ్గకుండా 5 సెం.మీ ఎండు గడ్డి లేదా ఆకుల మల్చ్ వేయండి.';

  @override
  String get customCropDefaultNutrients =>
      'పశువుల ఎరువు మరియు డ్రిప్ ద్వారా సమతుల్య NPK అందించండి.';

  @override
  String get customCropD1Name => 'వేరు కుళ్ళు / అధిక నీటి ఒత్తిడి';

  @override
  String get customCropD1Symptoms =>
      'నేల తడిగా ఉన్నప్పటికీ కింది ఆకులు పసుపు రంగులోకి మారి మొక్క వాడిపోతుంది';

  @override
  String customCropD1Cause(int stopPct) {
    return 'నేలలో నిరంతరం $stopPct% కంటే ఎక్కువ తేమ ఉంటే వేర్లకు గాలి ఆడదు';
  }

  @override
  String customCropD1Remedy(int startPct, int stopPct) {
    return '$startPct%–$stopPct% మధ్య ఆటోమేషన్ వాడి నీరు పోయే కాలువలు సరిచేయండి';
  }

  @override
  String get customCropD2Name => 'తేమ లోపంతో ఆకు ముడుత';

  @override
  String get customCropD2Symptoms =>
      'మధ్యాహ్నం ఆకులు లోపలికి ముడుచుకుని పూత ఎదుగుదల ఆగుతుంది';

  @override
  String customCropD2Cause(int startPct) {
    return 'ఎండ ఎక్కువగా ఉన్నప్పుడు నేల తేమ $startPct% కంటే తగ్గిపోవడం';
  }

  @override
  String customCropD2Remedy(int startPct, int stopPct) {
    return 'Uno కు ($startPct%–$stopPct%) పరిమితి సెట్ చేసి మల్చింగ్ వేయండి';
  }

  @override
  String get customCropD3Name => 'ఆకు మచ్చ తెగులు / బూడిద తెగులు';

  @override
  String get customCropD3Symptoms =>
      'ముదిరిన ఆకులపై గోధుమ రంగు మచ్చలు లేదా తెల్లని పొడి మచ్చలు';

  @override
  String get customCropD3Cause =>
      'సాయంత్రం పైనుండి నీరు చల్లడం వల్ల రాత్రంతా ఆకులు తడిగా ఉండడం';

  @override
  String get customCropD3Remedy =>
      'ఉదయం మాత్రమే వేర్ల వద్ద నీరు పోసి దట్టమైన కింది ఆకులు కత్తిరించండి';

  @override
  String get helpCenterTitle => 'సమస్యల పరిష్కారం & బగ్ రిపోర్ట్';

  @override
  String get helpCenterSub =>
      'సులభమైన పరిష్కారం కోసం సమస్యను నొక్కండి లేదా డయాగ్నోస్టిక్స్ పంపండి.';

  @override
  String get helpTopicWifi => 'Wi-Fi సమస్య';

  @override
  String get helpTopicBluetooth => 'బ్లూటూత్ లోపం';

  @override
  String get helpTopicDryRun => 'ట్యాంక్ ఖాళీ లాక్';

  @override
  String get helpTopicNoData => 'సెన్సార్ డేటా లేదు';

  @override
  String get helpTopicButtons => 'బటన్లు / టైమ్‌అవుట్';

  @override
  String get reportBugBtn => 'బగ్ రిపోర్ట్ చేయండి / డయాగ్నోస్టిక్స్ పంపండి';

  @override
  String get bugReportTitle => 'బగ్ రిపోర్ట్ చేయండి';

  @override
  String get bugReportSub =>
      'ఇటీవలి సీరియల్ లైన్లు, భాష, కనెక్షన్ మరియు లోపం వివరాలు ఆటోమేటిక్‌గా జతవుతాయి.';

  @override
  String get bugCategoryLabel => 'సమస్య వర్గం';

  @override
  String get bugCatButtons => 'బటన్ పని చేయడం లేదు';

  @override
  String get bugCatConnectivity => 'Wi-Fi / బ్లూటూత్ సమస్య';

  @override
  String get bugCatSensors => 'తప్పు సెన్సార్ రీడింగ్';

  @override
  String get bugCatUiCrash => 'యాప్ క్రాష్ / UI సమస్య';

  @override
  String get bugCatOther => 'ఇతరం';

  @override
  String get bugDescLabel => 'ఏమి జరిగింది? (ఐచ్ఛికం)';

  @override
  String get bugDescHint =>
      'ఉదా., Wi-Fi లో మాన్యువల్ పంపు 1 నొక్కినప్పుడు పనిచేయలేదు';

  @override
  String get bugDiagnosticsPreviewLabel => 'జతచేసిన డయాగ్నోస్టిక్ సారాంశం';

  @override
  String get copyReportBtn => 'రిపోర్ట్ కాపీ చేయి';

  @override
  String get shareReportBtn => 'రిపోర్ట్ షేర్ చేయి';

  @override
  String get bugReportCopiedMsg =>
      'డయాగ్నోస్టిక్ బగ్ రిపోర్ట్ క్లిప్‌బోర్డ్‌కు కాపీ చేయబడింది.';

  @override
  String get bugReportShareFallbackMsg =>
      'షేర్ మెనూ అందుబాటులో లేదు — రిపోర్ట్ క్లిప్‌బోర్డ్‌కు కాపీ చేయబడింది.';

  @override
  String get aboutTagline =>
      'స్మార్ట్ నీటిపారుదల · ఆరోగ్యకరమైన పంటలు · మెరుగైన రేపు';

  @override
  String get cropPotatoName => 'బంగాళదుంప';

  @override
  String get cropPotatoBestTime => 'ఉదయం (6–9 గంటలు); బోదెల్లో తేలికపాటి నీరు';

  @override
  String get cropPotatoSeedling => 'మొలక వచ్చే వరకు తేలికపాటి తేమ (రోజు 1–25)';

  @override
  String get cropPotatoFlowering =>
      'దుంప కట్టే దశలో ప్రతి 3–4 రోజులకు సమాన డ్రిప్ (55–80%)';

  @override
  String get cropPotatoFruiting =>
      'తొక్క గట్టిపడేందుకు తవ్వకానికి 10–12 రోజుల ముందు నీరు ఆపండి';

  @override
  String get cropPotatoMethod =>
      'ఎత్తైన బోదెలపై డ్రిప్ లేదా తేలికపాటి కాలువ నీరు';

  @override
  String get cropPotatoTexture => 'గుల్ల ఇసుక ఒండ్రు';

  @override
  String get cropPotatoSoil =>
      'గుల్లగా లోతైన బోదెలు (pH 5.5–6.5); నీరు నిలవనీయకండి.';

  @override
  String get cropPotatoMulch =>
      'దుంప వద్ద చల్లదనం కోసం 5 సెం.మీ వరి గడ్డి మల్చింగ్ వేయండి.';

  @override
  String get cropPotatoNutrients =>
      'నాటు వేసేటప్పుడు P/K మరియు 25, 45వ రోజున N + SOP పొటాష్ ఇవ్వండి.';

  @override
  String get cropPotatoD1Name => 'ఆలస్యపు మచ్చ తెగులు (లేట్ బ్లైట్)';

  @override
  String get cropPotatoD1Symptoms =>
      'ఆకుల చివర్లలో నీరు పట్టినట్లు నల్లటి మచ్చలు, కింద తెల్ల బూజు';

  @override
  String get cropPotatoD1Cause =>
      'సాయంత్రం నీరు పెట్టడం వల్ల రాత్రి ఆకుల్లో తేమ (>80%)';

  @override
  String get cropPotatoD1Remedy =>
      'ఉదయం మాత్రమే డ్రిప్ ఇచ్చి, మట్టి ఎగదోసి కాపర్ మందు పిచికారీ చేయండి';

  @override
  String get cropPotatoD2Name => 'నల్ల పొలుసు & కాండం కుళ్ళు';

  @override
  String get cropPotatoD2Symptoms =>
      'కాండంపై గోధుమ మచ్చలు మరియు దుంపలపై నల్లని పెంకు మచ్చలు';

  @override
  String get cropPotatoD2Cause => 'బోదెలలో చాలా రోజులు 82% పైగా నీరు నిలవడం';

  @override
  String get cropPotatoD2Remedy =>
      '55–80% మధ్య తేమ ఉంచి నీటి కాలువలు తెరిచి ట్రైకోడెర్మా వాడండి';

  @override
  String get cropPotatoD3Name => 'బోలు దుంపలు & గడ్డల పెరుగుదల';

  @override
  String get cropPotatoD3Symptoms =>
      'పగిలిన లేదా వంకర దుంపలు, లోపల బోలు ఖాళీ స్థలం';

  @override
  String get cropPotatoD3Cause =>
      'దుంప ఊరేటప్పుడు <45% ఎండిపోయి ఆపై ఒక్కసారిగా ఎక్కువ నీరు ఇవ్వడం';

  @override
  String get cropPotatoD3Remedy =>
      'సమాన పెరుగుదలకు AUTO 55–80% తేమ నియంత్రణ వాడండి';

  @override
  String get cropCabbageName => 'క్యాబేజీ';

  @override
  String get cropCabbageBestTime => 'గట్టి గడ్డల కోసం ఉదయం (6–9 గంటలు)';

  @override
  String get cropCabbageSeedling =>
      'నాటిన తర్వాత 15–25 రోజులు తేలికపాటి రోజువారీ తేమ';

  @override
  String get cropCabbageFlowering =>
      'ఆకులు చుట్టుకుని గడ్డ కట్టే సమయంలో 55–80% స్థిర తేమ';

  @override
  String get cropCabbageFruiting =>
      'గడ్డ కట్టిన తర్వాత ఒక్కసారిగా నీరెక్కువైతే పగులుతుంది; మితంగా ఇవ్వండి';

  @override
  String get cropCabbageMethod => 'జంట వరుసల్లో మైక్రో-డ్రిప్ నీటిపారుదల';

  @override
  String get cropCabbageTexture => 'సారవంతమైన ఒండ్రు నేల';

  @override
  String get cropCabbageSoil =>
      'తేమను నిలిపే ఒండ్రు నేల (pH 6.0–7.0) మరియు మంచి నీటి పోక.';

  @override
  String get cropCabbageMulch =>
      'సేంద్రియ గడ్డి మల్చ్ 25% తేమ ఆవిరవకుండా కాపాడుతుంది.';

  @override
  String get cropCabbageNutrients =>
      'వారానికి 19:19:19 + కాల్షియం నైట్రేట్; గడ్డ దశలో 0.15% బోరాన్ ఇవ్వండి.';

  @override
  String get cropCabbageD1Name => 'నల్ల కుళ్ళు తెగులు (బ్లాక్ రాట్)';

  @override
  String get cropCabbageD1Symptoms =>
      'ఆకుల అంచుల్లో V-ఆకారపు పసుపు మచ్చలు మరియు నల్లటి ఈనెలు';

  @override
  String get cropCabbageD1Cause =>
      'స్ప్రింక్లర్ నీటి తుంపరల వల్ల నేల నుండి ఆకులకు బ్యాక్టీరియా వ్యాప్తి';

  @override
  String get cropCabbageD1Remedy =>
      'డ్రిప్ ద్వారానే నీరందించి, పాడైన ఆకులు తీసివేసి వేప లేదా కాపర్ స్ప్రే చేయండి';

  @override
  String get cropCabbageD2Name => 'క్లబ్‌రూట్ & నారు కుళ్ళు';

  @override
  String get cropCabbageD2Symptoms =>
      'వంగపండు రంగుతో వాడిన మొక్కలు మరియు ఉబ్బిన వేర్లు';

  @override
  String get cropCabbageD2Cause =>
      'ఆమ్ల తడి నేలలో (>82%) పై వేర్ల చుట్టూ నీరు నిలవడం';

  @override
  String get cropCabbageD2Remedy =>
      '55–80% తేమ ఉంచి pH 6.5–7.0 చూసి ట్రైకోడెర్మా డ్రెంచ్ చేయండి';

  @override
  String get cropCabbageD3Name => 'గడ్డ పగలడం & ఆకు చివర మాడు';

  @override
  String get cropCabbageD3Symptoms =>
      'నీరు పెట్టిన తర్వాత బలిసిన క్యాబేజీ గడ్డలు అడ్డంగా పగిలిపోవడం';

  @override
  String get cropCabbageD3Cause =>
      'నేల <45% ఎండిపోయాక ఒక్కసారిగా 80% పైగా నీరు ఇవ్వడం';

  @override
  String get cropCabbageD3Remedy =>
      'Uno ద్వారా 55–80% స్థిర తేమ ఉంచి సకాలంలో కోత కోయండి';

  @override
  String get cropCauliflowerName => 'కాలీఫ్లవర్';

  @override
  String get cropCauliflowerBestTime =>
      'ఉదయం (6–9 గంటలు); సాయంత్రం పువ్వు తడవకుండా చూడండి';

  @override
  String get cropCauliflowerSeedling => 'వేర్లు పట్టే వరకు స్థిర తేమ (55–75%)';

  @override
  String get cropCauliflowerFlowering =>
      'పువ్వు మొదలయ్యే దశలో 55–78% సమాన డ్రిప్ నీరు ఇవ్వండి';

  @override
  String get cropCauliflowerFruiting =>
      'పువ్వు తయారైన దశలో నీరు ఎక్కువై కుళ్ళకుండా చూడండి';

  @override
  String get cropCauliflowerMethod =>
      'బోదెలపై డ్రిప్; పువ్వు వచ్చాక పైనుండి చల్లకండి';

  @override
  String get cropCauliflowerTexture => 'సారవంతమైన ఒండ్రు నేల';

  @override
  String get cropCauliflowerSoil =>
      'లోతైన సేంద్రియ ఒండ్రు (pH 6.0–7.0), నీరు నిలవకూడదు.';

  @override
  String get cropCauliflowerMulch =>
      'పువ్వు కట్టేటప్పుడు వేరు వేడి తగ్గించడానికి ఎండు గడ్డి మల్చ్ వేయండి.';

  @override
  String get cropCauliflowerNutrients =>
      'సమతుల్య NPK + కాల్షియం నైట్రేట్ + బోరాన్, మాలిబ్డినం.';

  @override
  String get cropCauliflowerD1Name => 'పువ్వు గోధుమ కుళ్ళు & బోలు కాండం';

  @override
  String get cropCauliflowerD1Symptoms =>
      'తెల్ల పువ్వుపై గోధుమ రంగు తడి మచ్చలు, కాండంలో బోలు రంధ్రం';

  @override
  String get cropCauliflowerD1Cause =>
      'తేమ హెచ్చుతగ్గుల వల్ల బోరాన్ అందక పువ్వు కుళ్ళిపోవడం';

  @override
  String get cropCauliflowerD1Remedy =>
      '50–75% స్థిర డ్రిప్ తేమ ఉంచి 0.2% బోరాక్స్ పిచికారీ చేయండి';

  @override
  String get cropCauliflowerD2Name => 'బూజు తెగులు (డౌనీ మిల్డ్యూ)';

  @override
  String get cropCauliflowerD2Symptoms =>
      'ఆకులపై పసుపు మచ్చలు మరియు పువ్వుపై నల్లటి మచ్చలు';

  @override
  String get cropCauliflowerD2Cause =>
      'సాయంత్రం ఆలస్యంగా నీరు పెట్టడం వల్ల రాత్రిపూట తేమ పెరగడం';

  @override
  String get cropCauliflowerD2Remedy =>
      'ఉదయం 9 లోపే డ్రిప్ నీరు ఇచ్చి ఆకులు తడవకుండా చూడండి';

  @override
  String get cropCauliflowerD3Name => 'బటనింగ్ (చిన్న పువ్వులు)';

  @override
  String get cropCauliflowerD3Symptoms =>
      'మొక్కల్లో ముందుగానే అతి చిన్న పువ్వులు రావడం';

  @override
  String get cropCauliflowerD3Cause =>
      'మొదటి 2–4 వారాలలో నీటి కొరత (<40%) వల్ల మొక్కకు ఒత్తిడి';

  @override
  String get cropCauliflowerD3Remedy =>
      'నాటిన మొదటి రోజు నుండే 50–75% తేమ కొనసాగించండి';

  @override
  String get cropCarrotName => 'క్యారెట్';

  @override
  String get cropCarrotBestTime => 'ఉదయం (6–9 గంటలు) తేలికపాటి సమాన నీరు';

  @override
  String get cropCarrotSeedling =>
      'మొలక కోసం పై 5 సెం.మీ మట్టి ఎండకుండా తేలికగా తడపండి';

  @override
  String get cropCarrotFlowering =>
      'తిన్నగా పొడవాటి దుంప పెరగడానికి 45–70% స్థిర తేమ';

  @override
  String get cropCarrotFruiting =>
      'తీపి పెరగడానికి తవ్వకానికి 5–7 రోజుల ముందు నీరు తగ్గించండి';

  @override
  String get cropCarrotMethod =>
      'రాళ్ళు లేని మృదువైన ఎత్తైన మడులపై డ్రిప్ నీటిపారుదల';

  @override
  String get cropCarrotTexture => 'లోతైన గుల్ల ఇసుక ఒండ్రు';

  @override
  String get cropCarrotSoil =>
      '35 సెం.మీ లోతు వరకు నేలను గుల్ల చేయండి; గడ్డలుంటే దుంపలు చీలుతాయి.';

  @override
  String get cropCarrotMulch =>
      'మొలకెత్తేటప్పుడు మట్టి బిగుసుకోకుండా పల్చని గడ్డి వేయండి.';

  @override
  String get cropCarrotNutrients =>
      'విత్తేటప్పుడు భాస్వరం, ఊరేటప్పుడు పొటాష్; పచ్చి పేడ వేయకండి.';

  @override
  String get cropCarrotD1Name => 'క్యారెట్ పగలడం & చీలడం';

  @override
  String get cropCarrotD1Symptoms =>
      'నారింజ రంగు దుంపలపై పైనుండి కిందకు నిలువు పగుళ్ళు';

  @override
  String get cropCarrotD1Cause =>
      'నేల <35% ఎండిపోయాక ఒక్కసారిగా >75% నీరు ఇవ్వడం';

  @override
  String get cropCarrotD1Remedy =>
      'సమాన తేమ కోసం Uno ను 45–70% వద్ద సెట్ చేసి ఉంచండి';

  @override
  String get cropCarrotD2Name => 'వేరు బుడిపె నులిపురుగు (నెమటోడ్)';

  @override
  String get cropCarrotD2Symptoms =>
      'సన్నని వేర్లపై బుడిపెలు మరియు గిడసబారి చీలిన క్యారెట్లు';

  @override
  String get cropCarrotD2Cause =>
      'వెచ్చని మడులలో నిరంతరం >75% తడి ఉండడం వల్ల నెమటోడ్లు పెరుగుతాయి';

  @override
  String get cropCarrotD2Remedy =>
      'విత్తే ముందు వేప పిండి వేసి 45–70% తేమ పాటిస్తూ పంట మార్పిడి చేయండి';

  @override
  String get cropCarrotD3Name => 'ఆల్టర్నేరియా ఆకు మాడు తెగులు';

  @override
  String get cropCarrotD3Symptoms =>
      'ఆకులపై పసుపు వలయంతో గోధుమ మచ్చలు ఏర్పడి ఎండుతాయి';

  @override
  String get cropCarrotD3Cause =>
      'తేమ వాతావరణంలో పైనుండి నీరు చల్లడం వల్ల ఆకులు తడవడం';

  @override
  String get cropCarrotD3Remedy =>
      'ఉదయం డ్రిప్ ద్వారా నీరిచ్చి, గాలి కోసం దట్టమైన మొక్కలు పల్చబరచండి';

  @override
  String get cropSugarcaneName => 'చెరకు';

  @override
  String get cropSugarcaneBestTime => 'ఉదయం లేదా చల్లని సాయంత్రం లోతైన సాళ్లలో';

  @override
  String get cropSugarcaneSeedling =>
      'మొక్కలు మొలకెత్తడానికి నిరంతర తేమ (రోజు 1–45, 55–80%)';

  @override
  String get cropSugarcaneFlowering =>
      'పెరుగుదల దశలో డ్రిప్ ద్వారా 60–85% తేమ కొనసాగించండి';

  @override
  String get cropSugarcaneFruiting =>
      'చక్కెర శాతం పెరగడానికి కోతకు 3 వారాల ముందు తేమ 40–60% కి తగ్గించండి';

  @override
  String get cropSugarcaneMethod =>
      'ఆకు మల్చింగ్‌తో జంట వరుస డ్రిప్ నీటిపారుదల';

  @override
  String get cropSugarcaneTexture => 'లోతైన బంక ఒండ్రు';

  @override
  String get cropSugarcaneSoil =>
      '90+ సెం.మీ లోతైన గాలి ఆడే నేల (pH 6.0–7.5), నీరు నిలవకూడదు.';

  @override
  String get cropSugarcaneMulch =>
      'తేమ నిలవడానికి మరియు కలుపు ఆపడానికి సాళ్ల మధ్య చెరకు ఆకు పరవండి.';

  @override
  String get cropSugarcaneNutrients =>
      '30 నుండి 180వ రోజు వరకు ప్రతి నెల డ్రిప్ ద్వారా N + K2O ఇవ్వండి.';

  @override
  String get cropSugarcaneD1Name => 'ఎర్ర కుళ్ళు తెగులు (రెడ్ రాట్)';

  @override
  String get cropSugarcaneD1Symptoms =>
      'పై ఆకు పసుపుగా మారి, చెరకు చీల్చితే తెల్ల చారలతో ఎర్ర గుజ్జు';

  @override
  String get cropSugarcaneD1Cause =>
      'పొలంలో నీరు నిలవడం వల్ల శిలీంధ్రం వేగంగా వ్యాపించడం';

  @override
  String get cropSugarcaneD1Remedy =>
      'నిలిచిన నీరు తీసివేసి, 55–85% డ్రిప్ వాడి, ఆరోగ్యకరమైన విత్తనాలు నాటండి';

  @override
  String get cropSugarcaneD2Name => 'నీటి నిల్వ వల్ల ముచ్చె కుళ్ళు / వడలు';

  @override
  String get cropSugarcaneD2Symptoms =>
      'నాటిన చెరకు ముచ్చెలు మొలకెత్తకముందే నల్లగా మారి కుళ్ళిపోతాయి';

  @override
  String get cropSugarcaneD2Cause =>
      'కొత్తగా నాటిన సాళ్లలో >85% నీరు నింపితే కళ్ళు కుళ్ళిపోతాయి';

  @override
  String get cropSugarcaneD2Remedy =>
      'మొదటి 45 రోజులు ఉదయం పూట 55–80% తేలికపాటి నీరు ఇవ్వండి';

  @override
  String get cropSugarcaneD3Name => 'తేమ లోపంతో పొట్టి కణుపులు & పడిపోవడం';

  @override
  String get cropSugarcaneD3Symptoms =>
      'ఉదయం 11కే ఆకులు చుట్టుకుని కణుపులు పొట్టిగా, పీచుగా మారతాయి';

  @override
  String get cropSugarcaneD3Cause =>
      'వేసవిలో పెరిగే దశలో 65% లోటు దాటాక కూడా నీరు ఆలస్యం చేయడం';

  @override
  String get cropSugarcaneD3Remedy =>
      'Uno సెన్సార్‌ను 50–60 సెం.మీ లోతులో ఉంచి 55–85% సెట్ చేయండి';

  @override
  String get cropMaizeName => 'మొక్కజొన్న';

  @override
  String get cropMaizeBestTime =>
      'ఉదయం (6–9 గంటలు); మోకాలి ఎత్తు & పిలక దశలో ముఖ్యం';

  @override
  String get cropMaizeSeedling =>
      'మట్టి బిగుసుకోకుండా మొలక కోసం తేలికపాటి తేమ (45–70%)';

  @override
  String get cropMaizeFlowering =>
      'ఈనె మరియు జుట్టు వచ్చే దశలో కచ్చితంగా 55–78% తేమ ఉంచండి';

  @override
  String get cropMaizeFruiting =>
      'గింజ పాలు పోసుకునే దశలో 45–68% ఉంచి, ఎండిన తర్వాత ఆపండి';

  @override
  String get cropMaizeMethod =>
      'బోదె-కాలువ పద్ధతి లేదా ప్రతి వరుసకు డ్రిప్ పైపు';

  @override
  String get cropMaizeTexture => 'లోతైన నీరు ఇంకే ఒండ్రు నేల';

  @override
  String get cropMaizeSoil =>
      'సారవంతమైన ఒండ్రు (pH 5.8–7.2); 48 గం. నీరు నిలిస్తే పెరుగుదల ఆగుతుంది.';

  @override
  String get cropMaizeMulch =>
      'వేసవిలో సాళ్ల మధ్య పంట వ్యర్థాల మల్చింగ్ వేయండి.';

  @override
  String get cropMaizeNutrients =>
      '1/3 బేసల్ NPK + మోకాలి ఎత్తు మరియు ఈనె దశలో యూరియా, జింక్ సల్ఫేట్.';

  @override
  String get cropMaizeD1Name => 'మొక్కజొన్న ఆకు మాడు తెగులు';

  @override
  String get cropMaizeD1Symptoms =>
      'కింది ఆకులపై సిగార్ ఆకారంలో పొడవాటి బూడిద-గోధుమ మచ్చలు';

  @override
  String get cropMaizeD1Cause =>
      'ఎక్కువ నీరు ఇవ్వడం వల్ల ఆకులపై మధ్యాహ్నం దాకా తేమ నిలవడం';

  @override
  String get cropMaizeD1Remedy =>
      'తెల్లవారుజామున నేలకే నీరందించి వరుసల మధ్య గాలి తగిలేలా చూడండి';

  @override
  String get cropMaizeD2Name => 'బూజు తెగులు / నీటి నిల్వ సమస్య';

  @override
  String get cropMaizeD2Symptoms =>
      'ఆకు మొదలు నుండి లేత పసుపు చారలు, గిడసబారిన పసుపు మొక్కలు';

  @override
  String get cropMaizeD2Cause => 'మొలక దశలో సాళ్లలో నీరు >80% నిలిచిపోవడం';

  @override
  String get cropMaizeD2Remedy =>
      'వరుసల చివర నీటి కాలువలు చేసి 45–75% మధ్య తేమ ఉంచండి';

  @override
  String get cropMaizeD3Name => 'కంకి చివర గింజ కట్టకపోవడం';

  @override
  String get cropMaizeD3Symptoms =>
      'మొక్కజొన్న కంకి చివర గింజలు లేకుండా ఖాళీగా ఉండడం';

  @override
  String get cropMaizeD3Cause =>
      'పరాగసంపర్క వారంలో నేల బాగా ఎండిపోయి నీటి కొరత రావడం';

  @override
  String get cropMaizeD3Remedy =>
      'ఈనె మరియు జుట్టు దశలో తప్పనిసరిగా 45–75% ఆటో షెడ్యూల్ వాడండి';

  @override
  String get soil1Label => 'నేల 1';

  @override
  String get soil2Label => 'నేల 2';

  @override
  String get temperatureTitle => 'ఉష్ణోగ్రత';

  @override
  String get humidityTitle => 'తేమ';

  @override
  String get liveDebugLabel => 'చివరి ప్యాకెట్';

  @override
  String get waitingJsonPacket => 'టెలిమెట్రీ ప్యాకెట్ కోసం వేచి ఉంది...';
}
