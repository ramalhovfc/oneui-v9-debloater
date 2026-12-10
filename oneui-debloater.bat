REM ============================================================================
REM 1. ADB CONNECTION CHECK
REM ============================================================================

REM Lists connected Android devices over ADB to verify USB debugging is active.
REM Lost if skipped: No functionality lost (diagnostic check only).
adb devices

REM ============================================================================
REM 2. PRE-INSTALLED THIRD-PARTY & PARTNER BLOATWARE
REM ============================================================================

REM Meta (Facebook) App Manager: background updater/installer stub for Meta apps.
REM Lost: Automatic background updates/installs for Facebook, Messenger, and Instagram via Meta stub (Play Store still updates them).
adb shell pm disable-user com.facebook.appmanager

REM Meta (Facebook) Services: background helper service for Meta apps.
REM Lost: Some Meta in-app background integrations and push/discovery helpers.
adb shell pm disable-user com.facebook.services

REM Meta (Facebook) App Installer: system installer stub for preloaded Meta apps.
REM Lost: System-level stub installation of Meta apps (Play Store installation still works).
adb shell pm disable-user com.facebook.system

REM Instagram: preloaded Meta social media app.
REM Lost: Instagram app access (can still be reinstalled from Google Play Store).
adb shell pm disable-user com.instagram.android

REM Hiya Smart Call: third-party caller ID and spam detection provider in Samsung Phone.
REM Lost: Caller ID and spam/scam call warnings powered by Hiya in the stock dialer.
adb shell pm disable-user com.hiya.star

REM upday (Axel Springer): preloaded news feed on the leftmost home screen page in supported regions.
REM Lost: upday news feed page on One UI Home.
adb shell pm disable-user de.axelspringer.yana.zeropage

REM AppCloud / ironSource Aura OOBE: carrier/Samsung post-setup recommended app installer.
REM Lost: Promotional app recommendations after setup or system updates.
adb shell pm disable-user com.aura.oobe.samsung.gl

REM ============================================================================
REM 3. CARRIER, SETUP & PROVISIONING SERVICES
REM ============================================================================

REM Samsung Play Auto Installs (PAI) config: auto-installs carrier/OEM apps on initial setup.
REM Lost: Automatic installation of carrier/Samsung partner apps during first-time setup.
adb shell pm disable-user android.autoinstalls.config.samsung

REM Android Carrier Default App: handles carrier captive-portal and out-of-credit prompts.
REM Lost: Carrier-specific web redirect/notification handling when mobile data requires sign-in or top-up.
adb shell pm disable-user com.android.carrierdefaultapp

REM Google Carrier Wi-Fi: auto-connects to carrier-operated Passpoint Wi-Fi hotspots.
REM Lost: Automatic sign-in/offloading to carrier Wi-Fi hotspots.
adb shell pm disable-user com.google.android.apps.carrier.carrierwifi

REM SIM Toolkit (SIM 1): carrier applet menu stored on the primary SIM card.
REM Lost: Carrier-provided SIM menu services (e.g., mobile banking/balance USSD menus on older SIMs).
adb shell pm disable-user com.android.stk

REM SIM Toolkit 2 (SIM 2): carrier applet menu for the secondary SIM slot.
REM Lost: Carrier-provided SIM menu services on the second SIM.
adb shell pm disable-user com.android.stk2

REM OMA Client Provisioning: processes carrier SMS configuration messages for APN/MMS.
REM Lost: Automatic over-the-air APN/MMS configuration messages from your mobile carrier (manual APN setup still works).
adb shell pm disable-user com.wsomacp

REM Samsung OMC (Open Market Customization) Agent: applies regional/carrier customization and bloatware.
REM Lost: Carrier/CSC-specific app auto-installs and regional carrier configuration updates.
adb shell pm disable-user com.samsung.android.app.omcagent

REM Samsung Carrier ID (CID) Manager: detects SIM changes and triggers carrier CSC configuration.
REM Lost: Automatic carrier/region switching and carrier config prompts when swapping SIM cards.
adb shell pm disable-user com.samsung.android.cidmanager

REM Samsung SIM Unlock (SSU): carrier network SIM unlock utility.
REM Lost: Built-in carrier SIM-unlock app/prompt on carrier-locked devices.
adb shell pm disable-user com.samsung.ssu

REM Google Setup Wizard: initial out-of-box Android setup and account onboarding flow.
REM Lost: Initial Android setup wizard (only safe after device setup is complete; breaks factory-reset onboarding if left disabled before reset).
adb shell pm disable-user com.google.android.setupwizard

REM Google One Time Initializer: runs once after setup to configure Google Play/apps.
REM Lost: First-time Google app initialization after factory setup.
adb shell pm disable-user com.google.android.onetimeinitializer

REM Google Partner Setup: configures Google services for partner OEM/carrier builds.
REM Lost: OEM/carrier-specific Google Play/Search partner provisioning.
adb shell pm disable-user com.google.android.partnersetup

REM Android Data Restore Tool: transfers apps and data from a Google backup or cable during setup.
REM Lost: Restoring device data/apps via Google setup restore or cable transfer after setup.
adb shell pm disable-user com.google.android.apps.restore

REM Samsung Smart Switch Assistant: prompts and assists with migrating data to a new Galaxy device.
REM Lost: Smart Switch migration prompts and quick-launch assistant.
adb shell pm disable-user com.samsung.android.smartswitchassistant

REM Samsung Smart Switch Agent: background data transfer agent for Smart Switch.
REM Lost: Samsung Smart Switch phone-to-phone/PC data migration and backup/restore via Smart Switch.
adb shell pm disable-user com.sec.android.easyMover.Agent

REM ============================================================================
REM 4. GOOGLE APPS, ASSISTANT & SERVICES
REM ============================================================================

REM Google Chrome: preinstalled Google web browser.
REM Lost: Google Chrome browser (Samsung Internet or another browser must be used; may affect apps relying on Chrome Custom Tabs if no alternative is set).
adb shell pm disable-user com.android.chrome

REM Google Messages: Google's SMS/MMS/RCS messaging app.
REM Lost: Google Messages and Google RCS chat (use Samsung Messages or another SMS app instead).
adb shell pm disable-user com.google.android.apps.messaging

REM Google Meet (formerly Duo): Google video calling app.
REM Lost: Google Meet video calls and dialer video-call shortcuts.
adb shell pm disable-user com.google.android.apps.tachyon

REM Google Assistant: standalone Google Assistant app.
REM Lost: Google Assistant voice/screen assistant features and shortcuts.
adb shell pm disable-user com.google.android.apps.googleassistant

REM OK Google Hotword Enrollment: voice model enrollment for "OK Google" wake word.
REM Lost: Training and using "OK Google" hands-free voice wake-up.
adb shell pm disable-user com.android.hotwordenrollment.okgoogle

REM Hey Google (X-Google) Hotword Enrollment: secondary hotword enrollment service for Google Assistant.
REM Lost: Hands-free "Hey Google" voice detection when screen is off or locked.
adb shell pm disable-user com.android.hotwordenrollment.xgoogle

REM Speech Recognition & Synthesis from Google: Google Text-to-Speech (TTS) and speech engine.
REM Lost: Google TTS voices for navigation/accessibility/read-aloud (Samsung TTS remains available unless also disabled).
adb shell pm disable-user com.google.android.tts

REM Android Auto: car infotainment projection interface.
REM Lost: Wired and wireless Android Auto car display projection.
adb shell pm disable-user com.google.android.projection.gearhead

REM Android System Intelligence: on-device ML features (Live Caption, Smart Reply, smart text selection).
REM Lost: Live Caption, notification Smart Replies, smart clipboard/link suggestions, and Screen Attention.
adb shell pm disable-user com.google.android.as

REM Private Compute Services: privacy-preserving network/ML update bridge for Android System Intelligence.
REM Lost: Model/content updates for Live Caption and Android System Intelligence features.
adb shell pm disable-user com.google.android.as.oss

REM Device Health Services: adaptive brightness learning and battery life estimation.
REM Lost: Personalized adaptive brightness learning and remaining battery time predictions.
adb shell pm disable-user com.google.android.apps.turbo

REM Google Location History: background location timeline tracking for Google Maps.
REM Lost: Google Maps Timeline and automatic location history logging.
adb shell pm disable-user com.google.android.gms.location.history

REM Google Family Link / Supervision: parental control enforcement inside Google Play Services.
REM Lost: Google Family Link parental controls and supervised child account restrictions.
adb shell pm disable-user com.google.android.gms.supervision

REM Android Ad Services (Privacy Sandbox): Topics, Protected Audience, and Attribution Reporting ad APIs.
REM Lost: Android Privacy Sandbox ad targeting and attribution APIs (no user-facing features lost).
adb shell pm disable-user com.google.android.adservices.api

REM Android On-Device Personalization Services: Privacy Sandbox on-device ad/content personalization.
REM Lost: On-device personalized ad/content scoring (no core functionality lost).
adb shell pm disable-user com.google.android.ondevicepersonalization.services

REM Google Market Feedback Agent: sends crash/feedback reports to Google Play.
REM Lost: Sending built-in Google app crash/feedback dialogs to Google.
adb shell pm disable-user com.google.android.feedback

REM Google Print Service Recommendation: suggests printer plugins in Settings > Printing.
REM Lost: Automatic recommendations to install brand-specific printer plugins from the Play Store.
adb shell pm disable-user com.google.android.printservice.recommendation

REM ============================================================================
REM 5. BIXBY & SAMSUNG PERSONALIZATION / AI
REM ============================================================================

REM Bixby Voice: Samsung's voice assistant agent.
REM Lost: Bixby Voice commands, side-button Bixby trigger, and Bixby routines voice actions.
adb shell pm disable-user com.samsung.android.bixby.agent

REM Bixby Voice Wake-up: always-listening "Hi, Bixby" wake-word detector.
REM Lost: Hands-free "Hi, Bixby" voice activation.
adb shell pm disable-user com.samsung.android.bixby.wakeup

REM Bixby Settings Integration: adds Bixby options inside System Settings.
REM Lost: Bixby configuration menus in Settings.
adb shell pm disable-user com.samsung.android.app.settings.bixby

REM Bixby Vision Framework: underlying engine for Camera/Gallery visual search, OCR, and translation.
REM Lost: Bixby Vision integration inside Camera and Gallery.
adb shell pm disable-user com.samsung.android.bixbyvision.framework

REM Bixby Vision (Vision Intelligence): visual search, text extraction, and object/wine/shopping lookup app.
REM Lost: Bixby Vision camera/gallery lens features.
adb shell pm disable-user com.samsung.android.visionintelligence

REM Samsung Customization Service (Rubin): profiles user habits/location/apps for tailored suggestions.
REM Lost: Behavioral personalization in Samsung Keyboard, Routines, Weather, and Reminders.
adb shell pm disable-user com.samsung.android.rubin.app

REM Samsung Personalization Service: collects app/usage preferences for personalized Samsung content.
REM Lost: Personalized recommendations across Samsung apps and services.
adb shell pm disable-user com.sec.android.app.personalization

REM Smart Suggestions: One UI contextual widget and app/action recommendations.
REM Lost: The Smart Suggestions home-screen widget and contextual calendar/message action chips.
adb shell pm disable-user com.samsung.android.smartsuggestions

REM Samsung Maps Agent: location-aware and contextual Samsung/Galaxy Store app recommendations.
REM Lost: Contextual Samsung app suggestions (does NOT break Google Maps or GPS).
adb shell pm disable-user com.samsung.android.mapsagent

REM Samsung Visit In (IPS Geofence): indoor positioning and geofence-triggered Samsung marketing/alerts.
REM Lost: Location-based Samsung promotions and Visit In geofence alerts.
adb shell pm disable-user com.samsung.android.ipsgeofence

REM ============================================================================
REM 6. SAMSUNG KNOX, SECURITY & ENTERPRISE
REM ============================================================================

REM Knox Analytics Uploader: sends Knox security/usage telemetry to Samsung.
REM Lost: Knox diagnostic analytics uploads (no user-facing feature lost).
adb shell pm disable-user com.samsung.android.knox.analytics.uploader

REM Knox Attestation: hardware-backed device integrity verification for enterprise MDM/apps.
REM Lost: Enterprise Knox device attestation checks (may break corporate MDM/work apps requiring Knox attestation).
adb shell pm disable-user com.samsung.android.knox.attestation

REM Knox Container Core: core isolation engine for Secure Folder, Work Profile, and Dual Messenger.
REM Lost: Secure Folder, Knox Work Profile, and potentially Dual Messenger container isolation.
adb shell pm disable-user com.samsung.android.knox.containercore

REM Knox Policy Engine (KPE) Core: enforces enterprise MDM policies on Knox-managed devices.
REM Lost: Enterprise/MDM Knox policy enforcement (breaks corporate device management if enrolled).
adb shell pm disable-user com.samsung.android.knox.kpecore

REM Knox Push Manager: handles push commands for enterprise Knox management.
REM Lost: Remote enterprise MDM push commands and Knox Manage updates.
adb shell pm disable-user com.samsung.android.knox.pushmanager

REM Knox License Management System (KLMS) Agent: activates commercial/enterprise Knox licenses.
REM Lost: Enterprise Knox license activation for MDM/business software.
adb shell pm disable-user com.samsung.klmsagent

REM Knox BBC Agent: enterprise/B2B Knox device management background agent.
REM Lost: B2B enterprise Knox device management features.
adb shell pm disable-user com.samsung.android.bbc.bbcagent

REM Samsung Knox App Separation: isolates designated enterprise apps into a separated container.
REM Lost: Enterprise App Separation sandboxing.
adb shell pm disable-user com.samsung.android.appseparation

REM Knox VPN Proxy Handler: proxy routing helper for enterprise Knox VPN tunnels.
REM Lost: Proxy configuration inside Knox enterprise VPNs.
adb shell pm disable-user com.knox.vpn.proxyhandler

REM Knox Matrix Service (KMX): cross-device Knox security monitoring and E2EE credential sync.
REM Lost: Knox Matrix cross-device trust status, security alerts, and E2EE keychain sync across Galaxy devices.
adb shell pm disable-user com.samsung.android.kmxservice

REM Samsung Secure Folder: encrypted Knox container for private apps, photos, and files.
REM Lost: Secure Folder app and access to any files/apps stored inside Secure Folder.
adb shell pm disable-user com.samsung.knox.securefolder

REM Samsung Auto Blocker (Rampart): blocks unknown APK sideloading, USB commands, and malicious message images.
REM Lost: Auto Blocker security protections and the Security & Privacy > Auto Blocker menu.
adb shell pm disable-user com.samsung.android.rampart

REM Device Protection (Device Care): McAfee-powered malware/app scanner in Device Care.
REM Lost: Built-in Device Care app security virus/malware scanning.
adb shell pm disable-user com.samsung.android.sm.devicesecurity

REM Samsung Auth Framework: biometric/PIN verification layer for Samsung apps.
REM Lost: Biometric/Samsung Account authentication in Samsung Pass, Samsung Wallet/Pay, and Samsung Cloud.
adb shell pm disable-user com.samsung.android.authfw

REM CMFA Framework: Context-based / Continuous Multi-Factor Authentication framework.
REM Lost: Continuous background multi-factor authentication checks for Knox/Samsung security.
adb shell pm disable-user com.samsung.android.cmfa.framework

REM CMFA AuthTouch: touch-behavior sensor module for Samsung CMFA continuous authentication.
REM Lost: Touch-pattern continuous authentication support under CMFA.
adb shell pm disable-user com.samsung.cmfa.AuthTouch

REM Device Security Monitoring Service (DSMS): collects and reports Knox security policy events.
REM Lost: Background Knox security event telemetry reporting.
adb shell pm disable-user com.samsung.android.dsms

REM Android Managed Provisioning: sets up Android Work Profiles and Device Owner MDM management.
REM Lost: Creating an Android Work Profile (corporate MDM or apps like Shelter/Island).
adb shell pm disable-user com.android.managedprovisioning

REM Samsung Peripheral Framework: Knox middleware for enterprise third-party hardware peripherals.
REM Lost: Enterprise/Knox peripheral SDK support for specialized external hardware accessories.
adb shell pm disable-user com.samsung.android.peripheral.framework

REM ============================================================================
REM 7. SAMSUNG ACCOUNT, CLOUD, PAYMENTS & SECURITY UTILITIES
REM ============================================================================

REM Samsung Cloud: cloud backup and sync for Samsung Notes, Contacts, Settings, and Gallery.
REM Lost: Samsung Cloud backup/restore, Samsung Notes sync, and Samsung Cloud settings.
adb shell pm disable-user com.samsung.android.scloud

REM Samsung Cloud Platform Manager (SCPM): fetches server-side app compatibility and power/policy configs.
REM Lost: Dynamic Samsung compatibility/optimization policy updates for Device Care and system apps.
adb shell pm disable-user com.samsung.android.scpm

REM Samsung Experience Service: Samsung Account social/family sharing and ecosystem services bridge.
REM Lost: Samsung Account family sharing, profile sharing, and cross-service Samsung Account sync features.
adb shell pm disable-user com.samsung.android.mobileservice

REM Samsung Pass: biometric password manager and passkey/ID vault.
REM Lost: Samsung Pass stored logins, passkeys, and biometric sign-in inside Samsung Wallet/Pass.
adb shell pm disable-user com.samsung.android.samsungpass

REM Samsung Pass Autofill: system autofill provider for Samsung Pass credentials.
REM Lost: Autofilling saved passwords, addresses, and cards via Samsung Pass in browsers and apps.
adb shell pm disable-user com.samsung.android.samsungpassautofill

REM Samsung Pay / Wallet Framework: payment card tokenization and NFC/MST payment backend.
REM Lost: Tap-to-pay and payment cards inside Samsung Wallet / Samsung Pay.
adb shell pm disable-user com.samsung.android.spayfw

REM Samsung Digital Key (dkey): UWB/NFC digital car key engine inside Samsung Wallet.
REM Lost: Unlocking/starting compatible vehicles with a digital car key in Samsung Wallet.
adb shell pm disable-user com.samsung.android.dkey

REM Samsung Car Key: Android/Samsung digital car key integration service.
REM Lost: Digital car key setup and management in Samsung Wallet.
adb shell pm disable-user com.samsung.android.carkey

REM Samsung Checkout / Billing: in-app purchase and Galaxy Store payment processor.
REM Lost: Purchasing paid themes, apps, or in-app items through Galaxy Store and Samsung apps.
adb shell pm disable-user com.sec.android.app.billing

REM Samsung Push Service: push notification delivery for Samsung apps (Galaxy Store, Members, Account).
REM Lost: Push notifications from Samsung apps and services.
adb shell pm disable-user com.sec.spp.push

REM Find My Mobile (Samsung Find): remote device tracking, locking, ringing, wiping, and offline finding.
REM Lost: Locating, locking, or wiping the phone via SmartThings Find / Samsung Find.
adb shell pm disable-user com.samsung.android.fmm

REM Samsung Secure Wi-Fi (FAST): built-in VPN/encryption service for public Wi-Fi networks.
REM Lost: Samsung Secure Wi-Fi protection (including free monthly encrypted Wi-Fi quota).
adb shell pm disable-user com.samsung.android.fast

REM Samsung Parental Care: Samsung's parental controls and child account management.
REM Lost: Managing child screen-time limits and content restrictions via Samsung Parental Care.
adb shell pm disable-user com.samsung.android.app.parentalcare

REM ============================================================================
REM 8. CROSS-DEVICE CONTINUITY, SMARTTHINGS & SHARING
REM ============================================================================

REM Quick Share: Samsung/Android peer-to-peer Wi-Fi Direct file sharing.
REM Lost: Sending and receiving files via Quick Share.
adb shell pm disable-user com.samsung.android.app.sharelive

REM Private Share: blockchain-based encrypted, time-limited file sharing in Quick Share.
REM Lost: Private Share encrypted/expiring file transfers.
adb shell pm disable-user com.samsung.android.privateshare

REM Samsung Aware Service: nearby device awareness backend for Quick Share and Continuity.
REM Lost: Automatic nearby Galaxy/Android device detection for Quick Share and cross-device handoff.
adb shell pm disable-user com.samsung.android.aware.service

REM Samsung Multi Connectivity Framework (MCF) Server: core engine for Galaxy ecosystem continuity.
REM Lost: Auto Switch for Galaxy Buds, Multi Control, Continue Apps on Other Devices, and ecosystem discovery.
adb shell pm disable-user com.samsung.android.mcfserver

REM Samsung Hardware Resource Share: shares phone camera/storage hardware with nearby Galaxy devices.
REM Lost: Camera Sharing (using phone camera as webcam for Galaxy Tab/Book) and Storage Share.
adb shell pm disable-user com.samsung.android.hwresourceshare

REM Call & Text on Other Devices (MDEC): syncs calls and SMS to Galaxy Tablets/Watches over Wi-Fi.
REM Lost: Answering phone calls and sending SMS from a connected Galaxy Tab or Watch remotely.
adb shell pm disable-user com.samsung.android.mdecservice

REM Link to Windows Service (MDX): Samsung system integration for Microsoft Phone Link.
REM Lost: Mirroring phone screen, syncing notifications/messages/calls, and drag-and-drop with Windows PCs.
adb shell pm disable-user com.samsung.android.mdx

REM Link to Windows Service Kit: companion framework components for Link to Windows.
REM Lost: Extended Link to Windows continuity features (Recent Apps, Instant Hotspot from PC).
adb shell pm disable-user com.samsung.android.mdx.kit

REM Microsoft Your Phone Companion / Link to Windows Stub: Microsoft's Link to Windows app component.
REM Lost: Link to Windows app connectivity to Windows 10/11 Phone Link.
adb shell pm disable-user com.microsoft.appmanager

REM Microsoft OneDrive: preinstalled cloud storage and Samsung Gallery cloud sync partner.
REM Lost: OneDrive cloud storage app and native Samsung Gallery-to-OneDrive photo backup.
adb shell pm disable-user com.microsoft.skydrive

REM Smart View: wireless screen mirroring and casting (Miracast/Chromecast) to TVs and monitors.
REM Lost: Wireless screen mirroring via Quick Panel Smart View.
adb shell pm disable-user com.samsung.android.smartmirroring

REM Samsung AllShare Media Share: DLNA/UPnP media streaming to nearby TVs and speakers.
REM Lost: DLNA media casting ("Play on nearby device") from Gallery/Video Player.
adb shell pm disable-user com.samsung.android.allshare.service.mediashare

REM Auto Hotspot (Smart Tethering): automatically shares mobile hotspot with nearby Samsung Account/family devices.
REM Lost: One-tap Auto Hotspot tethering from Galaxy Tablets/Books without touching the phone.
adb shell pm disable-user com.sec.mhs.smarttethering

REM SmartThings Framework (ST Platform): background platform for Quick Panel Device Control and IoT sync.
REM Lost: Quick Panel "Device control" smart home tiles and SmartThings background device automation.
adb shell pm disable-user com.samsung.android.service.stplatform

REM Samsung Pet Service: SmartThings Pet Care and pet monitoring/health integration.
REM Lost: SmartThings Pet Care monitoring features.
adb shell pm disable-user com.samsung.petservice

REM Samsung Beacon Manager: scans BLE beacons for SmartThings and nearby Galaxy accessories.
REM Lost: Proximity detection for SmartThings beacons, SmartTags, and nearby Samsung accessories.
adb shell pm disable-user com.samsung.android.beaconmanager

REM Samsung Easy Setup: displays pop-up pairing cards for nearby Galaxy Buds, Watches, and SmartThings.
REM Lost: Automatic pop-up pairing prompts when opening Galaxy Buds or turning on new Galaxy accessories.
adb shell pm disable-user com.samsung.android.easysetup

REM Galaxy Wearable Manager Stub: installer/launcher stub for Galaxy Watch/Buds/Fit companion plugins.
REM Lost: Automatic prompting/downloading of Galaxy Wearable manager plugins for watches and earbuds.
adb shell pm disable-user com.samsung.android.app.watchmanagerstub

REM ============================================================================
REM 9. ONE UI FEATURES, EDGE PANELS, S PEN & MODES
REM ============================================================================

REM Edge Panels Framework (CocktailBarService): powers the slide-out Edge Panel sidebar.
REM Lost: All Edge Panels and the Edge handle on the side of the screen.
adb shell pm disable-user com.samsung.android.app.cocktailbarservice

REM Clipboard Edge: Edge Panel displaying recent clipboard text and image history.
REM Lost: Clipboard Edge panel (Samsung Keyboard's built-in clipboard history still works).
adb shell pm disable-user com.samsung.android.app.clipboardedge

REM People Edge: Edge Panel for quick access to favorite contacts.
REM Lost: People Edge panel shortcuts.
adb shell pm disable-user com.samsung.android.service.peoplestripe

REM Tasks Edge: Edge Panel for one-tap app actions and shortcuts.
REM Lost: Tasks Edge panel shortcuts.
adb shell pm disable-user com.samsung.android.app.taskedge

REM Tools Edge (Quick Tool): Edge Panel with compass, ruler, level, and tally counter.
REM Lost: Tools Edge panel utilities.
adb shell pm disable-user com.sec.android.app.quicktool

REM S Pen Air Command Manager: floating S Pen action menu and Air Actions UI.
REM Lost: S Pen Air Command menu when hovering/clicking the S Pen button.
adb shell pm disable-user com.samsung.android.aircommandmanager

REM Live Message (Live Drawing): creates animated handwritten/drawn GIFs/videos with S Pen or finger.
REM Lost: Live Message animated drawing feature in Air Command and Samsung Keyboard.
adb shell pm disable-user com.samsung.android.service.livedrawing

REM Modes and Routines: One UI automation engine for time/location/event-based triggers and modes.
REM Lost: All Modes (Sleep, Driving, Work, etc.) and custom Routines automations.
adb shell pm disable-user com.samsung.android.app.routines

REM Samsung Reminder: stock reminder app with Calendar/Bixby/Notes integration.
REM Lost: Samsung Reminder app, reminder notifications, and Calendar/Samsung Notes reminder sync.
adb shell pm disable-user com.samsung.android.app.reminder

REM Separate App Sound (Multisound): routes selected apps' audio to a separate Bluetooth/speaker output.
REM Lost: Settings > Sounds and vibration > Separate app sound feature.
adb shell pm disable-user com.samsung.android.setting.multisound

REM Dual Messenger Agent: clones supported messaging apps for using two accounts simultaneously.
REM Lost: Dual Messenger second-account app cloning in Settings > Advanced features.
adb shell pm disable-user com.samsung.android.da.daagent

REM Smart Stay (Smart Face): uses the front camera to keep the screen on while you are looking at it.
REM Lost: "Keep screen on while viewing" (Smart Stay) under Motions and gestures.
adb shell pm disable-user com.samsung.android.smartface

REM Dynamic Lock Screen / Glance: automatically rotates lock screen wallpapers and story feeds.
REM Lost: Dynamic Lock Screen wallpaper categories and lock screen story rotation.
adb shell pm disable-user com.samsung.android.dynamiclock

REM Digital Wellbeing & Parental Controls (Forest): tracks screen time, app timers, and Focus Mode.
REM Lost: Digital Wellbeing dashboard, app usage timers, Bedtime/Focus modes, and screen time widget.
adb shell pm disable-user com.samsung.android.forest

REM Driving Insights (Driving Plus): monitors driving time and phone usage while driving for Digital Wellbeing.
REM Lost: Digital Wellbeing Driving Monitor / Driving Insights reports.
adb shell pm disable-user com.samsung.android.drivingplus

REM Samsung Kids Installer: downloads and launches the child-safe Samsung Kids environment.
REM Lost: Samsung Kids mode from Quick Panel and launcher.
adb shell pm disable-user com.samsung.android.kidsinstaller

REM Easy Mode Favorite Contacts Widget: large-button contacts widget used in Easy Mode.
REM Lost: Favorite Contacts home screen widget in Easy Mode.
adb shell pm disable-user com.sec.android.widgetapp.easymodecontactswidget

REM AOSP Gestural One-Handed Mode Overlay: core Android one-handed swipe-down gesture overlay.
REM Lost: Gesture-based One-handed mode pull-down interaction (button trigger in One UI may also be affected).
adb shell pm disable-user com.android.internal.systemui.onehanded.gestural

REM ============================================================================
REM 10. CAMERA, GALLERY, STICKERS & AR
REM ============================================================================

REM AR Emoji (Galaxy Avatar): creates 3D animated avatars that mimic facial expressions.
REM Lost: AR Emoji / Galaxy Avatar camera mode and 3D avatar creation.
adb shell pm disable-user com.samsung.android.aremoji

REM AR Emoji Editor: customization studio for AR Emoji outfits, hair, and accessories.
REM Lost: Editing and customizing AR Emoji / Galaxy Avatar appearances.
adb shell pm disable-user com.samsung.android.aremojieditor

REM Preloaded Face AR Avatar Stickers: built-in 3D AR face mask stickers for Samsung Camera.
REM Lost: Preloaded AR face avatar stickers in Camera Fun/AR Zone.
adb shell pm disable-user com.samsung.android.app.camera.sticker.facearavatar.preload

REM My Emoji Stickers (Avatar Stickers): generates custom sticker packs from your AR Emoji.
REM Lost: Custom AR Emoji sticker packs in Samsung Keyboard and Gallery editor.
adb shell pm disable-user com.sec.android.mimage.avatarstickers

REM AR Doodle: draws 3D doodles anchored in space/on faces in Samsung Camera.
REM Lost: AR Doodle mode in Samsung Camera / AR Zone.
adb shell pm disable-user com.samsung.android.ardrawing

REM Samsung Auto Doodle: AI/creative doodle augmentation service for photos and Gallery editing.
REM Lost: Auto Doodle creative drawing effects in Samsung Gallery/Camera tools.
adb shell pm disable-user com.sec.android.autodoodle.service

REM Samsung Sticker Center: downloads and manages Galaxy Store sticker packs.
REM Lost: Downloading new sticker packs for Samsung Camera, Gallery Photo Editor, and Keyboard.
adb shell pm disable-user com.samsung.android.stickercenter

REM Samsung Face Service: on-device facial recognition and clustering in Samsung Gallery.
REM Lost: Automatic face grouping/tagging ("People" albums) in Samsung Gallery.
adb shell pm disable-user com.samsung.faceservice

REM Samsung Story Service: automatically curates photo/video highlight "Stories" in Gallery.
REM Lost: Auto-generated Story albums and Memories notifications in Samsung Gallery.
adb shell pm disable-user com.samsung.storyservice

REM Samsung Video Trimmer: lightweight video trim/cut module used by Gallery and Studio.
REM Lost: Built-in quick video trimming inside Samsung Gallery (full editor/third-party apps still work if installed).
adb shell pm disable-user com.samsung.app.newtrim

REM ============================================================================
REM 11. SAMSUNG STOCK APPS & UTILITIES
REM ============================================================================

REM Samsung My Files: stock One UI file manager.
REM Lost: Built-in My Files app and file browsing shortcuts (third-party file managers still work; some system file pickers use Android DocumentsUI).
adb shell pm disable-user com.sec.android.app.myfiles

REM Samsung Weather (DaemonApp): stock weather service, home widget, and lock screen/clock weather.
REM Lost: Samsung Weather app, Weather widget, Calendar weather forecasts, and Alarm weather info.
adb shell pm disable-user com.sec.android.daemonapp

REM Samsung Magnifier: camera-based digital magnifying glass utility.
REM Lost: Built-in Samsung Magnifier app/accessibility shortcut.
adb shell pm disable-user com.sec.android.app.magnifier

REM Samsung Reading Glass: camera reading/magnifier accessibility tool.
REM Lost: Reading Glass magnification accessibility shortcut.
adb shell pm disable-user com.samsung.android.app.readingglass

REM Smart Call Provider: caller ID and spam protection integration in Samsung Phone.
REM Lost: Smart Call caller ID / spam reporting integration in the Samsung Phone app.
adb shell pm disable-user com.samsung.android.smartcallprovider

REM Visual ARS (Smart Touch Call): displays visual interactive menus during supported customer-service calls.
REM Lost: On-screen tappable IVR phone menus in supported regions/carriers.
adb shell pm disable-user com.samsung.android.visualars

REM Samsung Web Manual: shortcut in Settings linking to the online device user manual.
REM Lost: "User manual" link inside Settings.
adb shell pm disable-user com.sec.android.widgetapp.webmanual

REM ============================================================================
REM 12. GAMING
REM ============================================================================

REM Gaming Hub (formerly Game Launcher): centralized game folder, play history, and instant games.
REM Lost: Gaming Hub app/folder and game playtime statistics.
adb shell pm disable-user com.samsung.android.game.gamehome

REM Game Booster (Game Tools): in-game overlay for touch lock, screen recording, and performance toggles.
REM Lost: In-game Game Booster floating toolbar, accidental touch protection, and notification blocking while gaming.
adb shell pm disable-user com.samsung.android.game.gametools

REM Game Optimizing Service (GOS): Samsung thermal/FPS throttling and per-game performance profiler.
REM Lost: Automatic per-game GPU/CPU/resolution tuning (may improve peak game performance, though thermal throttling via system still applies).
adb shell pm disable-user com.samsung.android.game.gos

REM ============================================================================
REM 13. EMERGENCY, SAFETY & ACCESSIBILITY
REM ============================================================================

REM Wireless Emergency Alerts Receiver: UI that displays government, Amber, and severe weather alerts.
REM Lost: Receiving and viewing Wireless Emergency Alerts / AMBER alerts (not recommended to disable if you rely on public emergency alerts).
adb shell pm disable-user com.google.android.cellbroadcastreceiver

REM Cell Broadcast Service: system backend that receives emergency cell broadcast messages.
REM Lost: Cell broadcast reception required by Wireless Emergency Alerts.
adb shell pm disable-user com.google.android.cellbroadcastservice

REM Samsung Emergency: core Safety & Emergency handler (Emergency SOS, Medical Info, Emergency Contacts).
REM Lost: Emergency SOS triggers, lock-screen medical info, and emergency contact sharing (not recommended to disable).
adb shell pm disable-user com.samsung.android.emergency

REM Samsung Safety Assurance: Send SOS Messages / emergency location-and-photo alerts to contacts.
REM Lost: Automated SOS messaging to emergency contacts.
adb shell pm disable-user com.sec.android.app.safetyassurance

REM Safety Information: regulatory, SAR, and safety compliance text in Settings > About phone.
REM Lost: Viewing regulatory/safety information in Settings.
adb shell pm disable-user com.samsung.safetyinformation

REM Google Voice Access: accessibility service for hands-free voice control of UI elements.
REM Lost: Voice Access hands-free screen navigation (does not affect normal voice typing or Google Assistant).
adb shell pm disable-user com.google.android.apps.accessibility.voiceaccess

REM Google Live Transcribe & Sound Notifications: real-time speech-to-text captions and sound alerts.
REM Lost: Live Transcribe accessibility captions and Sound Notifications for doorbells/alarms.
adb shell pm disable-user com.google.audio.hearing.visualization.accessibility.scribe

REM ============================================================================
REM 14. ANDROID CORE / LEGACY UTILITIES & PRINTING
REM ============================================================================

REM AOSP NFC Tags: built-in viewer/handler for plain NFC NDEF tags.
REM Lost: Default pop-up handler for reading unassociated NFC tags (third-party NFC apps still work).
adb shell pm disable-user com.android.apps.tag

REM Android Built-in Print Service: default system IPP/Mopria wireless printing service.
REM Lost: Built-in Wi-Fi/IPP printing without installing a manufacturer printer plugin.
adb shell pm disable-user com.android.bips

REM Bluetooth MIDI Service: exposes Bluetooth LE MIDI devices to Android audio/music apps.
REM Lost: Connecting wireless Bluetooth MIDI keyboards/controllers to music apps.
adb shell pm disable-user com.android.bluetoothmidiservice

REM AOSP Bookmark Provider: legacy system content provider for browser bookmarks.
REM Lost: Legacy browser bookmark sync/widgets (modern Chrome/Samsung Internet use their own storage).
adb shell pm disable-user com.android.bookmarkprovider

REM Partner Bookmarks Provider: supplies preloaded carrier/OEM bookmarks to browsers.
REM Lost: Preloaded default carrier/Samsung bookmarks in Chrome/Samsung Internet.
adb shell pm disable-user com.android.providers.partnerbookmarks

REM Samsung Chrome Customizations: injects Samsung/carrier default bookmarks and homepage into Chrome.
REM Lost: Preloaded Samsung/carrier Chrome bookmarks and homepage defaults.
adb shell pm disable-user com.sec.android.app.chromecustomizations

REM Shared Storage Backup: legacy `adb backup` helper for shared storage / OBB files.
REM Lost: Including `/sdcard`/OBB data in legacy `adb backup` archives.
adb shell pm disable-user com.android.sharedstoragebackup

REM Basic Daydream (Colors): built-in Android "Colors" screen saver while charging/docked.
REM Lost: The "Colors" Screen Saver option in Settings > Display > Screen saver.
adb shell pm disable-user com.android.dreams.basic

REM Photo Table Screen Saver: built-in photo slideshow screen saver while charging/docked.
REM Lost: The "Photo Table" and "Photo Frame" Screen Saver options.
adb shell pm disable-user com.android.dreams.phototable

REM Android Easter Egg: hidden Android version easter egg mini-game/graphic in Settings > About phone.
REM Lost: Android version easter egg when tapping Android Version repeatedly.
adb shell pm disable-user com.android.egg

REM ============================================================================
REM 15. LOCATION, TELEMETRY, DIAGNOSTICS & ENGINEERING TESTS
REM ============================================================================

REM Qualcomm Location (IZat): Qualcomm's network-assisted GNSS and geofencing enhancer.
REM Lost: Qualcomm IZat assisted GPS/location optimization (standard Android/Google GPS still works, though cold-start lock may be slightly slower on Snapdragon devices).
adb shell pm disable-user com.qualcomm.location

REM Samsung Positioning: Samsung's Wi-Fi/cell network positioning provider.
REM Lost: Samsung's proprietary network positioning fallback (Google Location Services still provides network location).
adb shell pm disable-user com.samsung.android.samsungpositioning

REM Samsung Location SDK (NSFLP2): fused location and geofencing service used by Samsung apps.
REM Lost: Background geofencing/location support for Samsung apps such as Find My Mobile, Weather, and Routines.
adb shell pm disable-user com.sec.location.nsflp2

REM DiagMonAgent: Samsung diagnostic and crash log reporting agent.
REM Lost: Sending diagnostic/error logs to Samsung ("Send diagnostic data" / Samsung Members error reports).
adb shell pm disable-user com.sec.android.diagmonagent

REM Device Quality Agent (DQAgent): monitors and reports Wi-Fi, call, and system quality telemetry.
REM Lost: Automated network/call quality telemetry uploads to Samsung.
adb shell pm disable-user com.samsung.android.dqagent

REM Samsung SVC Agent: background service monitoring connectivity/device status for system diagnostics.
REM Lost: Automated service-center/diagnostic connectivity reporting.
adb shell pm disable-user com.samsung.android.svcagent

REM Samsung DBSC: Samsung background analytics/telemetry and diagnostic data collection service.
REM Lost: Background Samsung diagnostic/analytics reporting (no user-facing feature lost).
adb shell pm disable-user com.samsung.android.dbsc

REM Android System Tracing (Traceur): Developer Options tool for capturing Perfetto/systrace performance logs.
REM Lost: Recording system traces from Settings > Developer options > System Tracing.
adb shell pm disable-user com.android.traceur

REM Wi-Fi Tips (Wi-Fi Guider): diagnoses Wi-Fi issues and shows Intelligent Wi-Fi connection tips.
REM Lost: Built-in Wi-Fi troubleshooting hints and Intelligent Wi-Fi diagnostics.
adb shell pm disable-user com.samsung.android.net.wifi.wifiguider

REM WLAN Test: hidden Samsung Wi-Fi engineering/RF diagnostic test app.
REM Lost: Hidden Wi-Fi engineering test menus (no normal user feature lost).
adb shell pm disable-user com.sec.android.app.wlantest

REM ePDG Test App: hidden engineering test utility for Wi-Fi Calling (ePDG) handoff.
REM Lost: Hidden Wi-Fi Calling diagnostic test screen (normal Wi-Fi Calling still works).
adb shell pm disable-user com.sec.epdgtestapp

REM UWB Test: hidden Ultra-Wideband (UWB) hardware engineering test utility.
REM Lost: Hidden UWB factory test screen (normal UWB/SmartTag/Digital Key hardware support is unaffected unless those services are disabled).
adb shell pm disable-user com.sec.android.app.uwbtest

REM Hardware Module Test: hidden `*#0*#` hardware diagnostic test menu.
REM Lost: Hidden `*#0*#` dialer hardware self-test menu (display, touch, sensors, speaker tests).
adb shell pm disable-user com.sec.android.app.hwmoduletest

REM ============================================================================
REM 16. SYSTEM SETTINGS TWEAKS
REM ============================================================================

REM Disables Samsung Nearby Device Scanning in Connections > More connection settings.
REM Lost: Passive BLE scanning for nearby Samsung accessories (Galaxy Buds/Watches/SmartThings pop-ups); saves background battery.
adb shell settings put system nearby_scanning_enabled 0

REM Revokes permission/toggle state for Nearby Device Scanning prompts.
REM Lost: Automatic nearby device scanning prompts and background discovery notifications.
adb shell settings put system nearby_scanning_permission_allowed 0
