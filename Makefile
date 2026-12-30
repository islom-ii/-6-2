.PHONY: get dev prod apk clean

get:
	flutter pub get

dev:
	flutter run -t lib/main_dev.dart

prod:
	flutter run -t lib/main_prod.dart

apk:
	flutter build apk --release -t lib/main_prod.dart

clean:
	flutter clean
