# MR LYNX COMPUTER CONSULTANT ENTERPRISE® — mobile app

Cross-platform Expo / React Native app for Android and iOS.

## Brand assets
- Uses the official logo supplied by the business owner (`assets/mr-lynx-logo-original.png`).
- The supplied logo is configured for the app header, Android launcher icon, and splash screen.

## What is included
- Business-branded dashboard and services catalogue
- Service request capture and status tracking
- Customer directory
- Training enquiry catalogue
- Internal task tracker
- Basic invoice register with paid/unpaid status
- Business contact details and direct call / WhatsApp / email actions
- Local device persistence using AsyncStorage

## Quick preview on a phone (no app-store release needed)
1. Install Node.js LTS on a computer.
2. Extract this project ZIP and open a terminal in the `mr-lynx-enterprise` folder.
3. Run `npm install`.
4. Run `npx expo start`.
5. Install **Expo Go** on the Android phone or iPhone, then scan the QR code shown by Expo. The phone and computer should be on the same network, or use `npx expo start --tunnel` if needed.

## Create an installable Android APK
An Expo account and internet access are required for the cloud build.
1. Install Node.js LTS and make sure `npm install` completes.
2. Run `npx eas-cli@latest login` and sign in/create an Expo account.
3. Run `npx eas-cli@latest build:configure` if prompted.
4. Run `npx eas-cli@latest build --platform android --profile preview`.
5. When the cloud build finishes, open the build link from Expo and download the APK to the Android phone. Open it to install; Android may ask you to allow installs from that browser/files app.

## Create an iPhone install
- For a physical iPhone, run `npx eas-cli@latest build --platform ios --profile preview`. An Apple Developer account and signing credentials are required for an installable device build. Follow the EAS prompts, then use the installation link on the registered device.
- For an iOS Simulator build, set `ios.simulator` to `true` in a dedicated build profile and build on EAS; simulator builds do not install on a physical iPhone.
- For public App Store distribution, use the production profile and complete App Store Connect setup.

## Build profiles
- `preview`: internal Android APK and iOS device build
- `production`: Android App Bundle (AAB) and iOS store build

## Important release limitations
This is a local-first MVP, not yet a production-ready business system. Records currently live only on the device that entered them. Before using real customer information or publishing, add a secure hosted backend/database, admin and staff authentication with role permissions, encrypted transport, cloud backup, audit history, privacy policy/terms, and tested builds. Do not store sensitive customer records on shared devices until access controls are added.

## Business details transcribed from the supplied flyer
- Name: MR LYNX COMPUTER CONSULTANT ENTERPRISE®
- Motto: DIGNITY IN SERVICE
- Address: Suite 4, Liberty House, Wuru, opposite F.C.M.B Kuje, F.C.T, Nigeria
- Phone: +234(0) 8037120741
- Secondary contact shown: +234(0) 08136066449
- Email: ferdinandlynx@gmail.com
- Instagram: mr_lynx64649
- Pinterest: @abasidof
- Facebook: Abasido Ferdinand (Mr Lynx)
- LinkedIn: ABASIDO FERDINAND
- Other handle shown: abasidoferdinan

Service names follow the flyer wording, including “Cisco stimulation training” and “Microsoft application appreciation”. Confirm intended wording before store publication.
