# Divano

A mobile app prototype for tracking inventory, incoming and outgoing shipments and transactions, built with Flutter.

**UI/UX design and frontend:** Anoucshka Sison

**Live preview:** https://ysabe1i.github.io/divano/ (best viewed at phone size)
**Design file:** [Divano UI/UX in Figma](https://www.figma.com/design/3CnR5KjMUjq63JKRSErKUr/ADET?node-id=56-1346)

> This is a frontend prototype. There is no backend: the login does not check credentials, and the inventory, shipments and transactions are sample data written into the code. It is meant to show the interface design and the screen flow.

## Screens

| Screen | What it shows |
| --- | --- |
| Welcome, Login, Sign up | Entry flow with a show/hide password field |
| Dashboard | Weekly report card and shortcuts to incoming, outgoing, transactions and inventory |
| Inventory | Item cards with supplier and quantity, with sort options |
| Incoming / Outgoing packages | Shipment lists with status |
| Add shipment | Form to create a shipment |
| Transactions | Transaction history |
| QR | QR scanner screen |
| Profile | Profile details and editing |

## Built with

- Flutter and Dart
- `google_fonts` (Afacad)
- Custom icons and illustrations in `assets/images`

## Run it

You need the [Flutter SDK](https://docs.flutter.dev/install).

```bash
git clone https://github.com/ysabe1i/divano.git
cd divano
flutter pub get
flutter run -d chrome
```

To build the web version:

```bash
flutter build web --release --base-href "/divano/"
```
