.PHONY: help get generate format analyze test coverage run-local build-local

help: ## List tasks
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk 'BEGIN{FS=":.*## "}{printf "  %-14s %s\n", $$1, $$2}'

get: ## Install packages
	flutter pub get

generate: ## Regenerate json/freezed/injectable/mockito code (MO-DI-003)
	dart run build_runner build --delete-conflicting-outputs

format: ## Check formatting
	dart format --output=none --set-exit-if-changed .

analyze: ## Static analysis
	flutter analyze

test: ## Tests in random order (MO-TEST-003)
	flutter test --test-randomize-ordering-seed=random

coverage: ## Tests with lcov coverage in coverage/lcov.info
	flutter test --coverage --test-randomize-ordering-seed=random

run-local: ## Run against the local backend (Android emulator -> host 10.0.2.2:8080)
	flutter run --flavor local -t lib/main_local.dart

build-local: ## Debug APK for the local flavor
	flutter build apk --debug --flavor local -t lib/main_local.dart
