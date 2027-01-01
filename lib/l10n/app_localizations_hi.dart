// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'एग्रोपल्स IoT';

  @override
  String get langEnglish => 'English';

  @override
  String get langKannada => 'ಕನ್ನಡ';

  @override
  String get langHindi => 'हिन्दी';

  @override
  String get langTelugu => 'తెలుగు';

  @override
  String get selectLanguage => 'भाषा चुनें';

  @override
  String get navHome => 'होम';

  @override
  String get navGuide => 'फसल गाइड';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get navActivityHelp => 'गतिविधि और मदद';

  @override
  String get statusConnected => 'जुड़ा हुआ';

  @override
  String get statusDemo => 'डेमो मोड';

  @override
  String get statusScanning => 'खोज रहा है';

  @override
  String get statusConnecting => 'जुड़ रहा है';

  @override
  String get statusDisconnected => 'ऑफ़लाइन';

  @override
  String get statusError => 'त्रुटि';

  @override
  String get demoToggle => 'डेमो';

  @override
  String get connectBtn => 'कनेक्ट';

  @override
  String get disconnectBtn => 'डिस्कनेक्ट';

  @override
  String get btConnectChipTitle => 'ब्लूटूथ';

  @override
  String get btConnectChipSub => 'BLE / HC-05';

  @override
  String get wifiConnectChipTitle => 'वाई-फ़ाई';

  @override
  String get wifiConnectChipSub => 'ESP32 हॉटस्पॉट / IP';

  @override
  String connectedViaWifi(String address) {
    return 'वाई-फ़ाई से जुड़ा • $address';
  }

  @override
  String connectedViaBluetooth(String name) {
    return 'ब्लूटूथ से जुड़ा • $name';
  }

  @override
  String get noTelemetryYet => 'सेंसर रीडिंग का इंतज़ार है...';

  @override
  String updatedLive(String time) {
    return 'अपडेट $time (लाइव)';
  }

  @override
  String updatedSecondsAgo(String time, int seconds) {
    return 'अपडेट $time ($seconds सेकंड पहले)';
  }

  @override
  String staleDataWarning(int seconds) {
    return 'सिग्नल में देरी (>${seconds}s) — नई रीडिंग का इंतज़ार';
  }

  @override
  String get simPresetLabel => 'टेस्ट स्थिति:';

  @override
  String get presetBalanced => 'स्वस्थ खेत';

  @override
  String get presetDrySoil => 'सूखी मिट्टी';

  @override
  String get presetEmptyTank => 'खाली टैंक';

  @override
  String get presetWetSoil => 'गीली मिट्टी';

  @override
  String get btSheetTitle => 'ब्लूटूथ से कनेक्ट करें';

  @override
  String get btSheetSubtitle =>
      'ESP32 BLE (AgroPulse-ESP32) और HC-05 / HC-06 (9600 baud) समर्थित हैं।';

  @override
  String get wifiSheetTitle => 'वाई-फ़ाई से कनेक्ट करें (ESP32)';

  @override
  String get wifiSheetSubtitle =>
      'ग्रीनहाउस वाई-फ़ाई हॉटस्पॉट से जुड़ें या राउटर IP दर्ज कर \"अभी कनेक्ट करें\" दबाएँ।';

  @override
  String get wifiHotspotCardTitle => 'ESP32 हॉटस्पॉट डिफ़ॉल्ट';

  @override
  String get wifiSsidHint => 'वाई-फ़ाई नाम (SSID): AgroPulse-AP';

  @override
  String get wifiPasswordHint => 'पासवर्ड: 12345678';

  @override
  String get wifiConnectNowBtn => 'अभी कनेक्ट करें';

  @override
  String get recentWifiLabel => 'हाल के वाई-फ़ाई डिवाइस';

  @override
  String get scanBtBtn => 'ब्लूटूथ स्कैन';

  @override
  String get stopScanBtn => 'रोकें';

  @override
  String get lastPairedLabel => 'अंतिम ब्लूटूथ डिवाइस';

  @override
  String bluetoothDevicesCount(int count) {
    return 'ब्लूटूथ डिवाइस ($count)';
  }

  @override
  String get noDevicesFoundHint =>
      'AgroPulse-ESP32 या HC-05 खोजने के लिए \"ब्लूटूथ स्कैन\" दबाएँ।';

  @override
  String get bridgeIpLabel => 'होस्ट / IP पता';

  @override
  String get bridgePortLabel => 'पोर्ट';

  @override
  String get runOfflineDemoBtn => 'बिना हार्डवेयर के डेमो चलाएँ';

  @override
  String get pairedBadge => 'पेयर्ड';

  @override
  String get invalidHostPort => 'सही IP पता और पोर्ट (1–65535) दर्ज करें।';

  @override
  String get connectSubtitleDemo =>
      'अभ्यास मोड · किसी हार्डवेयर की ज़रूरत नहीं';

  @override
  String connectSubtitleConnecting(String name) {
    return '$name से जुड़ रहा है...';
  }

  @override
  String get connectSubtitleScanning => 'नज़दीकी ब्लूटूथ डिवाइस खोज रहा है...';

  @override
  String get connectSubtitleOffline =>
      'ऊपर ब्लूटूथ या वाई-फ़ाई चुनें, या डेमो चालू करें';

  @override
  String get awaitingTitle => 'आपके खेत की निगरानी के लिए तैयार';

  @override
  String get awaitingBody =>
      'ऊपर ब्लूटूथ या वाई-फ़ाई से कनेक्ट करें, या पंप व फसल सेटिंग्स जाँचने के लिए डेमो चालू करें।';

  @override
  String get startDemoBtn => 'डेमो शुरू करें';

  @override
  String get heroOfflineTitle => 'कंट्रोलर जुड़ा नहीं है';

  @override
  String get heroOfflineSubtitle =>
      'मिट्टी और पानी का स्तर देखने के लिए ऊपर \"ब्लूटूथ\" या \"वाई-फ़ाई\" चुनें, या \"डेमो\" चालू करें।';

  @override
  String get heroTankEmptyTitle => 'पानी का टैंक खाली है — पहले टैंक भरें';

  @override
  String get heroTankEmptySubtitle =>
      'मोटर सूखी चलकर खराब न हो इसलिए सिंचाई पंप सुरक्षित रूप से लॉक है।';

  @override
  String get heroIrrigatingTitle => 'मिट्टी सूखी है — अभी सिंचाई चल रही है';

  @override
  String heroIrrigatingSubtitle(int stopPct) {
    return 'मिट्टी की नमी $stopPct% पहुँचने तक सिंचाई पंप चलता रहेगा।';
  }

  @override
  String get heroDryPausedTitle => 'मिट्टी को पानी चाहिए — सिंचाई के लिए तैयार';

  @override
  String heroDryPausedSubtitle(int startPct) {
    return 'नमी $startPct% से कम है। ऑटो मोड रखें या नीचे पंप चालू करें।';
  }

  @override
  String get heroTankRefillingTitle =>
      'टैंक में पानी कम है — अभी टैंक भर रहा है';

  @override
  String get heroTankRefillingSubtitle =>
      'सिंचाई के लिए पर्याप्त पानी रखने हेतु टैंक रिफिल पंप चल रहा है।';

  @override
  String get heroHealthyTitle => 'मिट्टी स्वस्थ है — पानी की ज़रूरत नहीं';

  @override
  String get heroHealthySubtitle =>
      'आपकी फसलों के लिए मिट्टी की नमी और टैंक पानी दोनों सुरक्षित स्तर पर हैं।';

  @override
  String get soilMoistureTitle => 'मिट्टी की नमी';

  @override
  String get tankLevelTitle => 'पानी टैंक स्तर';

  @override
  String get soilBadgeDry => 'सूखी · पानी दें';

  @override
  String get soilBadgeOptimal => 'स्वस्थ';

  @override
  String get soilBadgeWet => 'बहुत गीली';

  @override
  String get badgeOffline => 'ऑफ़लाइन';

  @override
  String get tankBadgeEmpty => 'खाली';

  @override
  String get tankBadgeLow => 'कम';

  @override
  String get tankBadgeMedium => 'मध्यम';

  @override
  String get tankBadgeFull => 'भरा हुआ';

  @override
  String idealRangeLabel(int start, int stop) {
    return 'लक्ष्य: $start%–$stop%';
  }

  @override
  String refillTriggerLabel(int low) {
    return 'ऑटो रिफिल < $low';
  }

  @override
  String get refillingBadge => 'भर रहा है';

  @override
  String get calibratedSoilLabel => 'मिट्टी नमी %';

  @override
  String get technicalDetailsTitle => 'तकनीकी विवरण (सेंसर रॉ मान)';

  @override
  String get soilRawLabel => 'मिट्टी सेंसर रॉ (A0)';

  @override
  String get tankRawLabel => 'टैंक सेंसर रॉ (A1)';

  @override
  String get hysteresisBandLabel => 'ऑटो सिंचाई सीमा';

  @override
  String get dryRunFloorLabel => 'ड्राई-रन सुरक्षा सीमा';

  @override
  String get relayPin1Label => 'सिंचाई रिले पिन';

  @override
  String get relayPin2Label => 'टैंक रिफिल रिले पिन';

  @override
  String get pumpControlTitle => 'पानी पंप नियंत्रण';

  @override
  String get modeAutoLabel => 'ऑटोमैटिक (AUTO)';

  @override
  String get modeAutoSub => 'सेंसर से अपने-आप सिंचाई';

  @override
  String get modeManualLabel => 'मैनुअल (MANUAL)';

  @override
  String get modeManualSub => 'आप खुद ON / OFF करें';

  @override
  String get modeBadgeAuto => 'ऑटो मोड';

  @override
  String get modeBadgeManual => 'मैनुअल नियंत्रण';

  @override
  String get pump1Title => 'खेत सिंचाई पंप';

  @override
  String pump1SubAuto(int start, int stop) {
    return '$start% से नीचे ON · $stop% पर OFF';
  }

  @override
  String get pump1SubManual => 'फसल को अभी पानी देने के लिए नीचे बटन दबाएँ';

  @override
  String get pump1SubLocked => 'लॉक: टैंक खाली है — पहले टैंक भरें';

  @override
  String get pump2Title => 'टैंक भरने का पंप';

  @override
  String get pump2SubAuto => 'टैंक खाली होने पर अपने-आप भरता है';

  @override
  String get pump2SubManual => 'भंडारण टैंक भरने के लिए नीचे बटन दबाएँ';

  @override
  String get turnOnWatering => 'सिंचाई शुरू करें';

  @override
  String get turnOffWatering => 'सिंचाई बंद करें';

  @override
  String get turnOnRefill => 'टैंक भरना शुरू करें';

  @override
  String get turnOffRefill => 'टैंक भरना बंद करें';

  @override
  String get pumpRunning => 'चालू (ON)';

  @override
  String get pumpStopped => 'बंद (OFF)';

  @override
  String get pumpLocked => 'लॉक';

  @override
  String get dryRunBannerTitle => 'ड्राई-रन सुरक्षा सक्रिय';

  @override
  String dryRunBannerBody(int raw) {
    return 'पानी का टैंक खाली है (Raw: $raw <= 100)। मोटर को नुकसान से बचाने के लिए सिंचाई पंप सुरक्षित रूप से लॉक है।';
  }

  @override
  String get toastConnectFirst =>
      'पहले अपना डिवाइस कनेक्ट करें या डेमो मोड चालू करें।';

  @override
  String get toastDryRunLocked =>
      'सुरक्षा लॉक: टैंक खाली है! सिंचाई शुरू करने से पहले टैंक भरें।';

  @override
  String get toastSwitchToManual =>
      'पंप खुद चालू/बंद करने के लिए ऊपर मैनुअल (MANUAL) मोड चुनें।';

  @override
  String get guideTitle => 'सिंचित फसल गाइड';

  @override
  String get guideSubtitle =>
      'पूरी सिंचाई समय-सारणी, मिट्टी देखभाल और रोग नियंत्रण देखने के लिए किसी भी फसल को टैप करें।';

  @override
  String get searchCropHint => 'सिंचित फसल या रोग खोजें...';

  @override
  String get catAll => 'सभी फसलें';

  @override
  String get catVegetables => 'सब्जियाँ';

  @override
  String get catLeafy => 'पत्तेदार साग';

  @override
  String get catFruits => 'फल / बागवानी फसलें';

  @override
  String get waterNeedHigh => 'अधिक पानी';

  @override
  String get waterNeedModerate => 'मध्यम पानी';

  @override
  String get noCropsMatched => 'आपकी खोज से कोई फसल मेल नहीं खाती।';

  @override
  String cropThresholdsApplied(String crop, int start, int stop) {
    return '$crop की नमी सीमा ($start%–$stop%) लागू हो गई।';
  }

  @override
  String get detailAutoApplyTitle => 'लक्ष्य मिट्टी नमी व ऑटो-लागू करें';

  @override
  String get detailCriticalDryLabel => 'पंप चालू सीमा (नीचे)';

  @override
  String get detailStopTargetLabel => 'पंप बंद सीमा (लक्ष्य)';

  @override
  String get applyToControllerBtn => 'मेरे कंट्रोलर पर लागू करें';

  @override
  String get detailScheduleTitle => 'सिंचाई समय-सारणी और विधि';

  @override
  String get detailBestTimeLabel => 'सिंचाई का सही समय';

  @override
  String get detailSeedlingStage => 'पौध (रोपाई) अवस्था';

  @override
  String get detailFloweringStage => 'फूल आने की अवस्था';

  @override
  String get detailFruitingStage => 'फल व तुड़ाई अवस्था';

  @override
  String get detailMethodLabel => 'सुझाई गई सिंचाई विधि';

  @override
  String get detailSoilCareTitle => 'मिट्टी व पोषक तत्व देखभाल';

  @override
  String get detailSoilDrainageLabel => 'मिट्टी और जल निकासी';

  @override
  String get detailMulchLabel => 'नमी बचाने के लिए मल्चिंग';

  @override
  String get detailNutrientsLabel => 'जैविक व NPK पोषण';

  @override
  String get detailDiseasesTitle => 'सामान्य रोग और बचाव';

  @override
  String get symptomsLabel => 'शुरुआती लक्षण';

  @override
  String get detailCauseLabel => 'नमी / सिंचाई से होने वाला कारण';

  @override
  String get detailPreventionLabel => 'रोकथाम व उपचार';

  @override
  String get cropTomatoName => 'टमाटर';

  @override
  String get cropTomatoBestTime =>
      'सुबह जल्दी (6:00–8:30 AM) ताकि दोपहर तक पत्तियाँ सूख जाएँ';

  @override
  String get cropTomatoSeedling => 'हर 1–2 दिन में जड़ के पास हल्की सिंचाई';

  @override
  String get cropTomatoFlowering =>
      'हर 2 दिन में नियमित सिंचाई; नमी की कमी न होने दें';

  @override
  String get cropTomatoFruiting =>
      'फल फटने से बचाने के लिए हर 1–2 दिन में समान सिंचाई';

  @override
  String get cropTomatoMethod =>
      'जड़ क्षेत्र में इनलाइन ड्रिप सिंचाई; ऊपर से छिड़काव न करें';

  @override
  String get cropTomatoSoil =>
      'जल निकासी वाली दोमट मिट्टी (pH 6.0–6.8); उठी हुई क्यारियाँ रखें';

  @override
  String get cropTomatoMulch =>
      '5 सेमी सूखी पुआल या सिल्वर-ब्लैक मल्च 40% वाष्पीकरण रोकती है';

  @override
  String get cropTomatoNutrients =>
      'रोपाई में केंचुआ खाद + फल बनते समय कैल्शियम व पोटाश दें';

  @override
  String get cropTomatoD1Name => 'अगेती झुलसा (अल्टरनेरिया)';

  @override
  String get cropTomatoD1Symptoms =>
      'निचली पुरानी पत्तियों पर गहरे गोल धब्बे और पीला पड़ना';

  @override
  String get cropTomatoD1Cause =>
      'शाम को पत्तियाँ भीगना और प्रवाह सिंचाई से मिट्टी के छींटे';

  @override
  String get cropTomatoD1Remedy =>
      'निचली पत्तियाँ हटाएँ, केवल सुबह ड्रिप दें, नीम तेल (3 ml/L) या कॉपर स्प्रे करें';

  @override
  String get cropTomatoD2Name => 'ब्लॉसम एंड रॉट (फल तली सड़न)';

  @override
  String get cropTomatoD2Symptoms =>
      'हरे या पकते फल के निचले सिरे पर काला धँसा हुआ सूखा धब्बा';

  @override
  String get cropTomatoD2Cause =>
      'अत्यधिक सूखे के बाद अचानक अधिक पानी से कैल्शियम की कमी';

  @override
  String get cropTomatoD2Remedy =>
      'सेंसर से 45–75% स्थिर नमी बनाए रखें और कैल्शियम नाइट्रेट दें';

  @override
  String get cropChiliName => 'मिर्च / शिमला मिर्च';

  @override
  String get cropChiliBestTime => 'सुबह (6:30–9:00 AM)';

  @override
  String get cropChiliSeedling =>
      'हर 2 दिन में हल्की सिंचाई; ऊपरी मिट्टी नम रहे पर कीचड़ न हो';

  @override
  String get cropChiliFlowering =>
      'हर 2–3 दिन में मध्यम सिंचाई; हल्का अंतराल फल लगने में मदद करता है';

  @override
  String get cropChiliFruiting =>
      'मिर्च बढ़ते समय हर 2 दिन में नियमित ड्रिप सिंचाई';

  @override
  String get cropChiliMethod =>
      'मेड़ के बगल ड्रिप या उथली नाली (तने के पास पानी जमा न करें)';

  @override
  String get cropChiliSoil => 'तेज़ जल निकासी वाली बलुई दोमट उठी क्यारियाँ';

  @override
  String get cropChiliMulch =>
      'गर्मी में जड़ें ठंडी रखने के लिए सूखे पत्ते या धान की पुआल की मल्च';

  @override
  String get cropChiliNutrients =>
      'गोबर खाद + नीम खली; साप्ताहिक NPK 19:19:19 फर्टिगेशन';

  @override
  String get cropChiliD1Name => 'फायटोफ्थोरा जड़ व तना सड़न';

  @override
  String get cropChiliD1Symptoms =>
      'हरी पत्तियों के बावजूद पौधे का अचानक मुरझाना और तना काला पड़ना';

  @override
  String get cropChiliD1Cause => '75% से अधिक नमी और तने के पास पानी भरा रहना';

  @override
  String get cropChiliD1Remedy =>
      '38–70% सीमा रखें, जल निकासी सुधारें, जड़ में ट्राइकोडर्मा विरिडी घोल डालें';

  @override
  String get cropChiliD2Name => 'पत्ता मरोड़ व थ्रिप्स/माइट प्रकोप';

  @override
  String get cropChiliD2Symptoms =>
      'ऊपरी नई पत्तियों का नाव जैसा ऊपर मुड़ना और कल्लों का रुकना';

  @override
  String get cropChiliD2Cause =>
      'लंबे समय सूखा रहने (<30%) से पौधा कमज़ोर होकर कीट बढ़ते हैं';

  @override
  String get cropChiliD2Remedy =>
      'समान नमी बनाए रखें, 5% नीम बीज अर्क या सल्फर का छिड़काव करें';

  @override
  String get cropOkraName => 'भिंडी';

  @override
  String get cropOkraBestTime => 'सुबह जल्दी (6:00–8:30 AM)';

  @override
  String get cropOkraSeedling => 'पौधा 15 सेमी का होने तक हर 3 दिन में';

  @override
  String get cropOkraFlowering => 'कलियाँ खिलते समय हर 2–3 दिन में';

  @override
  String get cropOkraFruiting => 'लगातार तुड़ाई के दौरान हर 2 दिन में';

  @override
  String get cropOkraMethod => 'कतार में ड्रिप लाइन या बारी-बारी नाली सिंचाई';

  @override
  String get cropOkraSoil =>
      'अच्छी जल निकासी वाली उपजाऊ बलुई-दोमट मिट्टी (pH 6.0–7.5)';

  @override
  String get cropOkraMulch =>
      'कतारों के बीच धान की भूसी या सूखी घास नमी बचाती है';

  @override
  String get cropOkraNutrients =>
      'बुवाई में कम्पोस्ट + एज़ोस्पिरिलम; 30 दिन बाद नाइट्रोजन खुराक';

  @override
  String get cropOkraD1Name => 'चूर्णिल आसिता (पाउडरी मिल्ड्यू)';

  @override
  String get cropOkraD1Symptoms =>
      'पुरानी पत्तियों के ऊपर और नीचे सफेद आटे जैसा पाउडर जमा होना';

  @override
  String get cropOkraD1Cause => 'ग्रीनहाउस में अधिक उमस और लगातार गीली मिट्टी';

  @override
  String get cropOkraD1Remedy =>
      '40–70% नमी रखें, पौधों में दूरी बढ़ाएँ, खट्टी छाछ या सल्फर (2 g/L) स्प्रे करें';

  @override
  String get cropOkraD2Name => 'पीला शिरा मोज़ेक रोग';

  @override
  String get cropOkraD2Symptoms =>
      'पत्तियों की नसें चमकीली पीली होकर फलियां छोटी व सफेद पड़ जाना';

  @override
  String get cropOkraD2Cause =>
      'सिंचाई में उतार-चढ़ाव व गर्म मौसम में सफेद मक्खी का बढ़ना';

  @override
  String get cropOkraD2Remedy =>
      'संक्रमित पौधे तुरंत उखाड़ें, समान सिंचाई व पीला चिपचिपा जाल/नीम तेल अपनाएँ';

  @override
  String get cropBrinjalName => 'बैंगन';

  @override
  String get cropBrinjalBestTime => 'सुबह (6:00–9:00 AM)';

  @override
  String get cropBrinjalSeedling => 'रोपाई के 2 सप्ताह तक हर 2–3 दिन में';

  @override
  String get cropBrinjalFlowering => 'फूल झड़ने से रोकने के लिए हर 2 दिन में';

  @override
  String get cropBrinjalFruiting =>
      'चमकदार व मीठे फलों के लिए हर 2 दिन में स्थिर नमी';

  @override
  String get cropBrinjalMethod => 'पौधे के पास ड्रिप सिंचाई या मेड़-नाली विधि';

  @override
  String get cropBrinjalSoil =>
      'गहरी दोमट जल निकासी वाली मिट्टी; पानी ठहरने वाली चिकनी मिट्टी से बचें';

  @override
  String get cropBrinjalMulch =>
      'पुआल मल्च मिट्टी के छींटे रोकती है और जड़ तापमान संतुलित रखती है';

  @override
  String get cropBrinjalNutrients => 'सड़ी गोबर खाद + फल आते समय राख या पोटाश';

  @override
  String get cropBrinjalD1Name => 'बैक्टीरियल विल्ट (उकठा)';

  @override
  String get cropBrinjalD1Symptoms =>
      'बिना पीले हुए हरी पत्तियों का अचानक लटकना; तना पानी में रखने पर सफेद स्राव';

  @override
  String get cropBrinjalD1Cause =>
      'गर्म मिट्टी में जलभराव (>75%) से जीवाणु तेज़ी से जड़ में प्रवेश करते हैं';

  @override
  String get cropBrinjalD1Remedy =>
      '42–72% नमी रखें, स्यूडोमोनास/ट्राइकोडर्मा डालें और रोगी पौधे हटाएँ';

  @override
  String get cropBrinjalD2Name => 'फोमोप्सिस झुलसा व फल सड़न';

  @override
  String get cropBrinjalD2Symptoms =>
      'पत्तियों पर भूरे गोल धब्बे और फलों पर धँसा हुआ नरम सड़न';

  @override
  String get cropBrinjalD2Cause =>
      'तेज़ सिंचाई से निचले फलों पर मिट्टी व पानी के छींटे पड़ना';

  @override
  String get cropBrinjalD2Remedy =>
      'केवल ड्रिप सिंचाई करें, भारी टहनियों को सहारा दें और जैव-फफूंदनाशी छिड़कें';

  @override
  String get cropCucumberName => 'खीरा';

  @override
  String get cropCucumberBestTime =>
      'सुबह जल्दी (रात में पत्तियाँ कभी गीली न छोड़ें)';

  @override
  String get cropCucumberSeedling =>
      'उथली जड़ों के लिए रोज़ या एक दिन छोड़कर हल्की ड्रिप';

  @override
  String get cropCucumberFlowering =>
      'रोज़ मध्यम ड्रिप; सूखे से परागण और फल सेटिंग घटती है';

  @override
  String get cropCucumberFruiting =>
      'फल कड़वे न हों इसलिए रोज़ नियमित सिंचाई ज़रूरी';

  @override
  String get cropCucumberMethod =>
      'मचान कतार की जड़ में धीमी प्रवाह वाली ड्रिप टेप';

  @override
  String get cropCucumberSoil =>
      'हल्की, जैविक खाद युक्त, तेज़ जल निकासी वाली उठी बलुई-दोमट क्यारी';

  @override
  String get cropCucumberMulch =>
      'सिल्वर-ब्लैक प्लास्टिक या साफ पुआल मल्च फलों को सड़न से बचाती है';

  @override
  String get cropCucumberNutrients =>
      'प्रचुर कम्पोस्ट + साप्ताहिक 19:19:19 व पोटैशियम घोल';

  @override
  String get cropCucumberD1Name => 'डाउनी मिल्ड्यू (मृदुरोमिल आसिता)';

  @override
  String get cropCucumberD1Symptoms =>
      'पत्तियों के ऊपर कोणीय पीले धब्बे और नीचे धूसर-बैंगनी रुई जैसा जमाव';

  @override
  String get cropCucumberD1Cause =>
      'रात भर पत्तियाँ गीली रहना और 80% से अधिक रुकी हुई उमस';

  @override
  String get cropCucumberD1Remedy =>
      'सुबह ही सिंचाई करें (50–80%), ग्रीनहाउस हवादार रखें और नीम तेल स्प्रे करें';

  @override
  String get cropCucumberD2Name => 'पिथियम जड़ व रूईदार सड़न';

  @override
  String get cropCucumberD2Symptoms =>
      'ज़मीन के पास बेल का गलकर गिरना या ज़मीन छूते फलों पर सफेद रुई जैसी फफूंद';

  @override
  String get cropCucumberD2Cause =>
      'खराब जल निकासी व अत्यधिक गीली क्यारियाँ (>85%)';

  @override
  String get cropCucumberD2Remedy =>
      'बेल को मचान पर चढ़ाएँ, नमी <=80% रखें और ट्राइकोडर्मा हरज़ियानम डालें';

  @override
  String get cropSpinachName => 'पालक और पत्तेदार साग';

  @override
  String get cropSpinachBestTime => 'सुबह जल्दी (6:00–8:00 AM)';

  @override
  String get cropSpinachSeedling =>
      'पपड़ी जमने से रोकने को रोज़ हल्की फुहार या ड्रिप';

  @override
  String get cropSpinachFlowering =>
      'जल्दी डंठल निकलने से रोकने को हर 1–2 दिन में हल्की सिंचाई';

  @override
  String get cropSpinachFruiting =>
      'कटाई से पहले सुबह हल्की सिंचाई पत्तियाँ ताज़ा रखती है';

  @override
  String get cropSpinachMethod =>
      'सुबह माइक्रो-स्प्रिंकलर या पास-पास बिछी ड्रिप लाइन';

  @override
  String get cropSpinachSoil =>
      'भुरभुरी उपजाऊ दोमट मिट्टी जहाँ सतह पर पानी न ठहरे';

  @override
  String get cropSpinachMulch =>
      'बारीक कम्पोस्ट की ऊपरी परत सतह की नमी बनाए रखती है';

  @override
  String get cropSpinachNutrients =>
      'हर 15 दिन में नाइट्रोजन युक्त केंचुआ खाद या जीवामृत';

  @override
  String get cropSpinachD1Name => 'डैम्पिंग ऑफ (आर्द्र गलन)';

  @override
  String get cropSpinachD1Symptoms =>
      'नन्हें पौधे मिट्टी की सतह के पास गलकर गिर जाते हैं';

  @override
  String get cropSpinachD1Cause =>
      'सतह पर पानी जमा होना और अत्यधिक गीली मिट्टी (>85%)';

  @override
  String get cropSpinachD1Remedy =>
      '80% पर पानी रोकें, घनी पौध विरल करें और ट्राइकोडर्मा का उपयोग करें';

  @override
  String get cropSpinachD2Name => 'सर्कोस्पोरा पत्ती धब्बा';

  @override
  String get cropSpinachD2Symptoms =>
      'पत्तियों पर गहरे किनारे वाले छोटे हल्के भूरे गोल धब्बे';

  @override
  String get cropSpinachD2Cause =>
      'देर शाम सिंचाई से रात भर नाज़ुक पत्तियाँ भीगी रहना';

  @override
  String get cropSpinachD2Remedy =>
      'सिर्फ सुबह 55–80% नमी तक पानी दें और नीम या कम्पोस्ट चाय छिड़कें';

  @override
  String get cropOnionName => 'प्याज';

  @override
  String get cropOnionBestTime => 'सुबह (6:30–9:00 AM)';

  @override
  String get cropOnionSeedling =>
      'उथली जड़ों के लिए हर 2–3 दिन में हल्की सिंचाई';

  @override
  String get cropOnionFlowering =>
      'पत्ती और कंद विकास के दौरान हर 3 दिन में नियमित पानी';

  @override
  String get cropOnionFruiting =>
      'गर्दन झुकने पर पानी कम करें (खुदाई से 10 दिन पहले बंद करें)';

  @override
  String get cropOnionMethod => 'उठी क्यारियों पर ड्रिप टेप सिंचाई';

  @override
  String get cropOnionSoil =>
      'भुरभुरी बलुई-दोमट मिट्टी; जलभराव बिल्कुल सहन नहीं करता';

  @override
  String get cropOnionMulch =>
      'बारीक कटी पुआल जड़ों को ठंडा रखती है व खरपतवार रोकती है';

  @override
  String get cropOnionNutrients =>
      'सल्फर युक्त कम्पोस्ट + शुरुआती NPK; कंद पकते समय नाइट्रोजन बंद करें';

  @override
  String get cropOnionD1Name => 'बैंगनी धब्बा (पर्पल ब्लॉच)';

  @override
  String get cropOnionD1Symptoms =>
      'पत्तियों पर पीले घेरे वाले धँसे हुए बैंगनी रंग के धब्बे';

  @override
  String get cropOnionD1Cause =>
      'लगातार ओस या ऊपर से पानी और गीली क्यारियाँ (>75%)';

  @override
  String get cropOnionD1Remedy =>
      'ड्रिप से 45–70% नमी रखें, शाम की सिंचाई बंद करें और नीम/कॉपर स्प्रे करें';

  @override
  String get cropOnionD2Name => 'कंद आधार सड़न';

  @override
  String get cropOnionD2Symptoms =>
      'पत्तियों के सिरे पीले होकर सूखना और कंद के नीचे मुलायम पानीदार सड़न';

  @override
  String get cropOnionD2Cause =>
      'कंद पकते समय अधिक नमी (>70%) से फ्यूज़ेरियम सड़न बढ़ती है';

  @override
  String get cropOnionD2Remedy =>
      'कंद पकने पर नमी सीमा घटाएँ, जल निकासी सुधारें व ट्राइकोडर्मा डालें';

  @override
  String get cropBananaName => 'केला';

  @override
  String get cropBananaBestTime => 'सुबह (6:00–10:00 AM)';

  @override
  String get cropBananaSeedling =>
      'जड़ पकड़ने तक हर 2 दिन में पौधे के चारों ओर पानी';

  @override
  String get cropBananaFlowering =>
      'फूल/घौद निकलते समय रोज़ या एक दिन छोड़ नियमित ड्रिप';

  @override
  String get cropBananaFruiting =>
      'फल भरने के लिए हर 1–2 दिन में भरपूर ड्रिप सिंचाई';

  @override
  String get cropBananaMethod =>
      'रिंग-बेसिन ड्रिप सिंचाई (प्रति पौधा 2 ड्रिपर)';

  @override
  String get cropBananaSoil =>
      '1 मीटर तक जल निकासी वाली गहरी उपजाऊ दोमट मिट्टी';

  @override
  String get cropBananaMulch =>
      'केले के सूखे पत्तों की मोटी मल्च नमी को लंबे समय तक रोकती है';

  @override
  String get cropBananaNutrients =>
      'अधिक पोषण वाली फसल: गोबर खाद + पोटाश (MOP/राख) व जैव-उर्वरक';

  @override
  String get cropBananaD1Name => 'पनामा उकठा (फ्यूज़ेरियम विल्ट)';

  @override
  String get cropBananaD1Symptoms =>
      'पुरानी निचली पत्तियाँ किनारे से पीली पड़कर डंठल से टूटकर लटकती हैं';

  @override
  String get cropBananaD1Cause =>
      'अम्लीय और पानी भरे थालों (>85% नमी) से रोग तेज़ी से फैलता है';

  @override
  String get cropBananaD1Remedy =>
      'बाढ़ सिंचाई बंद कर 55–80% ड्रिप दें, चूना + ट्राइकोडर्मा व स्यूडोमोनास डालें';

  @override
  String get cropBananaD2Name => 'सिगाटोका पत्ती धब्बा';

  @override
  String get cropBananaD2Symptoms =>
      'ऊपरी पत्तियों पर पीली धारियाँ जो बाद में काले-भूरे सूखे धब्बों में बदलती हैं';

  @override
  String get cropBananaD2Cause =>
      'घनी कैनोपी में उमस और अतिरिक्त सकर न हटाने से गीली मिट्टी';

  @override
  String get cropBananaD2Remedy =>
      'अतिरिक्त सकर काटें, रोगग्रस्त पत्तियाँ हटाएँ और जल निकासी दुरुस्त रखें';

  @override
  String get cropPapayaName => 'पपीता';

  @override
  String get cropPapayaBestTime => 'सुबह जल्दी (6:00–8:30 AM)';

  @override
  String get cropPapayaSeedling =>
      'मुख्य तने से दूर हर 2–3 दिन में हल्की सिंचाई';

  @override
  String get cropPapayaFlowering =>
      'फूल झड़ने से रोकने को हर 2–3 दिन में मध्यम ड्रिप';

  @override
  String get cropPapayaFruiting =>
      'गर्मी में हर 2 दिन में; सर्दी या बारिश में आधा पानी दें';

  @override
  String get cropPapayaMethod => 'तने से 30–45 सेमी दूर डबल-रिंग ड्रिप सिंचाई';

  @override
  String get cropPapayaSoil =>
      'अत्यंत अच्छी जल निकासी वाली बलुई-दोमट; 24 घंटे पानी भरने से भी जड़ गल सकती है';

  @override
  String get cropPapayaMulch =>
      'तने से 15 सेमी बाहर रिंग मल्च डालें (गीली मल्च तने से न सटाएँ)';

  @override
  String get cropPapayaNutrients =>
      'कम्पोस्ट + बोरोन/जिंक सूक्ष्म पोषक तत्व + मीठे फल हेतु पोटाश';

  @override
  String get cropPapayaD1Name => 'तना व जड़ सड़न (कॉलर रॉट)';

  @override
  String get cropPapayaD1Symptoms =>
      'ज़मीन के पास तने की छाल गलकर पिलपिली होना, पत्तियाँ पीली पड़कर पेड़ गिरना';

  @override
  String get cropPapayaD1Cause =>
      'प्रवाह सिंचाई से तने के चारों ओर पानी जमा होना (>72% नमी)';

  @override
  String get cropPapayaD1Remedy =>
      'तने से 30 सेमी दूर 45–70% ड्रिप चलाएँ, चारों ओर मिट्टी चढ़ाएँ व ट्राइकोडर्मा डालें';

  @override
  String get cropPapayaD2Name => 'चूर्णिल आसिता (पाउडरी मिल्ड्यू)';

  @override
  String get cropPapayaD2Symptoms =>
      'पत्तियों की निचली सतह पर सफेद पाउडर और समय से पहले पत्ते झड़ना';

  @override
  String get cropPapayaD2Cause =>
      'घनी छतरी के नीचे उमस और पत्तियों पर पानी का छिड़काव';

  @override
  String get cropPapayaD2Remedy =>
      'सिर्फ जड़ क्षेत्र में पानी दें, पुराने सूखे डंठल हटाएँ और सल्फर (2 g/L) या नीम स्प्रे करें';

  @override
  String get settingsCropPresetsTitle => 'त्वरित फसल प्रीसेट';

  @override
  String get settingsCropPresetsSub =>
      'आदर्श सिंचाई शुरू और बंद स्तर सेट करने के लिए सिंचित फसल चुनें।';

  @override
  String get settingsIrrigationTitle => 'ऑटोमैटिक सिंचाई स्तर';

  @override
  String get settingsIrrigationSub =>
      'खेत का पंप कब चालू और बंद हो, यह तय करें।';

  @override
  String get soilStartLabel => 'इससे कम होने पर सिंचाई शुरू करें';

  @override
  String get soilStopLabel => 'यहाँ पहुँचने पर सिंचाई बंद करें';

  @override
  String get settingsTankTitle => 'पानी टैंक भरने की सीमाएँ';

  @override
  String get settingsTankSub =>
      'नियंत्रित करता है कि टैंक रिफिल पंप कब चालू और बंद होगा।';

  @override
  String get tankLowLabel => 'इससे नीचे जाने पर टैंक भरें';

  @override
  String get tankFullLabel => 'यहाँ पहुँचने पर भरना बंद करें';

  @override
  String get safetyFloorNote =>
      'सुरक्षा नियम: टैंक रॉ <= 100 होने पर सिंचाई पंप हमेशा लॉक रहता है।';

  @override
  String get settingsCalibrationTitle => 'सेंसर कैलिब्रेशन (रॉ मान)';

  @override
  String get settingsCalibrationSub =>
      'तकनीकी सेटअप: नया मिट्टी सेंसर लगाने पर ही रॉ मान बदलें।';

  @override
  String get dryRawLabel => 'सूखी हवा रीडिंग (0%)';

  @override
  String get wetRawLabel => 'पानी में डूबा मान (100%)';

  @override
  String liveCalPreview(int raw, int pct) {
    return 'वर्तमान सेंसर रॉ $raw = इस सेटिंग में $pct%';
  }

  @override
  String get serialPayloadPreview => 'डिवाइस को भेजा जाने वाला कमांड';

  @override
  String get resetDefaultsBtn => 'डिफ़ॉल्ट मान';

  @override
  String get saveAndSyncBtn => 'सहेजें और डिवाइस को भेजें';

  @override
  String get saveAndSyncUnsavedBtn => 'सहेजें और डिवाइस को भेजें *';

  @override
  String get savedLocallyNote =>
      'फ़ोन में सहेजा गया। डिवाइस पर भेजने के लिए कनेक्ट करें।';

  @override
  String get syncedSuccessNote =>
      'सेटिंग्स सहेजी गईं और ग्रीनहाउस डिवाइस पर भेज दी गईं!';

  @override
  String get defaultsRestoredNote =>
      'डिफ़ॉल्ट मान वापस आ गए। लागू करने के लिए \"सहेजें और डिवाइस को भेजें\" दबाएँ।';

  @override
  String get errSoilStartRange => 'सिंचाई शुरू % 5% से 90% के बीच होना चाहिए।';

  @override
  String get errSoilStopRange => 'सिंचाई बंद % 10% से 98% के बीच होना चाहिए।';

  @override
  String get errSoilHysteresis =>
      'सिंचाई बंद % शुरू % से कम से कम 5% अधिक होना चाहिए।';

  @override
  String get errDryRawRange => 'ड्राई रॉ मान 100 से 1023 के बीच होना चाहिए।';

  @override
  String get errWetRawRange => 'वेट रॉ मान 0 से 900 के बीच होना चाहिए।';

  @override
  String get errCalSpan =>
      'ड्राई और वेट रॉ मानों में कम से कम 50 का अंतर होना चाहिए।';

  @override
  String get errTankLowRange =>
      'टैंक लो लिमिट 100 से अधिक (101–850) होनी चाहिए।';

  @override
  String get errTankFullGap =>
      'टैंक फुल लिमिट लो लिमिट से कम से कम 40 अधिक होनी चाहिए।';

  @override
  String get activityTabLabel => 'इतिहास';

  @override
  String get checklistTabLabel => 'हार्डवेयर जाँच';

  @override
  String get clearBtn => 'साफ़ करें';

  @override
  String get noActivityYet => 'अभी तक कोई पंप गतिविधि दर्ज नहीं हुई है।';

  @override
  String get waitingSerialFrames => '9600-baud सीरियल संदेशों का इंतज़ार है...';

  @override
  String get sendSerialHint => 'कमांड लिखें (जैसे MODE:MANUAL)';

  @override
  String get txBtn => 'भेजें';

  @override
  String get filterAll => 'सभी';

  @override
  String get filterRx => 'प्राप्त';

  @override
  String get filterTx => 'भेजे गए';

  @override
  String get liveScroll => 'लाइव';

  @override
  String get pausedScroll => 'रुका हुआ';

  @override
  String get serialMonitorTitle => 'रॉ सीरियल मॉनिटर (तकनीकी जाँच)';

  @override
  String get checklistHeader => 'हार्डवेयर और सुरक्षा जाँच सूची';

  @override
  String get checklistSub =>
      'पंप चालू करने से पहले हर सुरक्षा जाँच पूरी करें ताकि Uno और ESP32 सुरक्षित रहें।';

  @override
  String checklistProgress(int done, int total) {
    return '$total में से $done सुरक्षा जाँच पूरी';
  }

  @override
  String get wiringDiagramTitle => 'त्वरित पिन और पावर सारांश';

  @override
  String get wiringUnoToEsp =>
      'Uno D11 (TX, 5V) -> 1kΩ -> ESP32 GPIO16 (RX2) -> 2kΩ -> GND | Uno D10 <- ESP32 GPIO17';

  @override
  String get wiringRelays =>
      'रिले 1 (सिंचाई): Uno D7 (Active-LOW) | रिले 2 (रिफिल): Uno D8 (Active-LOW)';

  @override
  String get wiringSensors =>
      'मिट्टी सेंसर: A0 | टैंक सेंसर: A1 | OLED (0x3C): A4/A5 | बटन: D2, D3';

  @override
  String get chkLevelShifterTitle =>
      'Uno TX -> ESP32 RX2 पर 1kΩ + 2kΩ वोल्टेज डिवाइडर';

  @override
  String get chkLevelShifterDesc =>
      'ESP32 GPIO16 की सुरक्षा के लिए Uno के 5V TX (D11) को 3.3V में बदलता है।';

  @override
  String get chkFlybackTitle => '1N4007 फ्लाईबैक डायोड और पंप कैपेसिटर';

  @override
  String get chkFlybackDesc =>
      'हर DC पंप पर 1N4007 डायोड और 100–470µF + 0.1µF कैपेसिटर लगाएँ ताकि स्पार्क से Uno रीसेट न हो।';

  @override
  String get chkExternalPowerTitle =>
      'अलग पंप पावर सप्लाई व रिले JD-VCC आइसोलेशन';

  @override
  String get chkExternalPowerDesc =>
      'पंप और रिले कॉइल के लिए अलग 5V–12V सप्लाई उपयोग करें (Uno 5V पिन नहीं), JD-VCC जम्पर हटाएँ और GND जोड़ें।';

  @override
  String get chkWaterproofTitle => 'सेंसर इलेक्ट्रॉनिक्स की वॉटरप्रूफिंग';

  @override
  String get chkWaterproofDesc =>
      'ग्रीनहाउस की नमी से बचाने के लिए मिट्टी सेंसर (A0) के ऊपरी सर्किट पर हीट-श्रिंक या कोटिंग लगाएँ।';

  @override
  String get chkManualButtonsTitle => 'भौतिक मैनुअल बटन (D2 और D3) जाँचे गए';

  @override
  String get chkManualButtonsDesc =>
      'D2 (पंप 1) और D3 (छोटा दबाव: पंप 2, 1.5s दबाए रखें: AUTO) बटन बिना फ़ोन के भी नियंत्रण देते हैं।';

  @override
  String get actInitialized =>
      'ऐप तैयार है। ब्लूटूथ या वाई-फ़ाई जोड़ें, या डेमो मोड चालू करें।';

  @override
  String get actDemoStarted => 'डेमो मोड शुरू हुआ (सिमुलेटेड फार्म हार्डवेयर)।';

  @override
  String get actDemoStopped => 'डेमो मोड बंद किया गया।';

  @override
  String actConnected(String name, int baud) {
    return '$name से जुड़ा ($baud baud)।';
  }

  @override
  String actConnecting(String name) {
    return '$name से जुड़ रहा है...';
  }

  @override
  String get actDisconnected => 'कंट्रोलर से कनेक्शन बंद हुआ।';

  @override
  String actPump1On(int soilPct) {
    return 'खेत सिंचाई पंप चालू हुआ (मिट्टी: $soilPct%)';
  }

  @override
  String actPump1Off(int soilPct) {
    return 'खेत सिंचाई पंप बंद हुआ (मिट्टी: $soilPct%)';
  }

  @override
  String actPump2On(int tankRaw) {
    return 'टैंक रिफिल पंप चालू हुआ (टैंक Raw: $tankRaw)';
  }

  @override
  String actPump2Off(int tankRaw) {
    return 'टैंक रिफिल पंप बंद हुआ (टैंक Raw: $tankRaw)';
  }

  @override
  String actDryRunLocked(int tankRaw) {
    return 'सुरक्षा लॉक: टैंक खाली (Raw: $tankRaw) — सिंचाई पंप बंद किया गया।';
  }

  @override
  String actDryRunCleared(int tankRaw) {
    return 'टैंक में पानी भरा (Raw: $tankRaw) — ड्राई-रन लॉक हटाया गया।';
  }

  @override
  String actModeChanged(String mode) {
    return 'नियंत्रण मोड $mode में बदला गया।';
  }

  @override
  String actThresholdsSynced(int start, int stop, int low, int full) {
    return 'सिंचाई सीमाएँ भेजी गईं (मिट्टी $start%–$stop%, टैंक $low–$full)।';
  }

  @override
  String get actThresholdsSavedLocal =>
      'सीमाएँ फ़ोन में सहेजी गईं (भेजने के लिए डिवाइस कनेक्ट करें)।';

  @override
  String get actBlockedPump1 =>
      'सिंचाई रोकी गई: पानी का टैंक खाली है (<= 100)।';

  @override
  String get actAckCfg => 'डिवाइस पुष्टि: सिंचाई सीमाएँ मेमोरी में सहेजी गईं।';

  @override
  String get actAckCal =>
      'डिवाइस पुष्टि: सेंसर कैलिब्रेशन मेमोरी में सहेजा गया।';

  @override
  String actAckMode(String mode) {
    return 'डिवाइस पुष्टि: $mode मोड सक्रिय।';
  }

  @override
  String actAckPump(String detail) {
    return 'डिवाइस पुष्टि: $detail';
  }

  @override
  String actControllerErr(String code) {
    return 'डिवाइस चेतावनी: $code';
  }

  @override
  String get actStaleCleared =>
      '4 सेकंड से अधिक समय तक लाइव डेटा नहीं मिला — पुरानी रीडिंग हटाई गई।';

  @override
  String actScenarioApplied(String label) {
    return 'टेस्ट स्थिति लागू: $label';
  }

  @override
  String get detailBotanicalTitle => 'वानस्पतिक और मिट्टी विवरण';

  @override
  String get detailScientificLabel => 'वैज्ञानिक नाम';

  @override
  String get detailFamilyLabel => 'वनस्पति कुल';

  @override
  String get detailLifeCycleLabel => 'जीवन चक्र';

  @override
  String get detailHarvestLabel => 'फसल अवधि';

  @override
  String get lifeCycleAnnual => 'वार्षिक';

  @override
  String get lifeCycleBiennial => 'द्विवार्षिक फसल';

  @override
  String get lifeCyclePerennial => 'बहुवर्षीय';

  @override
  String harvestDaysFormat(String days) {
    return '$days दिन';
  }

  @override
  String get detailEnvSoilTitle => 'वातावरण व मिट्टी सेंसर गाइड';

  @override
  String get detailMoistureTargetMetric => 'मिट्टी की नमी';

  @override
  String get detailProbeDepthMetric => 'सेंसर गहराई';

  @override
  String get detailTempRangeMetric => 'उचित तापमान';

  @override
  String get detailAirHumidityMetric => 'हवा की नमी';

  @override
  String get detailIdealPhMetric => 'आदर्श मिट्टी pH';

  @override
  String get detailTextureSalinityMetric => 'मिट्टी व खारापन';

  @override
  String get detailSunlightMetric => 'रोज़ धूप';

  @override
  String sunlightHoursFormat(String hours) {
    return '$hours घंटे/दिन';
  }

  @override
  String get salinityLow => 'कम नमक सहनशील';

  @override
  String get salinityModerate => 'मध्यम नमक सहनशील';

  @override
  String get salinityHigh => 'उच्च नमक सहनशील';

  @override
  String get detailFaoScheduleTitle => 'FAO-56 चरणबद्ध सिंचाई तालिका';

  @override
  String get detailSeasonalWaterLabel => 'मौसमी पानी';

  @override
  String get detailDepletionFactorLabel => 'नमी कमी सीमा (p)';

  @override
  String depletionTriggerValue(int pct) {
    return '$pct% TAW सीमा';
  }

  @override
  String get stageInitialTitle => 'शुरुआती / रोपाई चरण';

  @override
  String get stageMidTitle => 'मध्य चरण (फूल व फल)';

  @override
  String get stageLateTitle => 'अंतिम / पकने का चरण';

  @override
  String get kcFactorLabel => 'Kc';

  @override
  String get stageTargetMoistureLabel => 'लक्ष्य नमी';

  @override
  String get riskOverWatering => 'ज़्यादा पानी का ख़तरा';

  @override
  String get riskIrregularMoisture => 'अनियमित नमी';

  @override
  String get riskFungalBacterial => 'फफूंद / जीवाणु';

  @override
  String get cropTomatoTexture => 'जल-निकासी वाली दोमट';

  @override
  String get cropChiliTexture => 'बलुई दोमट मिट्टी';

  @override
  String get cropOkraTexture => 'गहरी दोमट मिट्टी';

  @override
  String get cropBrinjalTexture => 'उपजाऊ सिल्ट दोमट';

  @override
  String get cropCucumberTexture => 'जैविक दोमट मिट्टी';

  @override
  String get cropSpinachTexture => 'नम उपजाऊ दोमट';

  @override
  String get cropOnionTexture => 'भुरभुरी बलुई दोमट';

  @override
  String get cropBananaTexture => 'गहरी जलोढ़ दोमट';

  @override
  String get cropPapayaTexture => 'अच्छी निकासी लाल दोमट';

  @override
  String get cropTomatoD3Name => 'फ्यूजेरियम उकठा (विल्ट)';

  @override
  String get cropTomatoD3Symptoms =>
      'निचली पत्तियां एक तरफ़ से पीली पड़ती हैं और दोपहर में पौधा मुरझाता है';

  @override
  String get cropTomatoD3Cause =>
      'गर्म जलभराव वाली जड़ें (>80% नमी) मिट्टी के फफूंद को अंदर जाने देती हैं';

  @override
  String get cropTomatoD3Remedy =>
      '45–75% ड्रिप नमी बनाए रखें, पानी न रुकने दें, ट्राइकोडर्मा विरिडी घोल डालें';

  @override
  String get cropChiliD3Name => 'एंथ्रेक्नोज़ (फल सड़न)';

  @override
  String get cropChiliD3Symptoms =>
      'हरी या पकती लाल मिर्च पर गहरे धंसे हुए गोल छल्लेदार धब्बे';

  @override
  String get cropChiliD3Cause =>
      'नमी भरे वातावरण में ऊपर से छिड़काव से बीजाणु फलों पर फैलते हैं';

  @override
  String get cropChiliD3Remedy =>
      'केवल सुबह जड़ क्षेत्र में सिंचाई करें, सड़े फल हटाकर नीम तेल या कॉपर छिड़कें';

  @override
  String get cropOkraD3Name => 'जड़ गाँठ और तना सड़न';

  @override
  String get cropOkraD3Symptoms =>
      'बौने पीले पौधे जिनकी जड़ों पर सूजी गाँठें दिखती हैं और सिंचाई के बाद सूखते हैं';

  @override
  String get cropOkraD3Cause =>
      'लगातार भीगी मिट्टी (>80%) जड़ों को सड़ाती है और मिट्टी के रोग बढ़ाती है';

  @override
  String get cropOkraD3Remedy =>
      'ऊंची मेड़ बनाएं, 45–75% नमी रखें, बुआई में नीम खली व ट्राइकोडर्मा मिलाएं';

  @override
  String get cropBrinjalD3Name => 'फूल झड़ना और छोटा पत्ता रोग';

  @override
  String get cropBrinjalD3Symptoms =>
      'तेज़ गर्मी में कलियां व फूल झड़ना या छोटे गुच्छेदार पीले पत्ते निकलना';

  @override
  String get cropBrinjalD3Cause =>
      'फूल आने के समय सूखे से अचानक बाढ़ जैसी सिंचाई का तनाव';

  @override
  String get cropBrinjalD3Remedy =>
      'समान 45–75% ड्रिप चक्र रखें, पुआल पलवार लगाएं, रोगी टहनियां काटें';

  @override
  String get cropCucumberD3Name => 'कड़वा फल और बतिया सूखना';

  @override
  String get cropCucumberD3Symptoms =>
      'खीरे के सिरे का कड़वा स्वाद या छोटे फलों का पीला पड़कर सिकुड़ना';

  @override
  String get cropCucumberD3Cause =>
      'फल बढ़ने के दौरान FAO p=50% सीमा से अधिक नमी की कमी';

  @override
  String get cropCucumberD3Remedy =>
      'सुबह ड्रिप से नमी 55–80% में रखें और कैल्शियम-पोटाश दें';

  @override
  String get cropSpinachD3Name => 'अगेती डंठल निकलना व नोक जलना';

  @override
  String get cropSpinachD3Symptoms =>
      'पत्ते जल्दी बीज वाले डंठल छोड़ते हैं और किनारों पर भूरी जलन दिखती है';

  @override
  String get cropSpinachD3Cause =>
      'उथली जड़ें (20–35 सेमी) दोपहर की गर्मी में p=20% सीमा से ज़्यादा सूख जाना';

  @override
  String get cropSpinachD3Remedy =>
      'ऊपरी 25 सेमी मिट्टी को 60–85% नमी पर ठंडा रखने को सुबह हल्की सिंचाई करें';

  @override
  String get cropOnionD3Name => 'कंद फटना व पत्ता नोक सूखना';

  @override
  String get cropOnionD3Symptoms =>
      'जुड़वां फटे हुए प्याज़ के कंद और पत्तियों की सूखी जली नोकें';

  @override
  String get cropOnionD3Cause =>
      'उथले कंद को 30% p-सीमा से अधिक सुखाने के बाद अचानक भारी सिंचाई करना';

  @override
  String get cropOnionD3Remedy =>
      '40–65% नमी पर हर 2–3 दिन हल्की सिंचाई करें और कटाई से 15 दिन पहले बंद करें';

  @override
  String get cropBananaD3Name => 'गौंद अटकना (चोक थ्रोट)';

  @override
  String get cropBananaD3Symptoms =>
      'केले का गुच्छा तने के अंदर फंस जाता है या फल छोटे व पतले रह जाते हैं';

  @override
  String get cropBananaD3Cause =>
      'घौद निकलते समय जड़ क्षेत्र में 35% TAW से ज़्यादा पानी की कमी';

  @override
  String get cropBananaD3Remedy =>
      'पूरे साल ड्रिप (60–85% नमी) और मोटी सूखी पत्तियों की मल्च बनाए रखें';

  @override
  String get cropPapayaD3Name => 'जलभराव पीलिया व फूल झड़ना';

  @override
  String get cropPapayaD3Symptoms =>
      'तेज़ सिंचाई या बारिश के कुछ दिनों बाद पूरा शीर्ष पीला पड़कर फूल झड़ जाते हैं';

  @override
  String get cropPapayaD3Cause =>
      'गीली मिट्टी (>72%) में पपीते की जड़ों को ऑक्सीजन न मिलने से पोषण रुकना';

  @override
  String get cropPapayaD3Remedy =>
      'ऊंची मेड़ पर तने से 30 सेमी दूर 45–70% रिंग-ड्रिप चलाएं और नाली खुली रखें';

  @override
  String get cloudConnectChipTitle => 'क्लाउड';

  @override
  String get cloudConnectChipSub => 'इंटरनेट / MQTT';

  @override
  String get wifiLocalSub => 'लोकल LAN / AP';

  @override
  String connectedViaCloud(String deviceId) {
    return 'क्लाउड से जुड़ा • $deviceId';
  }

  @override
  String get cloudDeviceOnlineBadge => 'कंट्रोलर ऑनलाइन';

  @override
  String get cloudDeviceOfflineBadge => 'कंट्रोलर ऑफ़लाइन (LWT)';

  @override
  String get cloudSheetTitle => 'क्लाउड इंटरनेट से जुड़ें (MQTT)';

  @override
  String get cloudSheetSubtitle =>
      '4G/5G या घर के Wi-Fi से कहीं से भी पंप चलाएं और नमी देखें।';

  @override
  String get mqttBrokerLabel => 'MQTT ब्रोकर होस्ट';

  @override
  String get mqttDeviceIdLabel => 'कंट्रोलर डिवाइस ID';

  @override
  String get mqttUseTlsLabel => 'TLS सुरक्षा (पोर्ट 8883)';

  @override
  String get mqttUserLabel => 'यूज़रनेम (वैकल्पिक)';

  @override
  String get mqttPassLabel => 'पासवर्ड (वैकल्पिक)';

  @override
  String get connectCloudBtn => 'क्लाउड MQTT जोड़ें';

  @override
  String get invalidMqttConfig =>
      'सही MQTT ब्रोकर होस्ट, पोर्ट और डिवाइस ID दर्ज करें।';

  @override
  String get espProvisionTitle => 'ESP32 राउटर व क्लाउड सेटअप';

  @override
  String get espProvisionSub =>
      'BLE या लोकल Wi-Fi से खेत के Wi-Fi + MQTT विवरण ESP32 मेमोरी में सेव करें।';

  @override
  String get routerSsidLabel => 'खेत Wi-Fi राउटर नाम (SSID)';

  @override
  String get routerPassLabel => 'राउटर पासवर्ड';

  @override
  String get sendToEsp32Btn => 'ESP32 मेमोरी में सेव करें';

  @override
  String get provisionRequiresLocal =>
      'ESP32 को राउटर सेटिंग भेजने के लिए पहले ब्लूटूथ या लोकल Wi-Fi से जुड़ें।';

  @override
  String get invalidProvisionInput =>
      'Wi-Fi SSID, MQTT ब्रोकर होस्ट और डिवाइस ID दर्ज करें।';

  @override
  String get wifiSavedFeedback =>
      'Wi-Fi व क्लाउड सेटिंग ESP32 ब्रिज पर भेजी गई!';

  @override
  String get weatherCardTitle => 'खेत मौसम व FAO ET₀';

  @override
  String get weatherOfflineHint =>
      'लाइव तापमान, बारिश की संभावना और FAO-56 ET₀ के लिए इंटरनेट जोड़ें।';

  @override
  String get weatherRefreshBtn => 'ताज़ा करें';

  @override
  String get weatherEt0Label => 'आज का ET₀';

  @override
  String get weatherRain12hLabel => '12 घंटे बारिश';

  @override
  String get rainSkipBannerTitle => 'बारिश का अनुमान — सिंचाई रोकें';

  @override
  String rainSkipBannerBody(int prob, String mm) {
    return 'अगले 12 घंटों में $prob% बारिश की संभावना ($mm मिमी)। पानी बचाने व जड़ सड़न रोकने के लिए पंप न चलाएं।';
  }

  @override
  String get farmLocationTitle => 'खेत का मौसम स्थान';

  @override
  String get changeLocationBtn => 'स्थान बदलें';

  @override
  String get locationLatLabel => 'अक्षांश (Lat)';

  @override
  String get locationLonLabel => 'देशांतर (Lon)';

  @override
  String get locationNameLabel => 'खेत / गाँव का नाम';

  @override
  String get saveLocationBtn => 'स्थान सहेजें';

  @override
  String get historyChartsTitle => 'मिट्टी व टैंक ट्रेंड इतिहास';

  @override
  String get historyWindow24h => '24 घंटे';

  @override
  String get historyWindow7d => '7 दिन';

  @override
  String get historySoilSeries => 'मिट्टी की नमी %';

  @override
  String get historyTankSeries => 'टैंक स्तर %';

  @override
  String get historyEmptyMsg =>
      'अभी कोई इतिहास नहीं — लाइव रीडिंग अपने आप सेव होंगी।';

  @override
  String historySamplesCount(int count) {
    return '$count रीडिंग';
  }

  @override
  String get stageDevTitle => 'फसल विकास चरण';

  @override
  String get cropwatParamsTitle => 'FAO CROPWAT सिंचाई पैरामीटर';

  @override
  String cropwatDaysSuffix(int days) {
    return '$days दिन';
  }

  @override
  String get cropwatDailyEtcLabel => 'ETc / दिन';

  @override
  String get cropwatTawLabel => 'TAW (मिमी/मी)';

  @override
  String get cropwatRawLabel => 'RAW (मिमी)';

  @override
  String get cropwatKyLabel => 'उपज गुणांक (Ky)';

  @override
  String get cropwatMaxRootLabel => 'अधिकतम जड़ Zr';

  @override
  String get cropwatEffLabel => 'सिंचाई दक्षता';

  @override
  String get calcTitle => 'खेत पानी व पंप समय कैलकुलेटर';

  @override
  String get calcPlotAreaLabel => 'खेत का क्षेत्रफल (m²)';

  @override
  String get calcPumpFlowLabel => 'पंप प्रवाह दर (ली/मिनट)';

  @override
  String calcEt0SourceLive(String et0) {
    return 'लाइव Open-Meteo ET₀: $et0 मिमी/दिन';
  }

  @override
  String get calcEt0SourceOffline => 'अनुमानित मौसम ET₀ (मिमी/दिन)';

  @override
  String get calcEt0Cool => 'ठंडा 3.5';

  @override
  String get calcEt0Moderate => 'मध्यम 5.0';

  @override
  String get calcEt0Hot => 'गर्म 6.8';

  @override
  String get calcDailyLitersLabel => 'दैनिक पानी';

  @override
  String get calcRuntimeLabel => 'पंप चलाने का समय';

  @override
  String get calcIntervalLabel => 'सिंचाई अंतराल';

  @override
  String calcLitersUnit(String liters) {
    return '$liters ली/दिन';
  }

  @override
  String calcMinutesUnit(String mins) {
    return '$mins मिनट';
  }

  @override
  String calcDaysUnit(String days) {
    return '$days दिन';
  }

  @override
  String get advisoryPanelTitle => 'ऑनलाइन लाइव सलाह व विस्तृत कृषि जानकारी';

  @override
  String get advisoryOfflineNote =>
      'लाइव कीट जोखिम और NPK खाद योजना पाने के लिए इंटरनेट जोड़ें (बाद में ऑफ़लाइन भी उपलब्ध रहेगी)।';

  @override
  String get advisoryLoading =>
      'स्थानीय मौसम जोखिम व फसल सलाह जांची जा रही है...';

  @override
  String get advisoryRefreshBtn => 'लाइव सलाह ताज़ा करें';

  @override
  String get advisoryFertigationLabel => 'NPK फर्टिगेशन योजना';

  @override
  String get advisoryCompanionLabel => 'सह-फसल व कटाई सुझाव';

  @override
  String get advisoryBotanicalLabel => 'वानस्पतिक संदर्भ';

  @override
  String get tapPhotoZoomHint => 'ज़ूम करने के लिए फ़ोटो दबाएं';

  @override
  String get settingsAppearanceTitle => 'ऐप थीम (दिखावट)';

  @override
  String get settingsAppearanceSub =>
      'धूप में साफ़ लाइट मोड, कम चमक डार्क मोड या फ़ोन की सेटिंग चुनें।';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get themeQuickToggleTooltip => 'थीम बदलें';

  @override
  String get tankShortLabel => 'टैंक';

  @override
  String get waitingTelemetryBeforePump =>
      'मैनुअल पंप नियंत्रण से पहले लाइव सेंसर रीडिंग की प्रतीक्षा की जा रही है।';

  @override
  String get refreshTooltip => 'रीफ़्रेश और रीकनेक्ट';

  @override
  String get openWifiSettingsBtn => 'फ़ोन की Wi-Fi सेटिंग्स खोलें';

  @override
  String get autoReconnectTitle => 'ऑटो-रीकनेक्ट लिंक';

  @override
  String get autoReconnectSub =>
      'सिग्नल कटने पर ब्लूटूथ या Wi-Fi से अपने आप फिर से जुड़ें।';

  @override
  String reconnectingStatus(int attempt, int maxAttempts) {
    return 'फिर से जुड़ रहा है ($attempt/$maxAttempts)...';
  }

  @override
  String get wifiConnectHintManual =>
      'ऑटो-कनेक्ट न होने पर फ़ोन सेटिंग्स में \"AgroPulse-AP\" (पासवर्ड: 12345678) से जुड़ें।';

  @override
  String get catFieldCrops => 'खेत की फसलें';

  @override
  String get selfHealingStatus => 'पुनः कनेक्ट / रीफ़्रेश हो रहा है...';

  @override
  String get fixRetryBtn => 'ठीक करें / पुनः प्रयास';

  @override
  String get howToFixBtn => 'मदद';

  @override
  String get closeBtn => 'बंद करें';

  @override
  String get deleteBtn => 'हटाएं';

  @override
  String get errHelpHeader => 'समस्या कैसे ठीक करें';

  @override
  String get errHelpWifiTitle => 'वाई-फ़ाई ब्रिज उपलब्ध नहीं है';

  @override
  String get errHelpWifiSummary =>
      'ऐप स्थानीय वाई-फ़ाई या इंटरनेट से आपके ESP32 तक नहीं जुड़ सका।';

  @override
  String get errHelpWifiStep1 =>
      'सुनिश्चित करें कि ESP32 चालू है और फ़ोन के पास है।';

  @override
  String get errHelpWifiStep2 =>
      'फ़ोन की वाई-फ़ाई सेटिंग में जाकर \"AgroPulse-AP\" (पासवर्ड: 12345678) से जुड़ें।';

  @override
  String get errHelpWifiStep3 =>
      'IP 192.168.4.1 और पोर्ट 8888 की जांच करें, फिर पुनः प्रयास दबाएं।';

  @override
  String get errHelpBtTitle => 'ब्लूटूथ कनेक्शन टूट गया';

  @override
  String get errHelpBtSummary =>
      'AgroPulse-ESP32 या HC-05 से ब्लूटूथ कनेक्शन टूट गया या रेंज से बाहर है।';

  @override
  String get errHelpBtStep1 =>
      'ब्लूटूथ चालू रखें और कंट्रोलर बॉक्स के 8–10 मीटर के भीतर रहें।';

  @override
  String get errHelpBtStep2 =>
      'सुनिश्चित करें कि AgroPulse IoT को Nearby Devices और Location अनुमति मिली है।';

  @override
  String get errHelpBtStep3 =>
      'पुनः प्रयास दबाएं या ब्लूटूथ स्कैनर से \"AgroPulse-ESP32\" फिर से चुनें।';

  @override
  String get errHelpDryRunTitle => 'टैंक खाली — ड्राई-रन सुरक्षा लॉक';

  @override
  String get errHelpDryRunSummary =>
      'टैंक स्तर <= 100 होने के कारण मोटर को जलने से बचाने के लिए सिंचाई पंप (D7) लॉक है।';

  @override
  String get errHelpDryRunStep1 =>
      'मुख्य टैंक में पानी भरें जब तक A1 सेंसर डूब न जाए (ADC > 120)।';

  @override
  String get errHelpDryRunStep2 =>
      'यदि पंप 2 जुड़ा है, तो AUTO मोड में प्रतीक्षा करें या MANUAL में पंप 2 चालू करें।';

  @override
  String get errHelpDryRunStep3 =>
      'यदि टैंक भरा है फिर भी मान <= 100 है, तो A1 सेंसर तारों की जांच करें।';

  @override
  String get errHelpStaleTitle => 'लाइव सेंसर डेटा प्राप्त नहीं हो रहा है';

  @override
  String get errHelpStaleSummary =>
      '4 सेकंड से अधिक समय से Arduino Uno से कोई वैध DATA फ़्रेम नहीं आया है।';

  @override
  String get errHelpStaleStep1 =>
      'ताज़ा डेटा मंगाने के लिए रीफ़्रेश या पुनः प्रयास बटन दबाएं।';

  @override
  String get errHelpStaleStep2 =>
      'Uno D10/D11 और ESP32 GPIO17/GPIO16 वायरिंग (तथा 1k/2k डिवाइडर) जांचें।';

  @override
  String get errHelpStaleStep3 =>
      'सुनिश्चित करें कि दोनों बोर्ड एक ही GND साझा करते हैं और उन्हें स्थिर 5V मिल रहा है।';

  @override
  String get errHelpTimeoutTitle => 'पंप / सेटिंग कमांड का समय समाप्त हो गया';

  @override
  String get errHelpTimeoutSummary =>
      'वायरलेस लिंक पर कमांड भेजने में बहुत अधिक समय लग गया।';

  @override
  String get errHelpTimeoutStep1 =>
      'फ़ोन से पंप चलाने के लिए पहले MANUAL मोड चुनें।';

  @override
  String get errHelpTimeoutStep2 =>
      'कनेक्शन को रीफ़्रेश करने के लिए पुनः प्रयास दबाएं।';

  @override
  String get errHelpTimeoutStep3 =>
      'ESP32 के पास जाएं या सिग्नल कमजोर होने पर वाई-फ़ाई और ब्लूटूथ में स्विच करें।';

  @override
  String get addCustomCropBtn => 'फ़सल जोड़ें';

  @override
  String get addCustomCropTitle => 'कस्टम फ़सल जोड़ें';

  @override
  String get editCustomCropTitle => 'कस्टम फ़सल संपादित करें';

  @override
  String get customCropBadge => 'कस्टम';

  @override
  String get customCropNameLabel => 'फ़सल का नाम';

  @override
  String get customCropNameHint => 'जैसे, स्ट्रॉबेरी, धनिया, हल्दी';

  @override
  String get customCropCategoryLabel => 'फ़सल श्रेणी';

  @override
  String get customCropNotesLabel =>
      'सिंचाई, मिट्टी की गहराई व रोग नोट्स (वैकल्पिक)';

  @override
  String get customCropNotesHint =>
      'जैसे, सेंसर 25 सेमी गहरा; रोज़ सुबह 15 मिनट ड्रिप चलाएं';

  @override
  String get saveCustomCropBtn => 'फ़सल सहेजें';

  @override
  String get customCropNameRequired => 'कृपया फ़सल का नाम दर्ज करें।';

  @override
  String get customCropHysteresisErr =>
      'पंप की सुरक्षा के लिए स्टॉप % स्तर स्टार्ट % से कम से कम 5% अधिक होना चाहिए।';

  @override
  String get deleteCustomCropTitle => 'कस्टम फ़सल हटाएं?';

  @override
  String deleteCustomCropMsg(String name) {
    return 'क्या अपने ऑफ़लाइन गाइड से \"$name\" को हटाया जाए?';
  }

  @override
  String get customCropDefaultBestTime => 'कम वाष्पीकरण के लिए सुबह (6–9 बजे)';

  @override
  String customCropDefaultFlowering(String band) {
    return 'फूल व फल बनने के समय $band की स्थिर नमी बनाए रखें';
  }

  @override
  String customCropDefaultFruiting(String band) {
    return 'तेज़ सूखा-गीला बदलाव न होने दें; पकने तक $band रखें';
  }

  @override
  String get customCropDefaultMethod =>
      'मल्चिंग के साथ जड़ क्षेत्र में ड्रिप सिंचाई';

  @override
  String get customCropDefaultTexture => 'अच्छी जल निकासी वाली दोमट मिट्टी';

  @override
  String get customCropDefaultSoil =>
      'ऊपरी 25 सेमी मिट्टी भुरभुरी रखें और पानी जमा न होने दें।';

  @override
  String get customCropDefaultMulch =>
      'नमी बचाने के लिए 5 सेमी सूखी घास या पत्तों की मल्च लगाएं।';

  @override
  String get customCropDefaultNutrients =>
      'गोबर की खाद व कंपोस्ट के साथ ड्रिप द्वारा संतुलित NPK दें।';

  @override
  String get customCropD1Name => 'जड़ सड़न / जलभराव तनाव';

  @override
  String get customCropD1Symptoms =>
      'गीली मिट्टी होने पर भी निचली पत्तियां पीली पड़कर पौधा मुरझाता है';

  @override
  String customCropD1Cause(int stopPct) {
    return 'मिट्टी में लगातार $stopPct% से अधिक नमी रहने से जड़ों में ऑक्सीजन घटती है';
  }

  @override
  String customCropD1Remedy(int startPct, int stopPct) {
    return '$startPct%–$stopPct% के बीच ऑटो सिंचाई रखें और जल निकासी सुधारें';
  }

  @override
  String get customCropD2Name => 'नमी की कमी से पत्ती मुड़ना';

  @override
  String get customCropD2Symptoms =>
      'दोपहर में पत्तियां किनारे से मुड़ती हैं और वृद्धि रुक जाती है';

  @override
  String customCropD2Cause(int startPct) {
    return 'तेज़ धूप में मिट्टी की नमी $startPct% से नीचे गिर जाना';
  }

  @override
  String customCropD2Remedy(int startPct, int stopPct) {
    return 'Uno में ($startPct%–$stopPct%) सीमा सेट करें और मल्च डालें';
  }

  @override
  String get customCropD3Name => 'फफूंद पत्ती धब्बा / चूर्णिल आसिता';

  @override
  String get customCropD3Symptoms =>
      'पुरानी पत्तियों पर भूरे धब्बे या सफेद चूर्ण जैसी परत दिखना';

  @override
  String get customCropD3Cause =>
      'शाम के समय ऊपर से पानी देने से रात भर पत्तियों का गीला रहना';

  @override
  String get customCropD3Remedy =>
      'केवल सुबह जड़ क्षेत्र में सिंचाई करें और घनी निचली पत्तियां हटाएं';

  @override
  String get helpCenterTitle => 'समस्या निवारण और बग रिपोर्ट';

  @override
  String get helpCenterSub =>
      'आसान समाधान के लिए समस्या चुनें या सपोर्ट को डायग्नोस्टिक्स भेजें।';

  @override
  String get helpTopicWifi => 'वाई-फ़ाई समस्या';

  @override
  String get helpTopicBluetooth => 'ब्लूटूथ समस्या';

  @override
  String get helpTopicDryRun => 'टैंक खाली लॉक';

  @override
  String get helpTopicNoData => 'सेंसर डेटा नहीं';

  @override
  String get helpTopicButtons => 'बटन / टाइमआउट';

  @override
  String get reportBugBtn => 'बग रिपोर्ट करें / डायग्नोस्टिक्स भेजें';

  @override
  String get bugReportTitle => 'बग रिपोर्ट करें';

  @override
  String get bugReportSub =>
      'हालिया सीरियल फ़्रेम, भाषा, कनेक्शन और त्रुटि स्थिति स्वतः संलग्न हो जाती है।';

  @override
  String get bugCategoryLabel => 'समस्या की श्रेणी';

  @override
  String get bugCatButtons => 'बटन काम नहीं कर रहा';

  @override
  String get bugCatConnectivity => 'वाई-फ़ाई / ब्लूटूथ समस्या';

  @override
  String get bugCatSensors => 'गलत सेंसर रीडिंग';

  @override
  String get bugCatUiCrash => 'ऐप क्रैश / UI समस्या';

  @override
  String get bugCatOther => 'अन्य';

  @override
  String get bugDescLabel => 'क्या हुआ? (वैकल्पिक)';

  @override
  String get bugDescHint =>
      'जैसे, वाई-फ़ाई पर मैनुअल पंप 1 दबाने पर प्रतिक्रिया नहीं मिली';

  @override
  String get bugDiagnosticsPreviewLabel => 'संलग्न डायग्नोस्टिक सारांश';

  @override
  String get copyReportBtn => 'रिपोर्ट कॉपी करें';

  @override
  String get shareReportBtn => 'रिपोर्ट शेयर करें';

  @override
  String get bugReportCopiedMsg =>
      'डायग्नोस्टिक बग रिपोर्ट क्लिपबोर्ड पर कॉपी हो गई है।';

  @override
  String get bugReportShareFallbackMsg =>
      'शेयर मेनू उपलब्ध नहीं — रिपोर्ट क्लिपबोर्ड पर कॉपी की गई है।';

  @override
  String get aboutTagline => 'स्मार्ट सिंचाई · स्वस्थ फसलें · बेहतर कल';

  @override
  String get cropPotatoName => 'आलू';

  @override
  String get cropPotatoBestTime => 'सुबह (6–9 बजे); मेड़ों के साथ हल्की सिंचाई';

  @override
  String get cropPotatoSeedling => 'अंकुरण तक हल्की नमी बनाए रखें (दिन 1–25)';

  @override
  String get cropPotatoFlowering =>
      'कंद बनते समय हर 3–4 दिन में समान ड्रिप सिंचाई (55–80%)';

  @override
  String get cropPotatoFruiting =>
      'छिलका सख्त करने के लिए खुदाई से 10–12 दिन पहले पानी बंद करें';

  @override
  String get cropPotatoMethod => 'उठी हुई मेड़ों पर ड्रिप या हल्की कूड़ सिंचाई';

  @override
  String get cropPotatoTexture => 'भुरभुरी बलुई दोमट';

  @override
  String get cropPotatoSoil =>
      'गहरी भुरभुरी मेड़ें (pH 5.5–6.5); जलभराव न होने दें।';

  @override
  String get cropPotatoMulch =>
      'कंद क्षेत्र को ठंडा रखने के लिए 5 सेमी धान पुआल मल्च डालें।';

  @override
  String get cropPotatoNutrients =>
      'रोपाई पर P/K व 25 और 45 दिन पर N + SOP पोटाश दें।';

  @override
  String get cropPotatoD1Name => 'पछेती झुलसा (लेट ब्लाइट)';

  @override
  String get cropPotatoD1Symptoms =>
      'पत्तियों पर पानी भीगे काले-भूरे धब्बे व नीचे सफेद फफूंद';

  @override
  String get cropPotatoD1Cause =>
      'शाम को सिंचाई से रात भर पत्तियों व हवा में नमी (>80%)';

  @override
  String get cropPotatoD1Remedy =>
      'सिर्फ सुबह ड्रिप चलाएं, मिट्टी चढ़ाएं, कॉपर फफूंदनाशी छिड़कें';

  @override
  String get cropPotatoD2Name => 'काली पपड़ी और तना सड़न';

  @override
  String get cropPotatoD2Symptoms =>
      'तने पर भूरे धंसे घाव और आलू पर काले धब्बे (काली पपड़ी)';

  @override
  String get cropPotatoD2Cause =>
      'मेड़ों में लगातार 82% से अधिक गीली मिट्टी बने रहना';

  @override
  String get cropPotatoD2Remedy =>
      '55–80% नमी चक्र रखें, जल निकासी खोलें, ट्राइकोडर्मा उपयोग करें';

  @override
  String get cropPotatoD3Name => 'खोखलापन व टेढ़े-मेढ़े कंद';

  @override
  String get cropPotatoD3Symptoms =>
      'फटे या टेढ़े आलू जिनके भीतर खोखली खाली जगह होती है';

  @override
  String get cropPotatoD3Cause =>
      'कंद फूलते समय <45% सूखे के बाद अचानक भारी पानी देना';

  @override
  String get cropPotatoD3Remedy =>
      'समान वृद्धि के लिए AUTO 55–80% सिंचाई सीमा लागू रखें';

  @override
  String get cropCabbageName => 'पत्तागोभी';

  @override
  String get cropCabbageBestTime => 'सख्त गोभी के लिए सुबह (6–9 बजे)';

  @override
  String get cropCabbageSeedling => 'रोपाई के बाद 15–25 दिन हल्की नियमित नमी';

  @override
  String get cropCabbageFlowering =>
      'पत्ते मुड़ने व गोभी बंधने पर लगातार 55–80% नमी रखें';

  @override
  String get cropCabbageFruiting =>
      'गोभी बंधने के बाद अधिक पानी से फल फट सकते हैं, संतुलित रखें';

  @override
  String get cropCabbageMethod => 'दोहरी कतार में माइक्रो-ड्रिप सिंचाई';

  @override
  String get cropCabbageTexture => 'उपजाऊ दोमट मिट्टी';

  @override
  String get cropCabbageSoil =>
      'नमी धारण करने वाली दोमट मिट्टी (pH 6.0–7.0) और अच्छी निकासी।';

  @override
  String get cropCabbageMulch =>
      'जैविक घास मल्च वाष्पीकरण को 25% तक कम करता है।';

  @override
  String get cropCabbageNutrients =>
      'साप्ताहिक 19:19:19 + कैल्शियम नाइट्रेट; गोभी बनते समय 0.15% बोरॉन दें।';

  @override
  String get cropCabbageD1Name => 'काला सड़न (ब्लैक रॉट)';

  @override
  String get cropCabbageD1Symptoms =>
      'पत्तियों के किनारों पर पीले V-आकार के धब्बे व काली नसें';

  @override
  String get cropCabbageD1Cause =>
      'स्प्रिंकलर की छींटों से जीवाणुओं का गीली पत्तियों तक फैलना';

  @override
  String get cropCabbageD1Remedy =>
      'केवल जड़ में ड्रिप से पानी दें, रोगग्रस्त पत्ते हटाएं, नीम/कॉपर छिड़कें';

  @override
  String get cropCabbageD2Name => 'क्लब-रूट और आर्द्रगलन';

  @override
  String get cropCabbageD2Symptoms =>
      'मुरझाई बैंगनी पौध और फूली हुई मोटी जड़ें';

  @override
  String get cropCabbageD2Cause =>
      'अम्लीय गीली मिट्टी (>82%) में जड़ों के पास पानी रुकना';

  @override
  String get cropCabbageD2Remedy =>
      '55–80% सिंचाई रखें, मिट्टी pH 6.5–7.0 सुधारें, ट्राइकोडर्मा डालें';

  @override
  String get cropCabbageD3Name => 'गोभी फटना व पत्ता झुलसना';

  @override
  String get cropCabbageD3Symptoms =>
      'सिंचाई के तुरंत बाद तैयार पत्तागोभी का फट जाना';

  @override
  String get cropCabbageD3Cause =>
      'मिट्टी <45% सूखने के बाद अचानक 80% से अधिक सिंचाई करना';

  @override
  String get cropCabbageD3Remedy =>
      'Uno से 55–80% नमी बनाए रखें और समय पर कटाई करें';

  @override
  String get cropCauliflowerName => 'फूलगोभी';

  @override
  String get cropCauliflowerBestTime =>
      'सुबह (6–9 बजे); शाम को फूल पर नमी न लगने दें';

  @override
  String get cropCauliflowerSeedling => 'जड़ जमने तक स्थिर हल्की नमी (55–75%)';

  @override
  String get cropCauliflowerFlowering =>
      'फूल निकलते समय 55–78% समान नमी दें वरना कली छोटी रहेगी';

  @override
  String get cropCauliflowerFruiting =>
      'तैयार फूलों के पास अधिक पानी न जमा होने दें';

  @override
  String get cropCauliflowerMethod =>
      'मेड़ों पर ड्रिप सिंचाई; फूल आने पर ऊपर से पानी न दें';

  @override
  String get cropCauliflowerTexture => 'समृद्ध जल-निकासी दोमट';

  @override
  String get cropCauliflowerSoil =>
      'गहरी जैविक दोमट (pH 6.0–7.0) और अच्छी जल निकासी।';

  @override
  String get cropCauliflowerMulch =>
      'फूल बनते समय जड़ का तापमान स्थिर रखने को पुआल मल्च डालें।';

  @override
  String get cropCauliflowerNutrients =>
      'संतुलित NPK + कैल्शियम नाइट्रेट + सूक्ष्म बोरॉन व मॉलिब्डेनम।';

  @override
  String get cropCauliflowerD1Name => 'फूल का भूरा सड़न व खोखला तना';

  @override
  String get cropCauliflowerD1Symptoms =>
      'सफेद फूल पर भूरे पानीदार धब्बे और तने में भूरा खोखलापन';

  @override
  String get cropCauliflowerD1Cause =>
      'तेज़ नमी बदलाव से बोरॉन अवशोषण रुकना व फूल गलना';

  @override
  String get cropCauliflowerD1Remedy =>
      '50–75% स्थिर ड्रिप नमी रखें व 0.2% बोरेक्स स्प्रे करें';

  @override
  String get cropCauliflowerD2Name => 'मृदुरोमिल आसिता (डाउनी मिल्ड्यू)';

  @override
  String get cropCauliflowerD2Symptoms =>
      'पत्तियों पर कोणीय पीले धब्बे व सफेद फूल पर काले धब्बे';

  @override
  String get cropCauliflowerD2Cause =>
      'देर शाम सिंचाई से रात्रि में अधिक आर्द्रता';

  @override
  String get cropCauliflowerD2Remedy =>
      'सुबह 9 बजे से पहले ही सिंचाई करें, पत्तियाँ सूखी रखें';

  @override
  String get cropCauliflowerD3Name => 'बटनिंग (छोटे-छोटे फूल)';

  @override
  String get cropCauliflowerD3Symptoms =>
      'पौधों में समय से पहले बहुत छोटे और कमजोर फूल आना';

  @override
  String get cropCauliflowerD3Cause =>
      'शुरुआती 2–4 सप्ताह में नमी <40% गिरने से जड़ों में तनाव';

  @override
  String get cropCauliflowerD3Remedy =>
      'रोपाई के पहले दिन से 50–75% नियमित नमी बनाए रखें';

  @override
  String get cropCarrotName => 'गाजर';

  @override
  String get cropCarrotBestTime => 'सुबह (6–9 बजे) हल्की समान सिंचाई';

  @override
  String get cropCarrotSeedling =>
      'अंकुरण तक ऊपरी 5 सेमी मिट्टी हल्की गीली रखें';

  @override
  String get cropCarrotFlowering =>
      'सीधी व लंबी गाजर के लिए 45–70% नियमित नमी बनाए रखें';

  @override
  String get cropCarrotFruiting =>
      'मिठास बढ़ाने हेतु खुदाई से 5–7 दिन पहले पानी कम कर दें';

  @override
  String get cropCarrotMethod =>
      'पत्थर-रहित मुलायम उठी क्यारियों पर ड्रिप सिंचाई';

  @override
  String get cropCarrotTexture => 'गहरी मुलायम बलुई दोमट';

  @override
  String get cropCarrotSoil =>
      '35 सेमी गहराई तक मिट्टी भुरभुरी रखें; ढेलों से जड़ें टेढ़ी होती हैं।';

  @override
  String get cropCarrotMulch =>
      'अंकुरण के समय पपड़ी से बचाने को पतली पुआल बिछाएं।';

  @override
  String get cropCarrotNutrients =>
      'बुवाई पर P व जड़ बढ़वार पर पोटाश दें; कच्ची गोबर खाद न डालें।';

  @override
  String get cropCarrotD1Name => 'गाजर का फटना व चटकना';

  @override
  String get cropCarrotD1Symptoms =>
      'गाजर की जड़ों में ऊपर से नीचे तक गहरी दरारें पड़ना';

  @override
  String get cropCarrotD1Cause =>
      'मिट्टी सूखने (<35%) के बाद अचानक >75% भारी पानी देना';

  @override
  String get cropCarrotD1Remedy =>
      'समान नमी के लिए Uno को 45–70% सीमा पर सेट रखें';

  @override
  String get cropCarrotD2Name => 'जड़-गांठ सूत्रकृमि (नेमाटोड)';

  @override
  String get cropCarrotD2Symptoms =>
      'जड़ों पर छोटी गांठें और छोटी बंटी हुई टेढ़ी गाजर';

  @override
  String get cropCarrotD2Cause =>
      'लगातार गीली गर्म क्यारियों (>75%) में नेमाटोड का बढ़ना';

  @override
  String get cropCarrotD2Remedy =>
      'बुवाई पूर्व नीम खली डालें, 45–70% नमी रखें, फसल चक्र अपनाएं';

  @override
  String get cropCarrotD3Name => 'ऑल्टरनेरिया पत्ती झुलसा';

  @override
  String get cropCarrotD3Symptoms =>
      'पत्तियों पर पीले किनारे वाले गहरे भूरे धब्बे व पत्तियों का सूखना';

  @override
  String get cropCarrotD3Cause =>
      'आर्द्र मौसम में ऊपर से सिंचाई द्वारा घनी पत्तियों का गीला रहना';

  @override
  String get cropCarrotD3Remedy =>
      'सुबह ड्रिप सिंचाई करें व हवा के लिए घनी कतारें विरल करें';

  @override
  String get cropSugarcaneName => 'गन्ना';

  @override
  String get cropSugarcaneBestTime =>
      'सुबह या ठंडी शाम में गहरी कूड़ों में सिंचाई';

  @override
  String get cropSugarcaneSeedling =>
      'गन्ने के अंकुरण हेतु हल्की नियमित सिंचाई (दिन 1–45, 55–80%)';

  @override
  String get cropSugarcaneFlowering =>
      'तेज़ बढ़वार अवस्था में ड्रिप द्वारा 60–85% नमी बनाए रखें';

  @override
  String get cropSugarcaneFruiting =>
      'चीनी/मिठास बढ़ाने हेतु कटाई से 3 सप्ताह पहले नमी 40–60% घटाएं';

  @override
  String get cropSugarcaneMethod =>
      'पत्ती मल्चिंग के साथ जोड़ी कतार ड्रिप सिंचाई';

  @override
  String get cropSugarcaneTexture => 'गहरी चिकनी दोमट';

  @override
  String get cropSugarcaneSoil =>
      '90+ सेमी गहरी उपजाऊ मिट्टी (pH 6.0–7.5) जिसमें पानी न रुके।';

  @override
  String get cropSugarcaneMulch =>
      'नमी बचाने और खरपतवार रोकने के लिए कतारों में गन्ने की पत्ती बिछाएं।';

  @override
  String get cropSugarcaneNutrients =>
      'दिन 30 से 180 तक हर महीने ड्रिप से N और पोटाश (K2O) दें।';

  @override
  String get cropSugarcaneD1Name => 'लाल सड़न रोग (रेड रॉट)';

  @override
  String get cropSugarcaneD1Symptoms =>
      'ऊपरी पत्ती पीली व गन्ना चीरने पर अंदर लाल गूदा व सफेद धारी';

  @override
  String get cropSugarcaneD1Cause =>
      'खेत में पानी भरने और जलभराव से फफूंद का तेज़ी से फैलना';

  @override
  String get cropSugarcaneD1Remedy =>
      'खेत से पानी निकालें, 55–85% ड्रिप चलाएं, स्वस्थ बीज उपयोग करें';

  @override
  String get cropSugarcaneD2Name => 'अधिक नमी में बीज सड़न / उकठा';

  @override
  String get cropSugarcaneD2Symptoms =>
      'बोई गई गन्ने की पोरियाँ अंकुरण से पहले काली पड़कर सड़ जाती हैं';

  @override
  String get cropSugarcaneD2Cause =>
      'ताज़ी बुवाई में >85% भारी पानी भरने से कलियों को हवा न मिलना';

  @override
  String get cropSugarcaneD2Remedy =>
      'पहले 45 दिन सिर्फ 55–80% के बीच हल्की सुबह की सिंचाई करें';

  @override
  String get cropSugarcaneD3Name => 'नमी तनाव से छोटी पोरियाँ व गिरना';

  @override
  String get cropSugarcaneD3Symptoms =>
      'दोपहर पहले पत्तियाँ मुड़ती हैं व गन्ने की पोरियाँ छोटी रह जाती हैं';

  @override
  String get cropSugarcaneD3Cause =>
      'तेज़ बढ़वार में 65% नमी ह्रास के बाद भी सिंचाई में देरी';

  @override
  String get cropSugarcaneD3Remedy =>
      'Uno सेंसर 50–60 सेमी गहराई पर लगाकर 55–85% सीमा सेट करें';

  @override
  String get cropMaizeName => 'मक्का';

  @override
  String get cropMaizeBestTime =>
      'सुबह (6–9 बजे); घुटने तक ऊंचाई व रेशे निकलते समय ज़रूरी';

  @override
  String get cropMaizeSeedling =>
      'मिट्टी पर पपड़ी न जमे, अंकुरण हेतु हल्की नमी (45–70%)';

  @override
  String get cropMaizeFlowering =>
      'मंजर व बाल निकलते समय (55–78%) बिल्कुल सूखा न पड़ने दें';

  @override
  String get cropMaizeFruiting =>
      'दाना भरते समय 45–68% रखें व भुट्टा सूखने पर पानी बंद करें';

  @override
  String get cropMaizeMethod =>
      'मेड़-नाली सिंचाई या प्रत्येक कतार में ड्रिप लाइन';

  @override
  String get cropMaizeTexture => 'गहरी जल-निकासी दोमट';

  @override
  String get cropMaizeSoil =>
      'उपजाऊ दोमट मिट्टी (pH 5.8–7.2); 48 घंटे जलभराव होने पर फसल रुक जाती है।';

  @override
  String get cropMaizeMulch =>
      'गर्मी में कतारों के बीच फसल अवशेष की मल्च बिछाएं।';

  @override
  String get cropMaizeNutrients =>
      '1/3 बेसल NPK + घुटने की ऊंचाई व मंजर आने पर यूरिया व जिंक सल्फेट।';

  @override
  String get cropMaizeD1Name => 'उत्तरी मक्का पत्ती झुलसा';

  @override
  String get cropMaizeD1Symptoms =>
      'निचली पत्तियों पर सिगार के आकार की लंबी भूरे-स्लेटी धारियां';

  @override
  String get cropMaizeD1Cause =>
      'अधिक सिंचाई से दोपहर तक पत्तियों पर लगातार नमी और ओस रहना';

  @override
  String get cropMaizeD1Remedy =>
      'केवल सुबह जड़ में सिंचाई करें और कतारों में हवा का प्रवाह रखें';

  @override
  String get cropMaizeD2Name => 'मृदुरोमिल आसिता / जलभराव तनाव';

  @override
  String get cropMaizeD2Symptoms =>
      'पत्ती के आधार से हल्की पीली धारियां और पीले छोटे पौधे';

  @override
  String get cropMaizeD2Cause => 'पौध अवस्था में कूड़ों में जलभराव (>80% नमी)';

  @override
  String get cropMaizeD2Remedy =>
      'कतारों के अंत में जल निकासी बनाएं व 45–75% नमी बनाए रखें';

  @override
  String get cropMaizeD3Name => 'दाना न भरना / मंजर सूखना';

  @override
  String get cropMaizeD3Symptoms =>
      'भुट्टे के सिरे पर दाने खाली रह जाना व सूखा मंजर';

  @override
  String get cropMaizeD3Cause =>
      'परागण के महत्वपूर्ण सप्ताह में मिट्टी अत्यधिक सूख जाना';

  @override
  String get cropMaizeD3Remedy =>
      'मंजर व रेशे निकलते समय सख्ती से 45–75% ऑटो सिंचाई चालू रखें';

  @override
  String get soil1Label => 'मिट्टी 1';

  @override
  String get soil2Label => 'मिट्टी 2';

  @override
  String get temperatureTitle => 'तापमान';

  @override
  String get humidityTitle => 'आर्द्रता';

  @override
  String get liveDebugLabel => 'अंतिम पैकेट';

  @override
  String get waitingJsonPacket => 'टेलीमेट्री पैकेट की प्रतीक्षा है...';
}
