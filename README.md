# Expenz

Personal expense, daily budget, savings goals, accounts, and debt tracker built with Flutter and Firebase (Android application ID `com.expenz`).

## Project Structure

```text
lib/
├── core/         # Design tokens (colors, icons), money formatters, light/dark themes
├── shared/       # Reusable UI primitives (navigation bar, buttons)
└── features/
    ├── onboarding/    # First-launch gate & intro slides
    ├── auth/          # Email/password sign-in, sign-up, password reset
    ├── navigation/    # Bottom navigation shell & transaction stream
    ├── home/          # Dashboard header, balance card, quick actions, recent list
    ├── transactions/  # Add transaction flow, history search & filters
    ├── analytics/     # Category breakdown insights & spending trends
    ├── budget/        # Daily budget calculator, planner, wallet & settlements
    ├── goals/         # Savings goals & paired wallet transfers
    ├── accounts/      # Cash & bank account tracking
    ├── debts/         # Receivables, payables, and credit card ledger
    └── profile/       # Profile management, security & appearance settings
```

## Firebase Setup

- **Authentication**: Email/password sign-in, sign-up, password reset, and display name updates.
- **Cloud Firestore**: Scoped strictly per authenticated user under `users/{uid}/` (`transactions`, `daily_settlements`, `wallet_entries`, `goals`, `goal_contributions`, `money_accounts`, `debt_accounts`, `debt_entries`).
- **Security Rules**: [`firestore.rules`](firestore.rules) enforces owner-only access and server-side ledger invariants (paired wallet/settlement writes, immutable goal funding, debt principal/repayment consistency).
- **Configuration**: `lib/firebase_options.dart` and `android/app/google-services.json` target Android project `expenz-4f7ab`. Individual Firebase values can also be overridden at build time via `--dart-define`:

```sh
flutter run \
  --dart-define=FIREBASE_PROJECT_ID=expenz-4f7ab \
  --dart-define=FIREBASE_ANDROID_API_KEY=...
```

To regenerate configuration or deploy Firestore rules:

```sh
firebase login
flutterfire configure --project=expenz-4f7ab --platforms=android --android-package-name=com.expenz
firebase deploy --only firestore:rules --project expenz-4f7ab
```

> Google and Apple sign-in buttons are placeholders until their OAuth providers are configured.

## Running & Testing

This project pins **Flutter 3.47.9** (Dart 3.13) via [FVM](https://fvm.app/) in `.fvmrc` and `.vscode/settings.json`:

```sh
dart pub global activate fvm
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter run
```

For daily budget and account reconciliation behavior, see:
- [Daily budget guide](docs/daily-budget.md)
- [Money accounts guide](docs/money-accounts.md)
