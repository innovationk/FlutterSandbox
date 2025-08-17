# 

## Frontend

Dependencies:
    Flutter (command for help: flutter doctor)

Intall dependencies with the command:
    cd ./frontend
    flutter pub get

Update localization:
    cd ./frontend
    flutter gen-l10n

All dev files are in the directory ./lib

Be careful with .env.
If you're testing locally, http://localhost:3000 should become http://10.0.2.2:3000 if you're using an Android emulator.

How to launch with Visual Studio?
    Open main.dart
    Button Start debugging (top right)
    Choose the output: smarptphone emulator, web browser etc.