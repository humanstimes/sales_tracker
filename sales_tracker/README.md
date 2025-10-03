# Sales Tracker Application

## Overview
The Sales Tracker application is a Flutter-based mobile application that allows users to manage sales leads efficiently. It provides functionalities for creating new leads, viewing lead details, and exporting lead data to an Excel file. The application uses GetX for state management and local storage for data persistence.

## Features
- Create new leads with customer details, lead ID, label, date and time, and comments.
- View a list of all leads with the ability to navigate to detailed views.
- Export leads data to an Excel file for reporting and analysis.
- Local storage for persistent data management.

## Project Structure
```
sales_tracker
├── lib
│   ├── main.dart                  # Entry point of the application
│   ├── Pages
│   │   ├── homePage.dart          # Home page displaying the list of leads
│   │   ├── leadFormPage.dart      # Form for creating new leads
│   │   ├── leadDetailsPage.dart    # Page for viewing lead details
│   │   └── exportPage.dart        # Page for exporting leads data
│   ├── Controllers
│   │   └── lead_controller.dart    # Manages lead state and operations
│   ├── Models
│   │   └── lead_model.dart         # Defines the structure of a lead
│   ├── Services
│   │   ├── storage_service.dart     # Handles local storage operations
│   │   └── excel_export_service.dart # Manages Excel file export functionality
│   └── Utils
│       └── constants.dart          # Contains application constants
├── pubspec.yaml                   # Flutter project configuration
└── README.md                      # Project documentation
```

## Setup Instructions
1. Clone the repository to your local machine.
2. Navigate to the project directory.
3. Run `flutter pub get` to install the required dependencies.
4. Use `flutter run` to start the application on your device or emulator.

## Usage
- Launch the application to view the home page.
- Click on the button to create a new lead and fill in the required details.
- After creating leads, you can view them in the list and click on any lead to see its details.
- Use the export option to download the leads data as an Excel file.

## Dependencies
- Flutter
- GetX
- Local storage packages (e.g., Hive, Shared Preferences)
- Excel export libraries (e.g., excel)

## Contributing
Contributions are welcome! Please feel free to submit a pull request or open an issue for any enhancements or bug fixes.

## License
This project is licensed under the MIT License. See the LICENSE file for more details.