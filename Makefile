PROJECT_NAME = WealthSimulator

PROJECT_PATH := $(patsubst %/,%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))

PROJECT = $(PROJECT_NAME).xcodeproj
SCHEME = $(PROJECT_NAME)
DESTINATION = 'platform=iOS Simulator,name=iPhone 17 Pro'

validate: format strict-lint test
	@echo "Validation complete"

build:
	cd $(PROJECT_PATH) && \
	set -o pipefail && \
	NSUnbufferedIO=YES xcodebuild -project $(PROJECT) -scheme $(SCHEME) -destination $(DESTINATION) build 2>&1 \
		| xcbeautify --disable-logging

clean:
	cd $(PROJECT_PATH) && \
	set -o pipefail && \
	NSUnbufferedIO=YES xcodebuild -project $(PROJECT) -scheme $(SCHEME) clean 2>&1 \
		| xcbeautify --disable-logging

test:
	cd $(PROJECT_PATH) && \
	set -o pipefail && \
	NSUnbufferedIO=YES xcodebuild -project $(PROJECT) -scheme $(SCHEME) -destination $(DESTINATION) test 2>&1 \
		| xcbeautify --disable-logging

open-xcode:
	cd $(PROJECT_PATH) && \
	open $(PROJECT)

format:
	cd $(PROJECT_PATH) && \
	swift-format format -i -r .

lint:
	cd $(PROJECT_PATH) && \
	swift-format lint -r .

strict-lint:
	cd $(PROJECT_PATH) && \
	swift-format lint -s -r .

activate-hooks:
	cd $(PROJECT_PATH) && \
	pre-commit install
