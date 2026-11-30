# Southsea Cinema

A Flutter app for browsing films showing at Southsea Cinema, adding tickets to a
basket and checking out. Bookings are saved on the device, and the app remembers
whether you prefer light or dark mode. The app runs on Android only.

## Features

- Browse the current films, which are loaded from a JSON file in `assets/data/`,
  and open a film to see its age rating, date, time and description.
- Choose how many adult tickets you want and add them to your basket.
- Review the basket with a line for each film, remove items, and see the
  subtotal, the £1.50 booking fee and the total to pay.
- Check out to save a numbered booking (starting at 1001) in a SQLite database.
  The basket itself is kept in memory only.
- See your past bookings below the basket, newest first, with a message when
  there are none yet.
- Fill in a customer profile (name, address, email and newsletter preference).
- Switch between light and dark mode in the settings. The choice is saved with
  `shared_preferences` and restored when the app starts again.

## Platform

The app is built and tested for Android. Bookings are stored in a SQLite file on
the device with `sqflite`, which does not work in a browser, so Flutter Web and
desktop are not supported.

## Getting started

### Prerequisites

- [Flutter](https://docs.flutter.dev/get-started/install) with the Android
  toolchain set up
- An Android emulator or a physical Android device
- [Git](https://git-scm.com/)

### Clone

```bash
git clone https://github.com/HiroNormal/southsea_cinema.git
cd southsea_cinema
```

### Install dependencies

```bash
flutter pub get
```

### Run

Start an Android emulator (or connect a device), then run:

```bash
flutter run
```

## Tests

Run all the tests with:

```bash
flutter test
```

The tests do not need an emulator. Database tests use an in-memory SQLite
database through `sqflite_common_ffi`, and preference tests use an in-memory
`shared_preferences` store, so nothing on your device is changed. Running the
app itself does need an emulator or a device.

To check the code for problems, run:

```bash
flutter analyze
```

## Project structure

- `lib/models/`: data classes for films, basket items, bookings and user
  settings
- `lib/repositories/`: the basket and the film list loaded from JSON
- `lib/database/`: the SQLite database that stores bookings
- `lib/views/`: the home, film listing, basket and settings pages
- `lib/widgets/`: shared widgets such as the film card, navigation drawer and
  primary button
- `assets/`: the film data JSON file and the poster images
- `test/`: unit and widget tests, in folders that mirror `lib/`

## Screenshots

### Home

The home page lists the films that are showing.

![A screenshot of the Southsea Cinema home page listing films](images/home_screenshot.png)

### Basket

The basket shows the tickets you have chosen and your past bookings.

![A screenshot of the basket with tickets and past bookings](images/basket_screenshot.png)

### Settings

The settings page has the customer profile and the light mode switch.

![A screenshot of the settings page in light mode](images/settings_screenshot.png)
