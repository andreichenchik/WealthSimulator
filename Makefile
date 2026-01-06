PROJECT_NAME = WealthSimulator

PROJECT_PATH := $(patsubst %/,%,$(dir $(abspath $(lastword $(MAKEFILE_LIST)))))

PROJECT = $(PROJECT_NAME).xcodeproj
SCHEME = $(PROJECT_NAME)
DESTINATION = 'platform=iOS Simulator,name=iPhone 17 Pro'

.PHONY: build clean test

build:
	cd $(PROJECT_PATH) && \
	set -o pipefail && \
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -destination $(DESTINATION) build \
		| xcbeautify

clean:
	cd $(PROJECT_PATH) && \
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) clean \
		| xcbeautify

test:
	cd $(PROJECT_PATH) && \
	set -o pipefail && \
	xcodebuild -project $(PROJECT) -scheme $(SCHEME) -destination $(DESTINATION) test \
		| xcbeautify

open-xcode:
	cd $(PROJECT_PATH) && \
	open $(PROJECT)

format:
	cd $(PROJECT_PATH) && \
	swift-format format -i -r .

lint:
	cd $(PROJECT_PATH) && \
	swift-format lint -r .

activate-hooks:
	cd $(PROJECT_PATH) && \
	pre-commit install
