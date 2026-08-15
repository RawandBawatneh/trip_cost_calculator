# Trip Cost Calculator

A Flutter application that calculates the estimated cost of a trip based on:

* Distance
* Fuel consumption
* Fuel price
* Number of people

The application calculates the total amount of fuel required for the trip, the total trip cost, and the estimated cost per person.

## Features

* Select the trip distance using a `Slider`
* Change fuel consumption using `+` and `-` buttons
* Select the fuel price using a


 `Slider`
* Change the number of people using `+` and `-` buttons
* Calculate the trip cost
* Display the estimated cost per person on a separate result screen
* Return to the input screen to modify the entered values

## Calculation

The application uses the following formulas:

### Total Fuel

```text
Total Fuel = (Distance × Fuel Consumption) / 100
```

### Total Cost

```text
Total Cost = Total Fuel × Fuel Price
```

### Cost Per Person

```text
Cost Per Person = Total Cost / Number of People
```

## Project Structure

```text
lib/
├── screens/
│   ├── home_screen.dart
│   └── result_screen.dart
├── main.dart
└── trip_cost_app.dart
```

## Screens

### Home Screen

The Home Screen allows the user to enter and modify:

* Trip distance
* Fuel consumption
* Fuel price
* Number of people

After entering the required values, the user can press **احسب التكلفة** to calculate the estimated trip cost.

### Result Screen

The Result Screen displays the estimated cost for one person.

The user can press **تعديل المدخلات** to return to the previous screen and modify the entered values.

## Technologies

* Flutter
* Dart
* Material Design

## Main Flutter Concepts Used

* `MaterialApp`
* `Scaffold`
* `AppBar`
* `StatefulWidget`
* `StatelessWidget`
* `Row`
* `Column`
* `Container`
* `Padding`
* `SizedBox`
* `Slider`
* `InkWell`
* `Icon`
* `setState`
* `Navigator.push`
* `Navigator.pop`
* `MaterialPageRoute`
* `SafeArea`
* `bottomNavigationBar`
* `toStringAsFixed`

## Run the Project

Install the project dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```
## DEMO

https://github.com/user-attachments/assets/b5035c68-454a-4909-9a1c-239ab18f356d

