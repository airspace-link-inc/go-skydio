# Copyright 2025 The go-skydio AUTHORS. All rights reserved.
#
# Use of this source code is governed by a BSD-style
# license that can be found in the LICENSE file.

.DEFAULT: help
.PHONY: make tidy fmt lint audit dependencies test diff help

make:
	@go generate ./...
	@go fmt ./...

tidy: ## Cleans up dependencies.
	@go mod tidy

fmt: tidy ## Formats the code and tidies modules.
	@go fmt ./...
	@golangci-lint fmt

lint: ## Run linting tool(s).
	@go vet ./...
	@golangci-lint run ./...

audit: ## Perform an audit of the code for security vulnerabilities.
	@go vet ./...
	@go tool govulncheck ./...

dependencies: ## Update all dependencies.
	@go get -u ./...
	@go mod tidy

test: ## Run all unit tests.
	@go test -race ./...

diff:  ## Outputs the status of the repository, and the volume of per file changes
	$(info The status of the repository, and the volume of per file changes:)
	@git status
	@git diff --stat

help: ## Print help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | \
	awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

